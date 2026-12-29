USE quanly_phonglab_hnmu;

INSERT INTO nguoi_dung (ma_so, ho_ten, email, vai_tro) VALUES
  ('225002035', 'Trần Thành Tài', 'tai.tran@hnmu.edu.vn', 'sinhvien'),
  ('225002037', 'Phạm Tiến Thành', 'thanh.pham@hnmu.edu.vn', 'sinhvien'),
  ('225002058', 'Trần Tuấn Vương', 'vuong.tran@hnmu.edu.vn', 'sinhvien'),
  ('225002020', 'Phạm Văn Nhật', 'nhat.pham@hnmu.edu.vn', 'sinhvien'),
  ('225001968', 'Bùi Quang Anh', 'anh.bui@hnmu.edu.vn', 'sinhvien')
ON DUPLICATE KEY UPDATE ho_ten = VALUES(ho_ten);

INSERT INTO phong_thuc_hanh (ma_phong, ten_phong, co_so, suc_chua, trang_thai) VALUES
  ('LAB101', 'Lab 101 - Tin học cơ sở', '98 Dương Quảng Hàm, Cầu Giấy, Hà Nội', 36, 'hoat_dong'),
  ('LAB204', 'Lab 204 - Mạng máy tính', '98 Dương Quảng Hàm, Cầu Giấy, Hà Nội', 32, 'hoat_dong'),
  ('LAB302', 'Lab 302 - Lập trình Web', '98 Dương Quảng Hàm, Cầu Giấy, Hà Nội', 40, 'hoat_dong')
ON DUPLICATE KEY UPDATE ten_phong = VALUES(ten_phong);

INSERT INTO ca_hoc (ma_ca, ten_ca, gio_bat_dau, gio_ket_thuc) VALUES
  ('CA1', 'Ca 1 (07:30 - 09:55)', '07:30:00', '09:55:00'),
  ('CA2', 'Ca 2 (10:05 - 12:30)', '10:05:00', '12:30:00'),
  ('CA3', 'Ca 3 (13:30 - 15:55)', '13:30:00', '15:55:00'),
  ('CA4', 'Ca 4 (16:05 - 18:30)', '16:05:00', '18:30:00')
ON DUPLICATE KEY UPDATE ten_ca = VALUES(ten_ca);

INSERT IGNORE INTO dang_ky_phong (nguoi_dung_id, phong_id, ca_hoc_id, ngay_su_dung, muc_dich, trang_thai)
SELECT u.id, p.id, c.id, '2026-12-30', 'Thực hành Lập trình Web nhóm CNTTD2025A', 'da_duyet'
FROM nguoi_dung u, phong_thuc_hanh p, ca_hoc c
WHERE u.ma_so = '225002035' AND p.ma_phong = 'LAB302' AND c.ma_ca = 'CA1';

INSERT INTO thiet_bi (ma_thiet_bi, ten_thiet_bi, phong_id, so_luong, tinh_trang)
SELECT 'TB-PC302', 'Bộ máy tính thực hành Dell', p.id, 40, 'tot'
FROM phong_thuc_hanh p WHERE p.ma_phong = 'LAB302'
ON DUPLICATE KEY UPDATE so_luong = VALUES(so_luong);

INSERT INTO danh_gia_phan_hoi (phong_id, so_sao, email_lien_he, noi_dung)
SELECT p.id, 5, 'tai.tran@hnmu.edu.vn', 'Phòng máy sạch sẽ, cấu hình ổn định cho buổi thực hành.'
FROM phong_thuc_hanh p WHERE p.ma_phong = 'LAB302'; 
USE quanly_phonglab_hnmu;

