
USE ChamCongSamplingDB;
GO

-- view schedule
CREATE VIEW vw_LichLamViec AS
SELECT l.MaLich, n.HoTen, c.TenCa, c.GioBatDau, c.GioKetThuc,
       d.TenDiaDiem, l.NgayLamViec, l.TrangThaiDuyet
FROM LICH_LAM_VIEC l
JOIN NHAN_VIEN n ON l.MaNV = n.MaNV
JOIN CA_LAM_VIEC c ON l.MaCa = c.MaCa
JOIN DIA_DIEM_SAMPLING d ON l.MaDiaDiem = d.MaDiaDiem;
GO

-- view clockin,out tb
CREATE VIEW vw_BangChamCong AS
SELECT cc.MaChamCong, n.HoTen, l.NgayLamViec, c.TenCa,
       cc.GioCheckIn, cc.GioCheckOut, cc.SoGioThucTe, cc.TrangThaiChamCong
FROM CHAM_CONG cc
JOIN NHAN_VIEN n ON cc.MaNV = n.MaNV
JOIN LICH_LAM_VIEC l ON cc.MaLich = l.MaLich
JOIN CA_LAM_VIEC c ON l.MaCa = c.MaCa;
GO

-- func sum workhour
CREATE FUNCTION fn_TongGioCong (@MaNV VARCHAR(10), @ThangNam VARCHAR(7))
RETURNS DECIMAL(5,1)
AS
BEGIN
    DECLARE @Tong DECIMAL(5,1);

    SELECT @Tong = SUM(cc.SoGioThucTe)
    FROM CHAM_CONG cc
    JOIN LICH_LAM_VIEC l ON cc.MaLich = l.MaLich
    WHERE cc.MaNV = @MaNV
      AND CONVERT(VARCHAR(7), l.NgayLamViec, 120) = @ThangNam
      AND cc.SoGioThucTe IS NOT NULL;

    RETURN ISNULL(@Tong, 0);
END;
GO

-- func sum salary
CREATE FUNCTION fn_TinhLuong (@MaNV VARCHAR(10), @ThangNam VARCHAR(7), @LuongGio INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN dbo.fn_TongGioCong(@MaNV, @ThangNam) * @LuongGio;
END;
GO

-- proc signup
CREATE PROCEDURE sp_DangKyLich
    @MaLich VARCHAR(10),
    @MaNV VARCHAR(10),
    @MaCa VARCHAR(10),
    @MaDiaDiem VARCHAR(10),
    @NgayLamViec DATE,
    @GhiChu NVARCHAR(200) = NULL
AS
BEGIN
    IF EXISTS (SELECT 1 FROM LICH_LAM_VIEC
               WHERE MaNV = @MaNV AND MaCa = @MaCa AND NgayLamViec = @NgayLamViec)
    BEGIN
        PRINT 'Nhan vien da dang ky ca nay';
        RETURN;
    END

    INSERT INTO LICH_LAM_VIEC (MaLich, MaNV, MaCa, MaDiaDiem, NgayLamViec, GhiChu)
    VALUES (@MaLich, @MaNV, @MaCa, @MaDiaDiem, @NgayLamViec, @GhiChu);
END;
GO

-- proc mana app or denied
CREATE PROCEDURE sp_DuyetLich
    @MaLich VARCHAR(10),
    @TrangThai NVARCHAR(20)
AS
BEGIN
    IF @TrangThai NOT IN ('Da duyet', 'Tu choi')
    BEGIN
        PRINT 'Trang thai phai la Da duyet hoac Tu choi';
        RETURN;
    END

    UPDATE LICH_LAM_VIEC
    SET TrangThaiDuyet = @TrangThai
    WHERE MaLich = @MaLich AND TrangThaiDuyet = 'Cho duyet';
END;
GO

-- proc checkin
CREATE PROCEDURE sp_CheckIn
    @MaChamCong VARCHAR(10),
    @MaLich VARCHAR(10),
    @MaNV VARCHAR(10),
    @GioCheckIn DATETIME,
    @ToaDo VARCHAR(50)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM LICH_LAM_VIEC
                   WHERE MaLich = @MaLich AND MaNV = @MaNV AND TrangThaiDuyet = 'Da duyet')
    BEGIN
        PRINT 'Lich chua duoc duyet hoac khong dung nhan vien';
        RETURN;
    END

    INSERT INTO CHAM_CONG (MaChamCong, MaLich, MaNV, GioCheckIn, ToaDoCheckIn, TrangThaiChamCong)
    VALUES (@MaChamCong, @MaLich, @MaNV, @GioCheckIn, @ToaDo, 'Dang lam');
