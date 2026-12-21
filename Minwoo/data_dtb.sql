USE ChamCongSamplingDB;
GO


INSERT INTO NHAN_VIEN (MaNV, HoTen, SoDienThoai, Email, NgaySinh, GioiTinh, ChucVu, MaNguoiQuanLy, TrangThai)
VALUES ('NV001', 'Nguyen Van An', '0901000001', 'an.nv@email.com', '1995-03-12', 'Nam', 'Truong nhom Sampling', NULL, 'Dang lam');
INSERT INTO NHAN_VIEN (MaNV, HoTen, SoDienThoai, Email, NgaySinh, GioiTinh, ChucVu, MaNguoiQuanLy, TrangThai)
VALUES ('NV002', 'Tran Thi Binh', '0901000002', 'binh.tt@email.com', '2002-07-25', 'Nu', 'Nhan vien Sampling', 'NV001', 'Dang lam');
INSERT INTO NHAN_VIEN (MaNV, HoTen, SoDienThoai, Email, NgaySinh, GioiTinh, ChucVu, MaNguoiQuanLy, TrangThai)
VALUES ('NV003', 'Le Hoang Cuong', '0901000003', 'cuong.lh@email.com', '2001-11-02', 'Nam', 'Nhan vien Sampling', 'NV001', 'Dang lam');
INSERT INTO NHAN_VIEN (MaNV, HoTen, SoDienThoai, Email, NgaySinh, GioiTinh, ChucVu, MaNguoiQuanLy, TrangThai)
VALUES ('NV004', 'Pham Thu Dung', '0901000004', 'dung.pt@email.com', '2003-05-18', 'Nu', 'Nhan vien Sampling', 'NV001', 'Dang lam');
INSERT INTO NHAN_VIEN (MaNV, HoTen, SoDienThoai, Email, NgaySinh, GioiTinh, ChucVu, MaNguoiQuanLy, TrangThai)
VALUES ('NV005', 'Hoang Minh Duc', '0901000005', 'duc.hm@email.com', '2002-09-30', 'Nam', 'Nhan vien Sampling', 'NV001', 'Dang lam');


INSERT INTO CA_LAM_VIEC VALUES ('CA1', 'Ca sang', '08:00', '12:00', 4.0, 'Part-time');
INSERT INTO CA_LAM_VIEC VALUES ('CA2', 'Ca chieu', '13:00', '17:00', 4.0, 'Part-time');
INSERT INTO CA_LAM_VIEC VALUES ('CA3', 'Ca toi', '17:00', '21:00', 4.0, 'Part-time');
INSERT INTO CA_LAM_VIEC VALUES ('CA4', 'Ca ngay', '08:00', '16:00', 8.0, 'Full-time');

INSERT INTO DIA_DIEM_SAMPLING VALUES ('DD01', 'Lotte Mart Lieu Giai', 'Lotte Mart, Lieu Giai, Ba Dinh, Ha Noi', 100);
INSERT INTO DIA_DIEM_SAMPLING VALUES ('DD02', 'Diem sampling mau 2', 'Ha Noi', 150);


INSERT INTO LICH_LAM_VIEC VALUES ('LL001', 'NV002', 'CA1', 'DD01', '2026-06-01', 'Da duyet', NULL);
INSERT INTO LICH_LAM_VIEC VALUES ('LL002', 'NV003', 'CA2', 'DD01', '2026-06-01', 'Da duyet', NULL);
INSERT INTO LICH_LAM_VIEC VALUES ('LL003', 'NV002', 'CA1', 'DD01', '2026-06-02', 'Da duyet', NULL);
INSERT INTO LICH_LAM_VIEC VALUES ('LL004', 'NV004', 'CA3', 'DD02', '2026-06-02', 'Da duyet', NULL);
INSERT INTO LICH_LAM_VIEC VALUES ('LL005', 'NV003', 'CA2', 'DD01', '2026-06-03', 'Da duyet', NULL);
INSERT INTO LICH_LAM_VIEC VALUES ('LL006', 'NV005', 'CA1', 'DD02', '2026-06-03', 'Cho duyet', 'Doi duyet');


INSERT INTO CHAM_CONG VALUES ('CC001', 'LL001', 'NV002', '2026-06-01T08:00:00', '2026-06-01T12:00:00', '21.0327,105.8153', '21.0327,105.8153', 'img/cc001_in.jpg', 'img/cc001_out.jpg', 'Dung gio', 4.0);
INSERT INTO CHAM_CONG VALUES ('CC002', 'LL002', 'NV003', '2026-06-01T13:20:00', '2026-06-01T17:00:00', '21.0327,105.8153', '21.0327,105.8153', 'img/cc002_in.jpg', 'img/cc002_out.jpg', 'Di muon', 3.7);
INSERT INTO CHAM_CONG VALUES ('CC003', 'LL003', 'NV002', '2026-06-02T08:00:00', '2026-06-02T12:00:00', '21.0327,105.8153', '21.0327,105.8153', 'img/cc003_in.jpg', 'img/cc003_out.jpg', 'Dung gio', 4.0);
INSERT INTO CHAM_CONG VALUES ('CC004', 'LL004', 'NV004', '2026-06-02T17:00:00', '2026-06-02T21:00:00', '21.0300,105.8100', '21.0300,105.8100', 'img/cc004_in.jpg', 'img/cc004_out.jpg', 'Dung gio', 4.0);
INSERT INTO CHAM_CONG VALUES ('CC005', 'LL005', 'NV003', '2026-06-03T13:00:00', '2026-06-03T17:00:00', '21.0327,105.8153', '21.0327,105.8153', 'img/cc005_in.jpg', 'img/cc005_out.jpg', 'Dung gio', 4.0);


INSERT INTO LUONG_VA_PHU_CAP VALUES ('L001', 'NV002', '2026-05', 40.0, 1000000, 'Da thanh toan', '2026-06-01');
INSERT INTO LUONG_VA_PHU_CAP VALUES ('L002', 'NV003', '2026-05', 36.0, 900000, 'Da thanh toan', '2026-06-01');
GO