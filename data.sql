USE SieuThiDB;
-- all manual data insertion

INSERT INTO PhongBan VALUES ('PB01', 'Phong nhan su');
INSERT INTO PhongBan VALUES ('PB02', 'Phong ke toan');
INSERT INTO PhongBan VALUES ('PB03', 'Ban hang');
INSERT INTO PhongBan VALUES ('PB04', 'Kho');


INSERT INTO NhanVien VALUES ('NV001', 'Nguyen Van An', 'Nam', '1990-03-12', '0901000001', 'Truong phong nhan su', 12000000, 'PB01');
INSERT INTO NhanVien VALUES ('NV002', 'Tran Thi Binh', 'Nu', '1992-07-25', '0901000002', 'Ke toan', 10000000, 'PB02');
INSERT INTO NhanVien VALUES ('NV003', 'Le Hoang Cuong', 'Nam', '2001-11-02', '0901000003', 'Nhan vien ban hang', 6500000, 'PB03');
INSERT INTO NhanVien VALUES ('NV004', 'Pham Thu Dung', 'Nu', '2002-05-18', '0901000004', 'Nhan vien ban hang', 6000000, 'PB03');
INSERT INTO NhanVien VALUES ('NV005', 'Hoang Minh Duc', 'Nam', '1999-09-30', '0901000005', 'Nhan vien kho', 6000000, 'PB04');


INSERT INTO CaLamViec VALUES ('CA1', 'Ca sang', '06:00', '14:00', 0);
INSERT INTO CaLamViec VALUES ('CA2', 'Ca chieu', '14:00', '22:00', 50000);
INSERT INTO CaLamViec VALUES ('CA3', 'Hanh chinh', '08:00', '17:00', 0);

INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV001', 'CA3', '2026-06-01', '08:00', '17:00', 9.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV002', 'CA3', '2026-06-01', '08:00', '17:00', 9.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV003', 'CA1', '2026-06-01', '06:00', '14:00', 8.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV003', 'CA1', '2026-06-02', '06:05', '14:00', 7.92);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV003', 'CA1', '2026-06-03', '06:00', '14:00', 8.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV004', 'CA2', '2026-06-01', '14:00', '22:00', 8.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV004', 'CA2', '2026-06-02', '14:00', '22:10', 8.17);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV004', 'CA2', '2026-06-03', '14:00', '22:00', 8.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV005', 'CA1', '2026-06-01', '06:00', '14:00', 8.00);
INSERT INTO ChamCong (MaNV, MaCa, NgayLam, GioVao, GioRa, SoGioLam) VALUES ('NV005', 'CA1', '2026-06-02', '06:10', '14:00', 7.83);


INSERT INTO KhauTru (MaNV, Thang, Nam, LyDo, SoTien) VALUES ('NV003', 6, 2026, 'Phat di muon', 20000);
INSERT INTO KhauTru (MaNV, Thang, Nam, LyDo, SoTien) VALUES ('NV004', 6, 2026, 'Tien dong phuc', 50000);