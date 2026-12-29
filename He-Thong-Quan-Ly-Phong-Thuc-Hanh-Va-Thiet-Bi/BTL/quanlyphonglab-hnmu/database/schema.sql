CREATE DATABASE IF NOT EXISTS quanly_phonglab_hnmu
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE quanly_phonglab_hnmu;

CREATE TABLE IF NOT EXISTS nguoi_dung (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ma_so VARCHAR(20) NOT NULL UNIQUE,
  ho_ten VARCHAR(100) NOT NULL,
  email VARCHAR(120) NULL,
  vai_tro ENUM('sinhvien', 'giangvien', 'quantri') NOT NULL DEFAULT 'sinhvien',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS phong_thuc_hanh (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ma_phong VARCHAR(20) NOT NULL UNIQUE,
  ten_phong VARCHAR(100) NOT NULL,
  co_so VARCHAR(100) NOT NULL DEFAULT '98 Dương Quảng Hàm, Cầu Giấy, Hà Nội',
  suc_chua INT UNSIGNED NOT NULL DEFAULT 30,
  trang_thai ENUM('hoat_dong', 'bao_tri') NOT NULL DEFAULT 'hoat_dong'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS ca_hoc (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ma_ca VARCHAR(20) NOT NULL UNIQUE,
  ten_ca VARCHAR(60) NOT NULL,
  gio_bat_dau TIME NOT NULL,
  gio_ket_thuc TIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS dang_ky_phong (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nguoi_dung_id INT UNSIGNED NOT NULL,
  phong_id INT UNSIGNED NOT NULL,
  ca_hoc_id INT UNSIGNED NOT NULL,
  ngay_su_dung DATE NOT NULL,
  muc_dich VARCHAR(300) NOT NULL,
  trang_thai ENUM('cho_duyet', 'da_duyet', 'huy') NOT NULL DEFAULT 'cho_duyet',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_dk_nguoi_dung FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_dk_phong FOREIGN KEY (phong_id) REFERENCES phong_thuc_hanh(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_dk_ca_hoc FOREIGN KEY (ca_hoc_id) REFERENCES ca_hoc(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT uq_phong_ngay_ca UNIQUE (phong_id, ngay_su_dung, ca_hoc_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS thiet_bi (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ma_thiet_bi VARCHAR(30) NOT NULL UNIQUE,
  ten_thiet_bi VARCHAR(120) NOT NULL,
  phong_id INT UNSIGNED NOT NULL,
  so_luong INT UNSIGNED NOT NULL DEFAULT 1,
  tinh_trang ENUM('tot', 'hong', 'bao_tri') NOT NULL DEFAULT 'tot',
  CONSTRAINT fk_tb_phong FOREIGN KEY (phong_id) REFERENCES phong_thuc_hanh(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS bao_hong (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  phong_id INT UNSIGNED NOT NULL,
  thiet_bi_id INT UNSIGNED NULL,
  mo_ta VARCHAR(500) NOT NULL,
  muc_do ENUM('thap', 'trung_binh', 'cao') NOT NULL DEFAULT 'trung_binh',
  trang_thai ENUM('moi', 'dang_xu_ly', 'da_xong') NOT NULL DEFAULT 'moi',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_bh_phong FOREIGN KEY (phong_id) REFERENCES phong_thuc_hanh(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_bh_thiet_bi FOREIGN KEY (thiet_bi_id) REFERENCES thiet_bi(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS muon_tra (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  thiet_bi_id INT UNSIGNED NOT NULL,
  nguoi_dung_id INT UNSIGNED NOT NULL,
  ngay_muon DATE NOT NULL,
  han_tra DATE NOT NULL,
  ngay_tra DATE NULL,
  trang_thai ENUM('dang_muon', 'da_tra', 'qua_han') NOT NULL DEFAULT 'dang_muon',
  CONSTRAINT fk_mt_thiet_bi FOREIGN KEY (thiet_bi_id) REFERENCES thiet_bi(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_mt_nguoi_dung FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danh_gia_phan_hoi (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  phong_id INT UNSIGNED NOT NULL,
  so_sao TINYINT UNSIGNED NOT NULL,
  email_lien_he VARCHAR(120) NULL,
  noi_dung VARCHAR(1000) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_dg_phong FOREIGN KEY (phong_id) REFERENCES phong_thuc_hanh(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT chk_so_sao CHECK (so_sao BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;