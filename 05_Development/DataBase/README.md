# Cơ sở dữ liệu PharmaFlow

[pharmaflow_full.sql](pharmaflow_full.sql) tạo database `pharmaflow2` bằng MySQL 8, dùng InnoDB và `utf8mb4`. Script có 35 bảng cho tài khoản, danh mục, nhà cung cấp, mua hàng, nhập kho theo lô, vị trí kho, kiểm kê, POS, đơn hàng online và thanh toán.

Dữ liệu khởi tạo gồm 4 vai trò, 8 danh mục, 36 sản phẩm, 20 dòng thông tin chi tiết sản phẩm, ngưỡng cảnh báo tồn kho và vị trí tạm `TMP / UNASSIGNED / BIN-UNKNOWN`. Tài khoản ứng dụng, lô tồn kho, đơn hàng và thanh toán được tạo trong quá trình sử dụng.

## Nhập database

1. Kết nối MySQL 8 bằng tài khoản có quyền tạo database. Trong MySQL Workbench, mở `pharmaflow_full.sql`, bật chế độ dừng khi gặp lỗi rồi chạy toàn bộ file.
2. Nếu đã có database `pharmaflow2`, chọn tên mới và sửa hai câu lệnh `CREATE DATABASE` và `USE` ở đầu file trước khi chạy.
3. Sửa `DB_URL`, `DB_USER` và `DB_PWD` trong [DBContext.java](../Pharma_Flow-main/src/java/db/DBContext.java) theo máy đang dùng. Giữ thư mục `web/images/products` khi đóng gói ứng dụng để các đường dẫn ảnh trong database hoạt động.

Có thể nhập từ **Command Prompt** bằng lệnh sau. Nếu `mysql.exe` chưa nằm trong `PATH`, thay `mysql` bằng đường dẫn đầy đủ đến file thực thi.

```bat
mysql -h 127.0.0.1 -P 3306 -u root -p --default-character-set=utf8mb4 < "E:\FA26_ISP392_IS2005_G3\05_Development\DataBase\pharmaflow_full.sql"
```

Chỉ nhập file này cho bản cài mới. Các thay đổi cho danh mục và vị trí kho đã được tích hợp vào lược đồ.

## Tạo tài khoản quản trị đầu tiên

Trong Workbench, chọn database vừa tạo, thay email trong đoạn SQL dưới đây rồi chạy cả đoạn với chế độ dừng khi gặp lỗi. Kết quả cuối trả về mật khẩu ngẫu nhiên để đăng nhập bằng tài khoản `admin`. Hash lưu trong database dùng đúng định dạng của [PasswordUtil.java](../Pharma_Flow-main/src/java/util/PasswordUtil.java).

```sql
USE `pharmaflow2`;

SET @admin_password = LOWER(HEX(RANDOM_BYTES(16)));
SET @admin_salt = RANDOM_BYTES(16);
SET @admin_hash = CONCAT(
  TO_BASE64(@admin_salt), ':',
  TO_BASE64(UNHEX(SHA2(CONCAT(@admin_salt, @admin_password), 256)))
);

START TRANSACTION;
INSERT INTO users (role_id, full_name, email, username, password_hash)
VALUES (1, 'Quản trị PharmaFlow', 'admin@example.invalid', 'admin', @admin_hash);

INSERT INTO staff_profiles (user_id, employee_code)
VALUES (LAST_INSERT_ID(), 'ADMIN-001');
COMMIT;

SELECT @admin_password AS mat_khau_quan_tri;
SET @admin_password = NULL, @admin_salt = NULL, @admin_hash = NULL;
```

Nếu đã đổi tên database, sửa câu `USE` tương ứng. Nếu gặp lỗi sau `START TRANSACTION`, chạy `ROLLBACK;` trong cùng phiên trước khi thử lại.

## Kiểm tra sau khi nhập

```sql
SELECT COUNT(*) AS so_bang
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_TYPE = 'BASE TABLE';
-- Kết quả: 35

SELECT COUNT(*) AS so_san_pham FROM products;
-- Kết quả: 36
```
