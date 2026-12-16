# 💻 HỆ THỐNG QUẢN LÝ PHÒNG THỰC HÀNH VÀ THIẾT BỊ
*(Lab & Equipment Management System)*

> **Đề tài số 04** – Đồ án môn học Lập trình Web (PHP & MySQL)  
> **Repository:** `He-Thong-Quan-Ly-Phong-Thuc-Hanh-Va-Thiet-Bi`

---

## 👥 Danh sách thành viên nhóm

| STT | Họ và tên | Mã sinh viên | Lớp | Vai trò / Nhiệm vụ |
| :-: | :--- | :---: | :---: | :--- |
| 1 | *Trần Thành Tài* | *225002035* | *CNTTD2025A* | Nhóm trưởng, thiết kế CSDL & phân quyền |
| 2 | *Phạm Tiến Thành* | *225002037* | *CNTTD2025A* | Quản lý phòng thực hành & lịch đăng ký |
| 3 | *Trần Tuấn Vương* | *225002058* | *CNTTD2025A* | Quản lý danh mục & trạng thái thiết bị |
| 4 | *Phạm Văn Nhật* | *225002020* | *CNTTD2025A* | Chức năng mượn/trả & báo hỏng thiết bị |
| 5 | *Bùi Quang Anh* | *225001968* | *CNTTD2025A* | Giao diện người dùng (UI/UX) & báo cáo thống kê |

---

## 📝 Giới thiệu đề tài

**Hệ thống Quản lý Phòng thực hành và Thiết bị** là ứng dụng web hỗ trợ nhà trường, giảng viên và cán bộ quản lý phòng máy theo dõi, điều phối việc sử dụng phòng thực hành cũng như kiểm kê tình trạng trang thiết bị theo thời gian thực.

Hệ thống giúp giảm thiểu tình trạng trùng lịch phòng học, thất thoát thiết bị và chậm trễ trong việc tiếp nhận, xử lý sự cố kỹ thuật.

---

## ✨ Chức năng chính

### 1. Phân quyền & Tài khoản
* Đăng nhập, đăng xuất, đổi mật khẩu và quản lý hồ sơ cá nhân.
* Phân quyền người dùng theo vai trò: **Quản trị viên (Admin)**, **Cán bộ quản lý phòng máy**, **Giảng viên / Sinh viên**.

### 2. Quản lý Phòng thực hành
* Thêm, sửa, xóa, tìm kiếm thông tin phòng máy (mã phòng, tên phòng, vị trí, sức chứa).
* Cập nhật trạng thái phòng: *Sẵn sàng*, *Đang sử dụng*, *Đang bảo trì*.
* Đăng ký và duyệt lịch sử dụng phòng thực hành theo ca/tiết học, tự động kiểm tra trùng lịch.

### 3. Quản lý Thiết bị
* Quản lý danh mục thiết bị theo từng phòng (máy tính, máy chiếu, điều hòa, thiết bị mạng...).
* Theo dõi thông số kỹ thuật, ngày nhập, thời hạn bảo hành và trạng thái hoạt động (*Tốt*, *Hỏng*, *Đang sửa chữa*).

### 4. Mượn / Trả & Báo cáo sự cố
* Tạo phiếu mượn – trả thiết bị kèm ghi nhận tình trạng trước và sau khi sử dụng.
* Gửi phiếu báo hỏng thiết bị trực tiếp theo số máy/mã thiết bị để kỹ thuật viên xử lý.

### 5. Thống kê & Báo cáo
* Thống kê tổng số lượng thiết bị theo tình trạng hoạt động và tần suất sử dụng phòng thực hành.
* Xuất danh sách thiết bị và lịch sử bảo trì.

---

## 🛠️ Công nghệ sử dụng

* **Ngôn ngữ Backend:** PHP 8.x
* **Cơ sở dữ liệu:** MySQL / MariaDB
* **Frontend:** HTML5, CSS3, JavaScript (Bootstrap 5)
* **Môi trường phát triển:** XAMPP (Apache + MySQL), Visual Studio Code, Git / GitHub

---

## 📂 Cấu trúc thư mục dự án

```text
He-Thong-Quan-Ly-Phong-Thuc-Hanh-Va-Thiet-Bi/
├── assets/                 # Chứa file tĩnh (CSS, JS, hình ảnh)
│   ├── css/
│   ├── js/
│   └── images/
├── config/                 # Cấu hình kết nối cơ sở dữ liệu (db.php)
├── database/               # File script khởi tạo CSDL (.sql)
├── includes/               # Các thành phần dùng chung (header, sidebar, footer)
├── modules/                # Các module chức năng chính
│   ├── auth/               # Đăng nhập, đăng xuất, phân quyền
│   ├── phong_thuc_hanh/    # CRUD phòng máy & lịch đăng ký
│   ├── thiet_bi/           # CRUD thiết bị & kiểm kê
│   └── su_co/              # Báo hỏng & lịch sử bảo trì
├── index.php               # Trang chủ / Bảng điều khiển (Dashboard)
└── README.md               # Tài liệu hướng dẫn dự án