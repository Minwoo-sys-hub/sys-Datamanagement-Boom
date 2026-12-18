
DROP DATABASE IF EXISTS SieuThiDB;
CREATE DATABASE SieuThiDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE SieuThiDB;


CREATE TABLE PhongBan (
    MaPB  VARCHAR(10) PRIMARY KEY,
    TenPB VARCHAR(50) NOT NULL
);


CREATE TABLE NhanVien (
    MaNV        VARCHAR(10) PRIMARY KEY,
    HoTen       VARCHAR(100) NOT NULL,
    GioiTinh    VARCHAR(5) CHECK (GioiTinh IN ('Nam', 'Nu')),
    NgaySinh    DATE,
    SoDienThoai VARCHAR(15),
    ChucVu      VARCHAR(50),
    LuongCoBan  INT CHECK (LuongCoBan > 0),
    MaPB        VARCHAR(10),
    FOREIGN KEY (MaPB) REFERENCES PhongBan(MaPB)
);


CREATE TABLE CaLamViec (
    MaCa       VARCHAR(10) PRIMARY KEY,
    TenCa      VARCHAR(50) NOT NULL,
    GioBatDau  TIME,
    GioKetThuc TIME,
    PhuCapCa   INT DEFAULT 0
);

CREATE TABLE ChamCong (
    MaCC     INT AUTO_INCREMENT PRIMARY KEY,
    MaNV     VARCHAR(10),
    MaCa     VARCHAR(10),
    NgayLam  DATE,
    GioVao   TIME,
    GioRa    TIME,
    SoGioLam DECIMAL(4,2),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV),
    FOREIGN KEY (MaCa) REFERENCES CaLamViec(MaCa)
);

CREATE TABLE BangChamCong (
    MaBCC        INT AUTO_INCREMENT PRIMARY KEY,
    MaNV         VARCHAR(10),
    Thang        INT,
    Nam          INT,
    TongNgayCong INT,
    TongGioLam   DECIMAL(6,2),
    TrangThai    VARCHAR(20) DEFAULT 'Cho xac nhan' CHECK (TrangThai IN ('Cho xac nhan', 'Da xac nhan')),
    NguoiXacNhan VARCHAR(10),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV),
    FOREIGN KEY (NguoiXacNhan) REFERENCES NhanVien(MaNV)
);


CREATE TABLE KhauTru (
    MaKT   INT AUTO_INCREMENT PRIMARY KEY,
    MaNV   VARCHAR(10),
    Thang  INT,
    Nam    INT,
    LyDo   VARCHAR(100),
    SoTien INT CHECK (SoTien >= 0),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);


CREATE TABLE BangLuong (
    MaBL          INT AUTO_INCREMENT PRIMARY KEY,
    MaNV          VARCHAR(10),
    Thang         INT,
    Nam           INT,
    NgayCong      INT,
    LuongNgayCong INT,
    PhuCapCa      INT,
    TongKhauTru   INT,
    LuongThucLanh INT,
    TrangThai     VARCHAR(20) DEFAULT 'Da tinh' CHECK (TrangThai IN ('Da tinh', 'Da duyet', 'Da thanh toan')),
    NgayThanhToan DATE,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);


CREATE TABLE LogBangLuong (
    MaLog        INT AUTO_INCREMENT PRIMARY KEY,
    MaBL         INT,
    TrangThaiCu  VARCHAR(20),
    TrangThaiMoi VARCHAR(20),
    NgayThayDoi  DATETIME DEFAULT CURRENT_TIMESTAMP
);