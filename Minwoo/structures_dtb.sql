
USE master;
GO
DROP DATABASE IF EXISTS ChamCongSamplingDB;
GO
CREATE DATABASE ChamCongSamplingDB;
GO
USE ChamCongSamplingDB;
GO


CREATE TABLE NHAN_VIEN (
    MaNV          VARCHAR(10) PRIMARY KEY,
    HoTen         NVARCHAR(50) NOT NULL,
    SoDienThoai   VARCHAR(15),
    Email         VARCHAR(50),
    NgaySinh      DATE,
    GioiTinh      NVARCHAR(10) CHECK (GioiTinh IN ('Nam', 'Nu')),
    ChucVu        NVARCHAR(30),
    MaNguoiQuanLy VARCHAR(10),
    TrangThai     NVARCHAR(20) DEFAULT 'Dang lam',
    FOREIGN KEY (MaNguoiQuanLy) REFERENCES NHAN_VIEN(MaNV)
);


CREATE TABLE CA_LAM_VIEC (
    MaCa       VARCHAR(10) PRIMARY KEY,
    TenCa      NVARCHAR(30) NOT NULL,
    GioBatDau  TIME,
    GioKetThuc TIME,
    SoGioCong  DECIMAL(3,1),
    LoaiCa     NVARCHAR(20),
    CHECK (GioKetThuc > GioBatDau)
);


CREATE TABLE DIA_DIEM_SAMPLING (
    MaDiaDiem      VARCHAR(10) PRIMARY KEY,
    TenDiaDiem     NVARCHAR(100) NOT NULL,
    DiaChi         NVARCHAR(200),
    BanKinhCheckIn INT
);


CREATE TABLE LICH_LAM_VIEC (
    MaLich         VARCHAR(10) PRIMARY KEY,
    MaNV           VARCHAR(10),
    MaCa           VARCHAR(10),
    MaDiaDiem      VARCHAR(10),
    NgayLamViec    DATE,
    TrangThaiDuyet NVARCHAR(20) DEFAULT 'Cho duyet' CHECK (TrangThaiDuyet IN ('Cho duyet', 'Da duyet', 'Tu choi')),
    GhiChu         NVARCHAR(200),
    FOREIGN KEY (MaNV) REFERENCES NHAN_VIEN(MaNV),
    FOREIGN KEY (MaCa) REFERENCES CA_LAM_VIEC(MaCa),
    FOREIGN KEY (MaDiaDiem) REFERENCES DIA_DIEM_SAMPLING(MaDiaDiem)
);


CREATE TABLE CHAM_CONG (
    MaChamCong        VARCHAR(10) PRIMARY KEY,
    MaLich            VARCHAR(10),
    MaNV              VARCHAR(10),
    GioCheckIn        DATETIME,
    GioCheckOut       DATETIME,
    ToaDoCheckIn      VARCHAR(50),
    ToaDoCheckOut     VARCHAR(50),
    AnhCheckIn        VARCHAR(255),
    AnhCheckOut       VARCHAR(255),
    TrangThaiChamCong NVARCHAR(30),
    SoGioThucTe       DECIMAL(3,1),
    FOREIGN KEY (MaLich) REFERENCES LICH_LAM_VIEC(MaLich),
    FOREIGN KEY (MaNV) REFERENCES NHAN_VIEN(MaNV),
    CHECK (GioCheckOut IS NULL OR GioCheckOut > GioCheckIn)
);


CREATE TABLE LUONG_VA_PHU_CAP (
    MaLuong            VARCHAR(10) PRIMARY KEY,
    MaNV               VARCHAR(10),
    ThangNam           VARCHAR(7),
    TongGioCong        DECIMAL(5,1),
    TongLuong          DECIMAL(12,2),
    TrangThaiThanhToan NVARCHAR(20) DEFAULT 'Chua thanh toan',
    NgayTinh           DATE,
    FOREIGN KEY (MaNV) REFERENCES NHAN_VIEN(MaNV)
);
GO