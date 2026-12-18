USE SieuThiDB;

-- view phieu luong
CREATE VIEW vw_PhieuLuong AS
SELECT b.MaBL, n.MaNV, n.HoTen, p.TenPB,
       b.Thang, b.Nam, b.NgayCong, b.LuongNgayCong,
       b.PhuCapCa, b.TongKhauTru, b.LuongThucLanh, b.TrangThai, b.NgayThanhToan
FROM BangLuong b
JOIN NhanVien n ON b.MaNV = n.MaNV
JOIN PhongBan p ON n.MaPB = p.MaPB;

-- view bang cham cong
CREATE VIEW vw_BangChamCong AS
SELECT t.MaBCC, n.HoTen, t.Thang, t.Nam,
       t.TongNgayCong, t.TongGioLam, t.TrangThai
FROM BangChamCong t
JOIN NhanVien n ON t.MaNV = n.MaNV;

-- Tu day tro xuong co BEGIN ... END nen doi dau ket thuc cau lenh
DELIMITER $$

-- func tinh luong
CREATE FUNCTION fn_TinhLuongNgayCong(p_MaNV VARCHAR(10), p_NgayCong INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_KetQua INT;

    SELECT LuongCoBan DIV 26 * p_NgayCong
    INTO v_KetQua
    FROM NhanVien
    WHERE MaNV = p_MaNV;

    RETURN IFNULL(v_KetQua, 0);
END$$

-- func phu cap ca
CREATE FUNCTION fn_TinhPhuCapCa(p_MaNV VARCHAR(10), p_Thang INT, p_Nam INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_Tong INT;

    SELECT SUM(c.PhuCapCa)
    INTO v_Tong
    FROM ChamCong cc
    JOIN CaLamViec c ON cc.MaCa = c.MaCa
    WHERE cc.MaNV = p_MaNV
      AND MONTH(cc.NgayLam) = p_Thang
      AND YEAR(cc.NgayLam) = p_Nam
      AND cc.GioRa IS NOT NULL;

    RETURN IFNULL(v_Tong, 0);
END$$

-- func khau tru
CREATE FUNCTION fn_TinhKhauTru(p_MaNV VARCHAR(10), p_Thang INT, p_Nam INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_Tong INT;

    SELECT SUM(SoTien)
    INTO v_Tong
    FROM KhauTru
    WHERE MaNV = p_MaNV
      AND Thang = p_Thang
      AND Nam = p_Nam;

    RETURN IFNULL(v_Tong, 0);
END$$

-- proc tong hop h lamn
CREATE PROCEDURE sp_TongHopChamCong(
    IN p_MaNV VARCHAR(10),
    IN p_Thang INT,
    IN p_Nam INT
)
BEGIN
    DECLARE v_SoNgay INT;
    DECLARE v_SoGio DECIMAL(6,2);

    SELECT COUNT(DISTINCT NgayLam), IFNULL(SUM(SoGioLam), 0)
    INTO v_SoNgay, v_SoGio
    FROM ChamCong
    WHERE MaNV = p_MaNV
      AND MONTH(NgayLam) = p_Thang
      AND YEAR(NgayLam) = p_Nam
      AND GioRa IS NOT NULL;

    IF EXISTS (SELECT 1 FROM BangChamCong WHERE MaNV = p_MaNV AND Thang = p_Thang AND Nam = p_Nam) THEN
        UPDATE BangChamCong
        SET TongNgayCong = v_SoNgay, TongGioLam = v_SoGio, TrangThai = 'Cho xac nhan', NguoiXacNhan = NULL
        WHERE MaNV = p_MaNV AND Thang = p_Thang AND Nam = p_Nam;
    ELSE
        INSERT INTO BangChamCong (MaNV, Thang, Nam, TongNgayCong, TongGioLam)
        VALUES (p_MaNV, p_Thang, p_Nam, v_SoNgay, v_SoGio);
    END IF;
END$$

-- hr ktra xnhan cong
CREATE PROCEDURE sp_XacNhanChamCong(
    IN p_MaNV VARCHAR(10),
    IN p_Thang INT,
    IN p_Nam INT,
    IN p_MaNVNhanSu VARCHAR(10)
)
BEGIN
    UPDATE BangChamCong
    SET TrangThai = 'Da xac nhan', NguoiXacNhan = p_MaNVNhanSu
    WHERE MaNV = p_MaNV AND Thang = p_Thang AND Nam = p_Nam;
END$$

-- proc tinh when app
CREATE PROCEDURE sp_TinhLuong(
    IN p_MaNV VARCHAR(10),
    IN p_Thang INT,
    IN p_Nam INT
)
BEGIN
    DECLARE v_NgayCong INT;
    DECLARE v_LuongNgayCong INT;
    DECLARE v_PhuCap INT;
    DECLARE v_KhauTru INT;

    IF NOT EXISTS (SELECT 1 FROM BangChamCong
                   WHERE MaNV = p_MaNV AND Thang = p_Thang
                     AND Nam = p_Nam AND TrangThai = 'Da xac nhan') THEN
        SELECT 'Bang cham cong chua duoc xac nhan' AS ThongBao;
    ELSEIF EXISTS (SELECT 1 FROM BangLuong WHERE MaNV = p_MaNV AND Thang = p_Thang AND Nam = p_Nam) THEN
        SELECT 'Bang luong da ton tai' AS ThongBao;
    ELSE
        SELECT TongNgayCong
        INTO v_NgayCong
        FROM BangChamCong
        WHERE MaNV = p_MaNV AND Thang = p_Thang AND Nam = p_Nam;

        SET v_LuongNgayCong = fn_TinhLuongNgayCong(p_MaNV, v_NgayCong);
        SET v_PhuCap = fn_TinhPhuCapCa(p_MaNV, p_Thang, p_Nam);
        SET v_KhauTru = fn_TinhKhauTru(p_MaNV, p_Thang, p_Nam);

        INSERT INTO BangLuong (MaNV, Thang, Nam, NgayCong, LuongNgayCong, PhuCapCa, TongKhauTru, LuongThucLanh)
        VALUES (p_MaNV, p_Thang, p_Nam, v_NgayCong, v_LuongNgayCong, v_PhuCap, v_KhauTru,
                v_LuongNgayCong + v_PhuCap - v_KhauTru);
    END IF;
END$$

-- proc app n cash
CREATE PROCEDURE sp_CapNhatTrangThaiLuong(
    IN p_MaBL INT,
    IN p_TrangThaiMoi VARCHAR(20)
)
BEGIN
    IF p_TrangThaiMoi = 'Da duyet' THEN
        UPDATE BangLuong SET TrangThai = 'Da duyet'
        WHERE MaBL = p_MaBL AND TrangThai = 'Da tinh';
    ELSEIF p_TrangThaiMoi = 'Da thanh toan' THEN
        UPDATE BangLuong SET TrangThai = 'Da thanh toan', NgayThanhToan = CURDATE()
        WHERE MaBL = p_MaBL AND TrangThai = 'Da duyet';
    ELSE
        SELECT 'Trang thai phai la Da duyet hoac Da thanh toan' AS ThongBao;
    END IF;
END$$

-- proc tu tinh h lam khi them dong cham cong moi
CREATE TRIGGER trg_TinhSoGioLam_Them
BEFORE INSERT ON ChamCong
FOR EACH ROW
BEGIN
    IF NEW.GioRa IS NOT NULL THEN
        SET NEW.SoGioLam = ROUND(TIME_TO_SEC(TIMEDIFF(NEW.GioRa, NEW.GioVao)) / 3600, 2);
    END IF;
END$$

-- tu tinh lai khi fix h in,out
CREATE TRIGGER trg_TinhSoGioLam_Sua
BEFORE UPDATE ON ChamCong
FOR EACH ROW
BEGIN
    IF NEW.GioRa IS NOT NULL THEN
        SET NEW.SoGioLam = ROUND(TIME_TO_SEC(TIMEDIFF(NEW.GioRa, NEW.GioVao)) / 3600, 2);
    END IF;
END$$

-- log when change
CREATE TRIGGER trg_LogTrangThaiLuong
AFTER UPDATE ON BangLuong
FOR EACH ROW
BEGIN
    IF OLD.TrangThai <> NEW.TrangThai THEN
        INSERT INTO LogBangLuong (MaBL, TrangThaiCu, TrangThaiMoi)
        VALUES (OLD.MaBL, OLD.TrangThai, NEW.TrangThai);
    END IF;
END$$

DELIMITER ;