END;
GO

-- proc checkout
CREATE PROCEDURE sp_CheckOut
    @MaChamCong VARCHAR(10),
    @GioCheckOut DATETIME,
    @ToaDo VARCHAR(50)
AS
BEGIN
    UPDATE CHAM_CONG
    SET GioCheckOut = @GioCheckOut, ToaDoCheckOut = @ToaDo
    WHERE MaChamCong = @MaChamCong AND GioCheckOut IS NULL;
END;
GO

-- proc cal salary
CREATE PROCEDURE sp_TinhLuong
    @MaNV VARCHAR(10),
    @ThangNam VARCHAR(7),
    @LuongGio INT = 25000
AS
BEGIN
    DECLARE @Gio DECIMAL(5,1), @Luong DECIMAL(12,2), @MaLuong VARCHAR(10);

    SET @Gio = dbo.fn_TongGioCong(@MaNV, @ThangNam);
    SET @Luong = dbo.fn_TinhLuong(@MaNV, @ThangNam, @LuongGio);

    IF EXISTS (SELECT 1 FROM LUONG_VA_PHU_CAP WHERE MaNV = @MaNV AND ThangNam = @ThangNam)
        UPDATE LUONG_VA_PHU_CAP
        SET TongGioCong = @Gio, TongLuong = @Luong, NgayTinh = CAST(GETDATE() AS DATE)
        WHERE MaNV = @MaNV AND ThangNam = @ThangNam;
    ELSE
    BEGIN
        SET @MaLuong = 'L' + RIGHT('000' + CAST((SELECT COUNT(*) FROM LUONG_VA_PHU_CAP) + 1 AS VARCHAR(3)), 3);
        INSERT INTO LUONG_VA_PHU_CAP (MaLuong, MaNV, ThangNam, TongGioCong, TongLuong, NgayTinh)
        VALUES (@MaLuong, @MaNV, @ThangNam, @Gio, @Luong, CAST(GETDATE() AS DATE));
    END
END;
GO

-- trig when checkout count time n lates
CREATE TRIGGER trg_TinhGioCong
ON CHAM_CONG
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE cc
    SET SoGioThucTe = ROUND(DATEDIFF(MINUTE, cc.GioCheckIn, cc.GioCheckOut) / 60.0, 1),
        TrangThaiChamCong = CASE
            WHEN CAST(cc.GioCheckIn AS TIME) > DATEADD(MINUTE, 15, ca.GioBatDau) THEN 'Di muon'
            ELSE 'Dung gio'
        END
    FROM CHAM_CONG cc
    JOIN inserted i ON cc.MaChamCong = i.MaChamCong
    JOIN LICH_LAM_VIEC l ON cc.MaLich = l.MaLich
    JOIN CA_LAM_VIEC ca ON l.MaCa = ca.MaCa
    WHERE cc.GioCheckOut IS NOT NULL;
END;
GO

-- trig layoff
CREATE TRIGGER trg_KhongXoaNhanVien
ON NHAN_VIEN
INSTEAD OF DELETE
AS
BEGIN
    UPDATE NHAN_VIEN
    SET TrangThai = 'Nghi viec'
    WHERE MaNV IN (SELECT MaNV FROM deleted);
END;
GO