-- 1. Thiết bị mẫu theo từng phòng học / phòng thực hành
INSERT INTO thiet_bi (ma_thiet_bi, ten_thiet_bi, phong_id, so_luong, tinh_trang)
SELECT v.ma_thiet_bi, v.ten_thiet_bi, p.id, v.so_luong, v.tinh_trang
FROM (
    SELECT 'LAB101' AS ma_phong, 'TB-PC101'  AS ma_thiet_bi, 'Bộ máy tính để bàn Dell OptiPlex'   AS ten_thiet_bi, 36 AS so_luong, 'tot'     AS tinh_trang
    UNION ALL
    SELECT 'LAB101', 'TB-PJ101',  'Máy chiếu Epson EB-X41',             1,  'tot'
    UNION ALL
    SELECT 'LAB101', 'TB-AC101',  'Điều hòa tủ đứng Daikin',            2,  'tot'
    UNION ALL
    SELECT 'LAB204', 'TB-SW204',  'Switch Cisco Catalyst 2960',         4,  'tot'
    UNION ALL
    SELECT 'LAB204', 'TB-PC204',  'Máy trạm thực hành mạng HP',        32, 'tot'
    UNION ALL
    SELECT 'LAB204', 'TB-RT204',  'Router Cisco ISR 4321',              2,  'bao_tri'
    UNION ALL
    SELECT 'LAB302', 'TB-PC302',  'Bộ máy tính thực hành Dell',        40, 'tot'
    UNION ALL
    SELECT 'LAB302', 'TB-TV302',  'Màn hình trình chiếu 4K Sony 75"',   1,  'tot'
    UNION ALL
    SELECT 'LAB302', 'TB-MIC302', 'Bộ micro không dây giảng đường',     2,  'hong'
) AS v
JOIN phong_thuc_hanh p ON p.ma_phong = v.ma_phong
ON DUPLICATE KEY UPDATE
    ten_thiet_bi = VALUES(ten_thiet_bi),
    so_luong     = VALUES(so_luong),
    tinh_trang   = VALUES(tinh_trang);

-- 2. Báo hỏng mẫu (Form 2) gắn với thiết bị và phòng
INSERT INTO bao_hong (phong_id, thiet_bi_id, mo_ta, muc_do, trang_thai)
SELECT p.id, tb.id, 'Micro không dây bị rè khi bật ở dãy bàn cuối', 'trung_binh', 'moi'
FROM phong_thuc_hanh p
LEFT JOIN thiet_bi tb ON tb.ma_thiet_bi = 'TB-MIC302'
WHERE p.ma_phong = 'LAB302'
  AND NOT EXISTS (
      SELECT 1 FROM bao_hong bh
      WHERE bh.phong_id = p.id
        AND bh.mo_ta = 'Micro không dây bị rè khi bật ở dãy bàn cuối'
  );

INSERT INTO bao_hong (phong_id, thiet_bi_id, mo_ta, muc_do, trang_thai)
SELECT p.id, tb.id, 'Cổng console 2 router cần kiểm tra lại', 'cao', 'dang_xu_ly'
FROM phong_thuc_hanh p
LEFT JOIN thiet_bi tb ON tb.ma_thiet_bi = 'TB-RT204'
WHERE p.ma_phong = 'LAB204'
  AND NOT EXISTS (
      SELECT 1 FROM bao_hong bh
      WHERE bh.phong_id = p.id
        AND bh.mo_ta = 'Cổng console 2 router cần kiểm tra lại'
  );

-- 3. Mượn trả thiết bị mẫu (Form 4)
INSERT INTO muon_tra (thiet_bi_id, nguoi_dung_id, ngay_muon, han_tra, ngay_tra, trang_thai)
SELECT tb.id, u.id, '2026-12-22', '2026-12-31', NULL, 'dang_muon'
FROM thiet_bi tb
JOIN nguoi_dung u ON u.ma_so = '225002035'
WHERE tb.ma_thiet_bi = 'TB-SW204'
  AND NOT EXISTS (
      SELECT 1 FROM muon_tra mt
      WHERE mt.thiet_bi_id = tb.id
        AND mt.nguoi_dung_id = u.id
        AND mt.ngay_muon = '2026-12-22'
  );

INSERT INTO muon_tra (thiet_bi_id, nguoi_dung_id, ngay_muon, han_tra, ngay_tra, trang_thai)
SELECT tb.id, u.id, '2026-12-10', '2026-12-15', '2026-12-14', 'da_tra'
FROM thiet_bi tb
JOIN nguoi_dung u ON u.ma_so = '225002037'
WHERE tb.ma_thiet_bi = 'TB-PJ101'
  AND NOT EXISTS (
      SELECT 1 FROM muon_tra mt
      WHERE mt.thiet_bi_id = tb.id
        AND mt.nguoi_dung_id = u.id
        AND mt.ngay_muon = '2026-12-10'
  );