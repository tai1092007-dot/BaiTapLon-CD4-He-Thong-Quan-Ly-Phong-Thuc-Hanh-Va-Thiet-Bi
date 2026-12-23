# Hệ thống Quản lý Phòng thực hành & Thiết bị (HNMU - CNTTD2025A)

## 1. Các Form chính & Wireframe thống nhất
Giao diện dùng chung bố cục **2 cột tối giản** (Header có logo ĐH Thủ đô Hà Nội + Cột trái thông tin/hướng dẫn + Cột phải Card Form):
- **F01** (`form1_dangky_phong.php`): Đăng ký mượn phòng thực hành
- **F02** (`form2_bao_hong.php`): Báo cáo sự cố thiết bị phòng máy
- **F03** (`form3_them_thietbi.php`): Quản lý thêm thiết bị mới
- **F04** (`form4_muon_tra.php`): Phiếu mượn trả thiết bị
- **F05** (`form5_danh_gia.php`): Đánh giá & Phản hồi chất lượng phòng
- **Module tích hợp nhóm** (`team_integration/bao_hong_nhom.php`): Form báo hỏng chuẩn hóa để gắn trực tiếp vào dự án nhóm.

## 2. Quy tắc Validation & Nghiệp vụ
- **An toàn chung:** Chuẩn hóa chuỗi (`normalize_text`), chống XSS (`htmlspecialchars` UTF-8), chống CSRF bằng session token, báo lỗi ngay dưới từng trường và giữ nguyên dữ liệu hợp lệ khi form lỗi.
- **Validation trường:** Kiểm tra bắt buộc, độ dài chuỗi (mb_strlen UTF-8), regex cho Mã SV/CB & Mã thiết bị/Mã tài sản, định dạng ngày `Y-m-d`, `FILTER_VALIDATE_INT` cho số lượng (`1..100`), `FILTER_VALIDATE_EMAIL` cho email (tùy chọn).
- **Quy tắc nghiệp vụ (`includes/business_rules.php`):**
  - `BR-01`: Chặn trùng phòng + ngày + ca học.
  - `BR-02`: Giới hạn tối đa 20 thiết bị/phiếu mượn.
  - `BR-03`: Chặn trùng mã tài sản trong phiên.
  - `BR-04`: Sự cố mức Khẩn cấp yêu cầu mô tả >= 20 ký tự.
- **Lưu trữ hiện tại:** `$_SESSION` (chưa yêu cầu CSDL).

## 3. Route dự kiến
| Route | Method | Chức năng | File hiện tại |
| :--- | :--- | :--- | :--- |
| `/labs/booking` | GET, POST | Đăng ký mượn phòng | `form1_dangky_phong.php` |
| `/equipment/incidents` | GET, POST | Báo cáo sự cố thiết bị | `form2_bao_hong.php` |
| `/equipment/create` | GET, POST | Thêm thiết bị mới | `form3_them_thietbi.php` |
| `/equipment/loans` | GET, POST | Phiếu mượn trả thiết bị | `form4_muon_tra.php` |
| `/labs/feedback` | GET, POST | Đánh giá & phản hồi | `form5_danh_gia.php` |
| `/team/incidents/submit` | POST | Tích hợp báo hỏng nhóm | `team_integration/bao_hong_nhom.php` |

## 4. Phân công thành viên (Lớp CNTTD2025A)
| STT | Họ và tên | MSSV | Nhiệm vụ chính |
| :--- | :--- | :--- | :--- |
| 1 | Trần Thành Tài | 225002035 | Thiết kế wireframe, code 5 form PHP, validation, CSRF/XSS, `routes.php`, `business_rules.php`, tích hợp `bao_hong_nhom.php` |
| 2 | Phạm Tiến Thành | 225002037 | Rà soát luồng đăng ký phòng & quy tắc nghiệp vụ `BR-01` (trùng ca học) |
| 3 | Trần Tuấn Vương | 225002058 | Đối chiếu danh mục thiết bị, mã tài sản & quy tắc `BR-03` |
| 4 | Phạm Văn Nhật | 225002020 | Kiểm thử ca đúng / thiếu / sai định dạng / XSS và hoàn thiện `README.md` |
| 5 | Bùi Quang Anh | 225001968 | Tích hợp route vào repo nhóm và kiểm tra đồng bộ Git |
##WIREFRAME
+-------------------------------------------------------------------+
| [Logo HNMU] ĐH THỦ ĐÔ HÀ NỘI | Phòng | Báo hỏng | TB | Mượn | ĐG |
+-------------------------------------------------------------------+
|                                |  +-----------------------------+ |
|  TIÊU ĐỀ FORM (H1 lớn)         |  | Nhãn trường 1 *             | |
|  Mô tả ngắn hướng dẫn nhập     |  | [ Input trắng bo góc      ] | |
|                                |  | (Dòng lỗi đỏ nếu sai)       | |
|  [Icon] Email hỗ trợ           |  | Nhãn trường 2 * | Trường 3  | |
|  [Icon] 98 Dương Quảng Hàm     |  | [ Input ]       | [ Select] | |
|  [Icon] (024) 3833-0708        |  | [ Textarea mô tả chi tiết ] | |
|                                |  | [ Nút Submit đen bo tròn →] | |
|                                |  +-----------------------------+ |
+-------------------------------------------------------------------+
| DANH SÁCH BẢN GHI TRONG PHIÊN (Table: Dữ liệu | Badge | Nút Xóa)  |
+-------------------------------------------------------------------+
