# QUY TẮC NGHIỆP VỤ (BUSINESS RULES SPECIFICATION)
## DỰ ÁN: PHARMAFLOW - HỆ THỐNG QUẢN LÝ KHO VÀ BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (A SMART INVENTORY & SALES MANAGEMENT SYSTEM FOR PRIVATE PHARMACIES)

---

| **MÃ TÀI LIỆU (DOCUMENT CODE)** | **ISP392-IS2005-G3-REQ-BR-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 - Dự án Phát triển Hệ thống Thông tin (Information Systems Project) |
| **LỚP / HỌC KỲ** | IS2005 - Học kỳ Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 22/09/2026 |
| **PHIÊN BẢN (VERSION)** | 1.0 |
| **TRẠNG THÁI** | Đã hoàn thiện — Sẵn sàng chuyển tiếp giai đoạn Design & Development |
| **TÀI LIỆU THAM CHIẾU** | `ISP392-IS2005-G3-REQ-UCS-v1.0` (Use Case Specification) |
| **NGƯỜI SOẠN** | Senior Business Analysis Agent — Nhóm G3 |

---

### BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi |
| :--- | :--- | :--- | :--- |
| **v0.1** | 20/09/2026 | Hảo, Hùng | Dự thảo Business Rules từ tài liệu nghiệp vụ ban đầu — 12 quy tắc lõi |
| **v0.5** | 21/09/2026 | Trung, Tài, Phát | Bổ sung Business Rules từ các Use Case nâng cao (UC18–UC26); Tích hợp quy định GPP, Luật Dược |
| **v1.0** | 22/09/2026 | Senior BA Agent (G3) | Chuẩn hóa hoàn toàn 30 Business Rules; Phân loại theo 8 nhóm; Đồng bộ với `ISP392-IS2005-G3-REQ-UCS-v1.0` |

---

## PHẦN I: GIỚI THIỆU (INTRODUCTION)

### 1.1. Mục đích tài liệu (Document Purpose)

Tài liệu **Quy tắc Nghiệp vụ (Business Rules Specification — BRS)** này ghi nhận chính thức, hệ thống và có kiểm soát toàn bộ các **Business Rules (BR)** của hệ thống PharmaFlow.

Business Rules là các phát biểu chính sách, ràng buộc hoặc điều kiện kinh doanh mà hệ thống phần mềm **PHẢI** thực thi để đảm bảo tính đúng đắn nghiệp vụ, tuân thủ pháp lý và an toàn điều trị. Chúng là đầu vào trực tiếp cho:

- **Nhóm phát triển (Development Team):** Xác định validation logic, constraint trong database schema, middleware, và business logic layer.
- **Nhóm kiểm thử (QA/QC Team):** Xây dựng Test Cases với điều kiện biên (Boundary Conditions), happy path và negative test scenario.
- **Nhóm kiến trúc giải pháp (Solution Architecture):** Thiết kế constraint trong ERD, trigger trong database, rule engine trong application layer.

### 1.2. Phạm vi áp dụng (Scope)

Tài liệu này bao gồm **30 Business Rules** được trích xuất và hệ thống hóa từ tài liệu Use Case Specification (`ISP392-IS2005-G3-REQ-UCS-v1.0`) và các căn cứ pháp lý:

| STT | Căn cứ pháp lý / Tiêu chuẩn | Nội dung liên quan |
| :---: | :--- | :--- |
| 1 | **Luật Dược số 105/2016/QH13** | Điều kiện bán lẻ thuốc, quản lý thuốc kê đơn (Rx) |
| 2 | **Thông tư 02/2018/TT-BYT (GPP)** | Chuẩn thực hành tốt cơ sở bán lẻ thuốc |
| 3 | **Nghị định 13/2023/NĐ-CP** | Bảo vệ dữ liệu cá nhân — áp dụng cho hồ sơ bệnh nhân |
| 4 | **Thông tư 09/2010/TT-BYT** | Quy định quản lý chất lượng thuốc, nguyên tắc FEFO |

### 1.3. Cấu trúc Business Rule (BR Template)

Mỗi Business Rule được ghi nhận theo cấu trúc chuẩn IEEE/IIBA:

```
BR-ID:               [Mã định danh duy nhất]
Tên:                 [Tên ngắn gọn mô tả quy tắc]
Danh mục:            [Loại quy tắc]
Mức độ:              [Bắt buộc (Mandatory) | Khuyến nghị (Recommended)]
Nguồn gốc:           [Use Case ID(s) liên quan]
Phát biểu:           [Nội dung quy tắc: "Hệ thống PHẢI / KHÔNG ĐƯỢC / CHỈ ĐƯỢC phép..."]
Lý do:               [Lý do nghiệp vụ, pháp lý hoặc an toàn]
Hậu quả vi phạm:     [Điều gì xảy ra nếu quy tắc bị vi phạm]
Triển khai kỹ thuật: [Gợi ý cách hiện thực trong code / DB]
```

---

## PHẦN II: DANH MỤC QUY TẮC NGHIỆP VỤ (BUSINESS RULES CATALOG)

### Bảng tra cứu nhanh 30 Business Rules

| Mã BR | Tên ngắn | Danh mục | Mức độ | Use Case |
| :---: | :--- | :--- | :---: | :---: |
| **BR01** | Mỗi Mã số thuế — một Tenant duy nhất | Định danh & Đăng ký | Bắt buộc | UC1 |
| **BR02** | Yêu cầu độ mạnh mật khẩu | Bảo mật | Bắt buộc | UC1 |
| **BR03** | Phân quyền RBAC nghiêm ngặt | Bảo mật | Bắt buộc | UC2 |
| **BR04** | Đổi mật khẩu lần đăng nhập đầu tiên | Bảo mật | Bắt buộc | UC2 |
| **BR05** | Tự động khóa màn hình sau 30 phút | Bảo mật | Bắt buộc | UC3 |
| **BR06** | Khóa tài khoản sau 5 lần đăng nhập sai | Bảo mật | Bắt buộc | UC3 |
| **BR07** | Phân loại bắt buộc Rx / OTC | Y tế & Pháp lý | Bắt buộc | UC4 |
| **BR08** | Không xóa vĩnh viễn thuốc có lịch sử giao dịch | Toàn vẹn dữ liệu | Bắt buộc | UC4 |
| **BR09** | Email nhà cung cấp là bắt buộc | Kinh doanh | Bắt buộc | UC5 |
| **BR10** | Quản lý kho bắt buộc theo Lô và HSD | Kho & Y tế | Bắt buộc | UC6 |
| **BR11** | Nguyên tắc FEFO — Xuất kho hạn sớm nhất trước | Kho | Bắt buộc | UC6, UC10 |
| **BR12** | Khóa sửa giá tại POS với nhân viên | Bảo mật & Tài chính | Bắt buộc | UC7 |
| **BR13** | Bắt buộc xác nhận đơn Rx khi có thuốc kê đơn | Y tế & Pháp lý | Bắt buộc | UC7, UC19 |
| **BR14** | Bắt buộc xác định phương thức thanh toán | Tài chính & Vận hành | Bắt buộc | UC8 |
| **BR15** | In Số lô và HSD trên mọi biên lai | Y tế & Pháp lý | Bắt buộc | UC9 |
| **BR16** | Nghiêm cấm tồn kho âm | Kho | Bắt buộc | UC10 |
| **BR17** | Cảnh báo tồn kho khi chạm ngưỡng tối thiểu | Kho | Bắt buộc | UC11 |
| **BR18** | Cấm bán thuốc quá hạn sử dụng | Y tế & Pháp lý | Bắt buộc | UC12 |
| **BR19** | Chỉ Admin mới được phê duyệt đơn đặt hàng PO | Tài chính & Phân quyền | Bắt buộc | UC13 |
| **BR20** | Nhân viên không thấy doanh thu / lợi nhuận | Bảo mật & Phân quyền | Bắt buộc | UC15 |
| **BR21** | COGS tính theo giá vốn lô xuất kho thực tế (FEFO) | Tài chính | Bắt buộc | UC16 |
| **BR22** | Nghiêm cấm gửi thông tin cá nhân bệnh nhân lên AI | Bảo mật & Pháp lý | Bắt buộc | UC17 |
| **BR23** | Tồn kho lưu theo đơn vị cơ sở nhỏ nhất | Kho | Bắt buộc | UC18 |
| **BR24** | Bắt buộc đính kèm đơn thuốc khi bán Rx | Y tế & Pháp lý | Bắt buộc | UC19 |
| **BR25** | Bảo vệ dữ liệu sức khỏe bệnh nhân | Bảo mật & Pháp lý | Bắt buộc | UC20 |
| **BR26** | Dược sĩ kiểm định hàng trả — Không đổi trả thuốc lạnh | Y tế | Bắt buộc | UC21 |
| **BR27** | Bắt buộc mở ca trước khi dùng POS | Vận hành | Bắt buộc | UC23 |
| **BR28** | Chỉ Dược sĩ mới được bỏ qua cảnh báo DDI nghiêm trọng | Y tế & An toàn | Bắt buộc | UC24 |
| **BR29** | Đồng bộ Cổng Dược trong vòng 24 giờ | Pháp lý (GPP) | Bắt buộc | UC25 |
| **BR30** | Nghiêm cấm khuyến mãi giảm giá thuốc Rx | Y tế & Pháp lý | Bắt buộc | UC26 |

---

## PHẦN III: ĐẶC TẢ CHI TIẾT TỪNG BUSINESS RULE

---

### NHÓM 1: QUY TẮC ĐỊNH DANH & ĐĂNG KÝ (IDENTITY & REGISTRATION RULES)

---

#### BR01 — Mỗi Mã số thuế chỉ gắn với một Tenant duy nhất

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR01 |
| **Tên** | Unique Pharmacy Tenant per Tax Code |
| **Danh mục** | Định danh & Đăng ký |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC1 — Đăng ký nhà thuốc & Tạo Admin |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13; Thông tư 02/2018/TT-BYT |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** từ chối đăng ký một Nhà thuốc mới nếu Mã số thuế (Tax ID) hoặc Địa chỉ email quản trị đã tồn tại trong cơ sở dữ liệu, bất kể tên nhà thuốc có khác nhau hay không.

**Lý do nghiệp vụ:** Mỗi cơ sở bán lẻ thuốc tại Việt Nam được cấp một giấy phép kinh doanh duy nhất gắn với Mã số thuế. Cho phép đăng ký trùng lặp sẽ dẫn đến mất kiểm soát dữ liệu đa tenant, sai lệch báo cáo thuế và gian lận nghiệp vụ.

**Hậu quả vi phạm:** Dữ liệu bán hàng, kho hàng của hai nhà thuốc khác nhau bị lẫn lộn; Rủi ro pháp lý nghiêm trọng về sở hữu dữ liệu và trách nhiệm tuân thủ GPP.

**Triển khai kỹ thuật:**
```sql
-- Database constraint
ALTER TABLE pharmacies ADD CONSTRAINT uq_pharmacy_tax_id UNIQUE (tax_id);
ALTER TABLE users ADD CONSTRAINT uq_admin_email UNIQUE (email);
-- Application: SELECT COUNT(*) FROM pharmacies WHERE tax_id = :inputTaxId;
-- If COUNT > 0 → Reject with error: PHARMACY_TAX_ID_DUPLICATE
```

---

#### BR02 — Yêu cầu độ mạnh mật khẩu và bắt buộc mã hóa Bcrypt

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR02 |
| **Tên** | Password Strength & Bcrypt Encryption Policy |
| **Danh mục** | Bảo mật |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC1, UC3 |
| **Căn cứ pháp lý** | Nghị định 13/2023/NĐ-CP — Điều 26 (An toàn dữ liệu) |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** từ chối mọi mật khẩu không đáp ứng đồng thời: tối thiểu **8 ký tự**, có ít nhất **1 chữ hoa** (A–Z), **1 chữ số** (0–9), **1 ký tự đặc biệt** (`!@#$%^&*`).
>
> Hệ thống **PHẢI** lưu mật khẩu bằng **Bcrypt** với Salt Rounds **≥ 10**. **KHÔNG ĐƯỢC** lưu mật khẩu plaintext hoặc mã hóa đảo ngược.

**Triển khai kỹ thuật:**
```javascript
const passwordRegex = /^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,}$/;
const bcrypt = require('bcrypt');
const hashedPassword = await bcrypt.hash(plainPassword, 10); // saltRounds = 10
```

---

### NHÓM 2: QUY TẮC BẢO MẬT & PHÂN QUYỀN (SECURITY & ACCESS CONTROL RULES)

---

#### BR03 — Phân quyền RBAC nghiêm ngặt theo 3 vai trò

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR03 |
| **Tên** | Role-Based Access Control (RBAC) Strict Enforcement |
| **Danh mục** | Bảo mật & Phân quyền |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC2 — Quản lý tài khoản & Phân quyền |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** thực thi mô hình phân quyền RBAC với 3 vai trò cố định:

| Vai trò | Phạm vi quyền hạn |
| :--- | :--- |
| **Admin** | Toàn quyền trên mọi chức năng hệ thống |
| **Pharmacist** | Nhập kho, duyệt Rx, xử lý DDI, đề xuất PO, xem dashboard kho |
| **Staff** | Chỉ POS bán hàng, thanh toán, mở/chốt ca, đổi trả cơ bản |

> Vai trò **Staff KHÔNG ĐƯỢC** xem: giá vốn, lợi nhuận gộp, báo cáo tài chính, giá trị tồn kho, hay sửa giá niêm yết.

**Triển khai kỹ thuật:**
```javascript
// JWT payload: { "userId": "...", "role": "staff", "pharmacyId": "..." }
const requireRole = (...roles) => (req, res, next) => {
  if (!roles.includes(req.user.role)) return res.status(403).json({ error: 'FORBIDDEN' });
  next();
};
// Example: router.get('/reports/profit', requireRole('admin'), handler);
```

---

#### BR04 — Bắt buộc đổi mật khẩu tạm thời ở lần đăng nhập đầu tiên

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR04 |
| **Tên** | Mandatory First-Login Password Change |
| **Danh mục** | Bảo mật |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC2 — Quản lý tài khoản |

**Phát biểu (Statement):**
> Khi Admin tạo tài khoản nhân viên mới, cờ `must_change_password = true` **PHẢI** được bật. Tại lần đăng nhập đầu tiên, hệ thống **PHẢI** chặn truy cập hệ thống và **BẮT BUỘC** người dùng đặt mật khẩu mới thỏa mãn BR02 trước khi tiếp tục.

---

#### BR05 — Tự động khóa màn hình sau 30 phút không hoạt động

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR05 |
| **Tên** | Auto-Lock Screen after 30 Minutes Inactivity |
| **Danh mục** | Bảo mật |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC3 — Đăng nhập an toàn |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** tự động đăng xuất phiên làm việc (invalidate JWT Token) và hiển thị màn hình khóa sau **30 phút** không có bất kỳ tương tác nào từ người dùng.

**Lý do nghiệp vụ:** Ngăn chặn nhân viên rời quầy mà không đăng xuất, bảo vệ dữ liệu khi thiết bị bị bỏ ngỏ tại khu vực bán hàng.

---

#### BR06 — Khóa tài khoản sau 5 lần đăng nhập thất bại liên tiếp

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR06 |
| **Tên** | Account Lockout after 5 Consecutive Failed Login Attempts |
| **Danh mục** | Bảo mật |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC3 — Đăng nhập an toàn |

**Phát biểu (Statement):**
> Sau **5 lần đăng nhập thất bại liên tiếp**, tài khoản **PHẢI** bị tạm khóa trong **15 phút** và hiển thị thông báo rõ ràng. Sau 15 phút, tài khoản tự động mở khóa. Admin có thể mở khóa thủ công bất kỳ lúc nào.

**Triển khai kỹ thuật:**
```sql
-- users table: failed_login_count INTEGER DEFAULT 0, locked_until TIMESTAMP NULL
-- Logic: IF failed_login_count >= 5 THEN SET locked_until = NOW() + INTERVAL '15 minutes'
```

---

### NHÓM 3: QUY TẮC QUẢN LÝ DỮ LIỆU GỐC (MASTER DATA RULES)

---

#### BR07 — Phân loại bắt buộc Rx / OTC cho mọi sản phẩm thuốc

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR07 |
| **Tên** | Mandatory Rx/OTC Drug Classification |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC4 — Quản lý danh mục thuốc |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13 — Điều 54 |

**Phát biểu (Statement):**
> Mọi sản phẩm thuốc trong hệ thống **PHẢI** được phân loại một trong hai: `Rx` hoặc `OTC`. Trường phân loại này **KHÔNG ĐƯỢC** để trống (NOT NULL) và **KHÔNG CÓ** giá trị mặc định tự động — người dùng phải chủ động chọn.

**Lý do nghiệp vụ:** Phân loại Rx/OTC là cơ sở để kích hoạt quy trình bán hàng có kiểm soát (UC19), cảnh báo DDI (UC24), và đồng bộ Cổng Dược Quốc Gia (UC25).

---

#### BR08 — Nghiêm cấm xóa vĩnh viễn thuốc đã có lịch sử giao dịch

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR08 |
| **Tên** | Soft Delete Only for Products with Transaction History |
| **Danh mục** | Toàn vẹn dữ liệu |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC4 |
| **Căn cứ pháp lý** | Thông tư 02/2018/TT-BYT — Lưu trữ hồ sơ tối thiểu 5 năm |

**Phát biểu (Statement):**
> Hệ thống **KHÔNG ĐƯỢC** thực hiện lệnh `DELETE` (Hard Delete) đối với sản phẩm đã xuất hiện trong bất kỳ giao dịch nhập kho, bán hàng, hoặc đơn đặt hàng nào. **CHỈ ĐƯỢC** đặt `is_active = false` (Soft Delete).

---

#### BR09 — Email nhà cung cấp là thông tin bắt buộc

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR09 |
| **Tên** | Supplier Email Mandatory for PO Automation |
| **Danh mục** | Kinh doanh |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC5, UC13 |

**Phát biểu (Statement):**
> Trường `supplier_email` **PHẢI** được điền với định dạng email hợp lệ khi thêm hồ sơ Nhà cung cấp. Đây là phương tiện duy nhất để gửi tự động Đơn đặt hàng (PO PDF) qua SendGrid API.

---

### NHÓM 4: QUY TẮC QUẢN LÝ KHO & FEFO (INVENTORY & FEFO RULES)

---

#### BR10 — Mọi lô hàng nhập kho bắt buộc ghi Số lô và Hạn sử dụng

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR10 |
| **Tên** | Mandatory Batch Number and Expiry Date for Stock Receipt |
| **Danh mục** | Kho & Y tế |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC6 — Nhập hàng mới vào kho |
| **Căn cứ pháp lý** | Thông tư 09/2010/TT-BYT — Điều 5 (Quản lý chất lượng thuốc theo lô) |

**Phát biểu (Statement):**
> Mọi Phiếu nhập kho **PHẢI** chứa cho từng dòng sản phẩm:
> - `batch_number`: Số lô sản xuất — NOT NULL, NOT EMPTY
> - `expiry_date`: Ngày hết hạn — NOT NULL, phải là ngày tương lai
> - `expiry_date` **PHẢI** cách ngày nhập kho ít nhất **180 ngày (6 tháng)**

---

#### BR11 — Nguyên tắc FEFO: Lô hạn sớm nhất được xuất trước

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR11 |
| **Tên** | FEFO (First-Expired, First-Out) Mandatory Execution |
| **Danh mục** | Kho |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC6, UC10 |
| **Căn cứ pháp lý** | Thông tư 09/2010/TT-BYT; WHO Good Distribution Practice |

**Phát biểu (Statement):**
> Khi trừ tồn kho cho bất kỳ giao dịch bán hàng nào, hệ thống **PHẢI** ưu tiên trừ từ lô có `expiry_date` **SỚM NHẤT** trong số các lô còn tồn kho, bất kể thứ tự nhập kho.

**Ví dụ minh họa:**
```
Sản phẩm: Paracetamol 500mg
  Lô A — HSD: 2025-03-01 — Còn 50 viên ← FEFO trừ trước
  Lô B — HSD: 2025-08-15 — Còn 200 viên
Bán 30 viên → Trừ 30 từ Lô A
```

**Triển khai kỹ thuật:**
```sql
SELECT id, batch_number, expiry_date, quantity_available
FROM inventory_batches
WHERE product_id = :productId
  AND quantity_available > 0
  AND expiry_date > CURRENT_DATE
ORDER BY expiry_date ASC   -- FEFO: Earliest expiry first
LIMIT 1;
```

---

#### BR16 — Nghiêm cấm tồn kho âm

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR16 |
| **Tên** | Prohibition of Negative Inventory |
| **Danh mục** | Kho |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC10 — Tự động trừ kho FEFO |

**Phát biểu (Statement):**
> Sau mỗi lệnh trừ kho, số lượng `quantity_available` của mỗi lô hàng **KHÔNG BAO GIỜ** được nhỏ hơn `0`. Nếu số lượng yêu cầu bán vượt tồn kho thực tế, hệ thống **PHẢI** từ chối giao dịch và thông báo lỗi ngay tại POS.

**Triển khai kỹ thuật:**
```sql
ALTER TABLE inventory_batches
  ADD CONSTRAINT chk_no_negative_stock CHECK (quantity_available >= 0);
```

---

#### BR17 — Cảnh báo tồn kho khi chạm ngưỡng tối thiểu

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR17 |
| **Tên** | Low Stock Alert at Minimum Threshold |
| **Danh mục** | Kho |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC11 |

**Phát biểu (Statement):**
> Sau mỗi giao dịch trừ kho, nếu tổng tồn kho của sản phẩm **≤ `min_threshold`** đã cấu hình trong UC4, hệ thống **PHẢI** tự động: (1) Hiển thị badge cảnh báo đỏ trên header; (2) Thêm sản phẩm vào danh sách đặt hàng (UC13); (3) Gửi Push Notification cho Dược sĩ và Admin.

---

### NHÓM 5: QUY TẮC BÁN HÀNG POS (POINT-OF-SALE RULES)

---

#### BR12 — Nhân viên bán hàng không được sửa giá niêm yết tại POS

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR12 |
| **Tên** | Staff Cannot Modify Unit Price at POS |
| **Danh mục** | Bảo mật & Tài chính |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC7 |

**Phát biểu (Statement):**
> Người dùng có vai trò `Staff` **KHÔNG ĐƯỢC PHÉP** chỉnh sửa trường `unit_price` của bất kỳ dòng sản phẩm nào trong giỏ hàng. Trường giá **PHẢI** bị khóa (readonly) với vai trò Staff. Mọi điều chỉnh giá đặc biệt chỉ từ Admin/Pharmacist và phải được ghi log audit.

---

#### BR13 — Bắt buộc kiểm tra đơn thuốc khi giỏ hàng có thuốc Rx

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR13 |
| **Tên** | Mandatory Prescription Check for Rx Drug in Cart |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC7, UC19 |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13 — Điều 54, khoản 2 |

**Phát biểu (Statement):**
> Khi giỏ hàng POS chứa ít nhất một sản phẩm có phân loại `Rx`, hệ thống **PHẢI** ngăn hoàn tất thanh toán cho đến khi nhân viên đã thực hiện UC19 (đính kèm ảnh đơn thuốc hoặc thông tin bác sĩ kê đơn hợp lệ). Không có ngoại lệ.

---

#### BR14 — Mọi đơn hàng phải xác định phương thức thanh toán

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR14 |
| **Tên** | Payment Method Mandatory for All Orders |
| **Danh mục** | Tài chính & Vận hành |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC8 |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** yêu cầu chọn ít nhất một phương thức thanh toán (`Tiền mặt`, `VietQR`, `Quẹt thẻ`, `Ví điện tử`, hoặc kết hợp) trước khi lưu đơn hàng. Đây là cơ sở bắt buộc để đối soát tiền mặt khi chốt ca (UC23).

---

#### BR15 — Biên lai bán hàng bắt buộc in Số lô và Hạn sử dụng

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR15 |
| **Tên** | Batch Number and Expiry Date Required on Sales Receipt |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC9 |
| **Căn cứ pháp lý** | Thông tư 02/2018/TT-BYT — Điều 10 |

**Phát biểu (Statement):**
> Mọi biên lai PharmaFlow **PHẢI** hiển thị cho từng dòng thuốc: Tên thuốc, Hoạt chất, **Số lô (Batch No)**, **Hạn sử dụng (Expiry Date)**, Số lượng, Đơn giá, Thành tiền, và Hướng dẫn dùng thuốc.

---

### NHÓM 6: QUY TẮC Y TẾ & AN TOÀN ĐIỀU TRỊ (MEDICAL & PATIENT SAFETY RULES)

---

#### BR18 — Cấm tuyệt đối bán thuốc đã quá hạn sử dụng

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR18 |
| **Tên** | Absolute Prohibition on Selling Expired Drugs |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC12, UC7 |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13 — Điều 59 |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** tự động kiểm tra `expiry_date` của mọi lô khi thêm vào giỏ hàng POS. Lô nào có `expiry_date <= CURRENT_DATE` **PHẢI** bị đặt trạng thái `EXPIRED` và **TUYỆT ĐỐI KHÔNG ĐƯỢC** xuất hiện trong kết quả tìm kiếm POS hoặc được tính vào tồn kho có thể bán.

---

#### BR22 — Nghiêm cấm gửi thông tin cá nhân bệnh nhân lên dịch vụ AI đám mây

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR22 |
| **Tên** | Privacy-Preserving AI Data Policy — No PII to AI |
| **Danh mục** | Bảo mật & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC17 |
| **Căn cứ pháp lý** | Nghị định 13/2023/NĐ-CP — Điều 11 |

**Phát biểu (Statement):**
> Dữ liệu gửi đến Google Gemini AI API **PHẢI** được **ẩn danh hóa hoàn toàn** trước khi truyền tải. **TUYỆT ĐỐI KHÔNG ĐƯỢC** bao gồm: Tên bệnh nhân, SĐT, Ngày sinh, Địa chỉ, Chẩn đoán bệnh, hoặc bất kỳ PII nào. Chỉ dữ liệu tổng hợp thống kê (aggregated time-series sales data) được phép gửi.

---

#### BR24 — Không thể hoàn tất bán hàng Rx nếu chưa đính kèm đơn thuốc hợp lệ

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR24 |
| **Tên** | Prescription Attachment Required Before Rx Sale |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC19 |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13 — Điều 54; Thông tư 02/2018/TT-BYT |

**Phát biểu (Statement):**
> Nút "Thanh toán" **PHẢI** bị vô hiệu hóa khi giỏ hàng có bất kỳ sản phẩm Rx chưa có ít nhất một trong hai: (1) `prescription_image_url` không NULL; hoặc (2) `prescriber_name` + `medical_facility` không NULL và không rỗng.

---

#### BR25 — Bảo vệ nghiêm ngặt dữ liệu sức khỏe bệnh nhân

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR25 |
| **Tên** | Strict Patient Health Data Protection |
| **Danh mục** | Bảo mật & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC20 |
| **Căn cứ pháp lý** | Nghị định 13/2023/NĐ-CP |

**Phát biểu (Statement):**
> 1. Hồ sơ bệnh nhân (Họ tên, SĐT, Bệnh lý, Tiền sử dị ứng) **CHỈ ĐƯỢC** truy cập bởi `Admin` hoặc `Pharmacist` đúng tenant.
> 2. Vai trò `Staff` **KHÔNG ĐƯỢC** xem lịch sử bệnh lý.
> 3. Khi phát hiện bệnh nhân có tiền sử dị ứng với hoạt chất trong đơn hàng, hệ thống **PHẢI** phát cảnh báo đỏ tức thời.

---

#### BR26 — Dược sĩ kiểm định hàng trả — Cấm đổi trả thuốc chuỗi lạnh

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR26 |
| **Tên** | Drug Return Policy and Cold Chain Restriction |
| **Danh mục** | Y tế & Kinh doanh |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC21 |

**Phát biểu (Statement):**
> 1. Thuốc trả lại **PHẢI** được Dược sĩ kiểm tra vật lý (bao bì, màu sắc, mùi) trước khi nhập lại kho.
> 2. Thuốc hợp lệ **PHẢI** được nhập lại vào đúng số lô ban đầu trên hóa đơn gốc.
> 3. Thuốc yêu cầu bảo quản lạnh (vắc-xin, insulin, men vi sinh lỏng) **TUYỆT ĐỐI KHÔNG ĐƯỢC** đổi trả.

---

#### BR28 — Chỉ Dược sĩ mới có quyền bỏ qua cảnh báo DDI nghiêm trọng

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR28 |
| **Tên** | Pharmacist-Only Override for Critical DDI Alert |
| **Danh mục** | Y tế & An toàn điều trị |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC24 |

**Phát biểu (Statement):**
> Khi phát hiện tương tác thuốc mức **Contraindicated** hoặc **Severe**:
> 1. Hệ thống **PHẢI** hiển thị popup cảnh báo đỏ non-dismissible.
> 2. Nút "Override" **CHỈ** hiển thị với `Pharmacist` hoặc `Admin`.
> 3. Khi Dược sĩ nhấn Override, hệ thống **PHẢI** bắt buộc nhập lý do chuyên môn (tối thiểu 10 ký tự) và ghi audit log đầy đủ.
> 4. Vai trò `Staff` **KHÔNG CÓ** nút Override; chỉ có thể xóa một trong hai thuốc khỏi giỏ hàng.

---

### NHÓM 7: QUY TẮC TÀI CHÍNH & BÁO CÁO (FINANCIAL RULES)

---

#### BR19 — Chỉ Admin mới được phê duyệt và gửi đơn đặt hàng chính thức

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR19 |
| **Tên** | Admin-Only Purchase Order Approval Authority |
| **Danh mục** | Tài chính & Phân quyền |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC13 |

**Phát biểu (Statement):**
> Dược sĩ **CHỈ ĐƯỢC** tạo PO ở trạng thái `Draft`. Để PO chuyển sang `Ordered` (gửi email cho NCC), **PHẢI** có hành động phê duyệt từ người dùng có vai trò `Admin`. Hệ thống **KHÔNG ĐƯỢC** tự động gửi PO mà không có phê duyệt của Admin.

---

#### BR20 — Nhân viên bán hàng không được xem doanh thu / lợi nhuận tổng

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR20 |
| **Tên** | Staff Cannot View Revenue or Profit Data |
| **Danh mục** | Bảo mật & Phân quyền |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC15, UC16 |

**Phát biểu (Statement):**
> Vai trò `Staff` **KHÔNG ĐƯỢC PHÉP** truy cập hoặc xem: Tổng doanh thu, COGS, Biên lợi nhuận gộp, hoặc Tổng giá trị tồn kho. Dashboard Staff **CHỈ** hiển thị dữ liệu ca bán của chính họ.

---

#### BR21 — COGS tính theo giá vốn thực tế lô xuất bán FEFO

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR21 |
| **Tên** | FEFO-Based Actual Cost COGS Calculation |
| **Danh mục** | Tài chính |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC16 |

**Phát biểu (Statement):**
> Hệ thống **PHẢI** tính COGS dựa trên giá vốn nhập (`purchase_price`) của **lô hàng thực tế đã xuất bán theo FEFO** (ghi trong `Inventory_Logs`). **KHÔNG ĐƯỢC** dùng giá vốn trung bình (Average Cost) hoặc LIFO.

---

### NHÓM 8: QUY TẮC TUÂN THỦ GPP & VẬN HÀNH (GPP COMPLIANCE & OPERATIONS RULES)

---

#### BR23 — Tồn kho luôn lưu theo đơn vị cơ sở nhỏ nhất

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR23 |
| **Tên** | Inventory Stored in Smallest Base Unit |
| **Danh mục** | Kho |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC18 |

**Phát biểu (Statement):**
> Cột `quantity_available` **PHẢI** luôn lưu theo đơn vị tính cơ sở nhỏ nhất (Base Unit — thường là **Viên** hoặc **Gói**), không phải Vỉ hay Hộp.
>
> *Ví dụ:* Nhập 10 Hộp (5 Vỉ × 10 Viên/Vỉ = 50 Viên/Hộp) → Lưu `quantity_available = 500` viên.
>
> Giao diện hiển thị theo đơn vị bất kỳ, nhưng phép tính và lưu trữ **PHẢI** ở Base Unit để triệt tiêu sai số làm tròn.

---

#### BR27 — Bắt buộc mở ca làm việc trước khi sử dụng màn hình POS

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR27 |
| **Tên** | Open Shift Required Before POS Access |
| **Danh mục** | Vận hành |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC23 |

**Phát biểu (Statement):**
> Mỗi khi người dùng cố truy cập màn hình POS, hệ thống **PHẢI** kiểm tra có ca làm việc đang ở trạng thái `Open` không. Nếu không có, hệ thống **PHẢI** chuyển hướng đến màn hình "Mở ca mới" và **KHÔNG CHO PHÉP** thực hiện bất kỳ giao dịch nào cho đến khi ca được mở với số tiền đầu ca được khai báo.

---

#### BR29 — Đồng bộ dữ liệu lên Cổng Dược Quốc Gia trong vòng 24 giờ

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR29 |
| **Tên** | 24-Hour GPP Compliance Sync to National Drug Portal |
| **Danh mục** | Pháp lý (GPP) |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC25 |
| **Căn cứ pháp lý** | Thông tư 02/2018/TT-BYT — Điều 12 |

**Phát biểu (Statement):**
> Mọi Hóa đơn bán hàng và Phiếu nhập kho **PHẢI** được đưa vào hàng đợi đồng bộ và gửi thành công lên Cổng Dược Quốc Gia (DAV API) trong vòng **24 giờ** kể từ khi phát sinh. Nếu thất bại, hệ thống **PHẢI** tự động retry theo Exponential Backoff và đánh dấu trạng thái `SYNC_FAILED` với thông báo cho Admin.

---

#### BR30 — Nghiêm cấm tạo khuyến mãi giảm giá cho thuốc kê đơn (Rx)

| Trường | Nội dung |
| :--- | :--- |
| **BR-ID** | BR30 |
| **Tên** | No Discount Promotion on Prescription Drugs |
| **Danh mục** | Y tế & Pháp lý |
| **Mức độ** | **Bắt buộc (Mandatory)** |
| **Nguồn gốc Use Case** | UC26 |
| **Căn cứ pháp lý** | Luật Dược 105/2016/QH13 — Điều 102 |

**Phát biểu (Statement):**
> Hệ thống **TUYỆT ĐỐI KHÔNG ĐƯỢC** áp dụng bất kỳ mức giảm giá theo % hoặc theo số tiền nào cho sản phẩm có phân loại `Rx`. Nếu Admin chọn sản phẩm Rx trong chương trình khuyến mãi, hệ thống **PHẢI** loại trừ tự động và thông báo lý do.
>
> *Lưu ý:* Chương trình tích điểm thành viên (Loyalty Points) không bị giới hạn bởi quy tắc này.

---

## PHẦN IV: MA TRẬN TÁC ĐỘNG & TRUY VẾT (IMPACT ANALYSIS MATRIX)

### 4.1. Ma trận BR ↔ Use Case (Traceability)

| Mã BR | Tên ngắn | UC liên quan | Phụ trách | Ưu tiên |
| :---: | :--- | :---: | :---: | :---: |
| BR01 | Unique Tenant per Tax Code | UC1 | HẢO | 🔴 P1 |
| BR02 | Password Strength & Bcrypt | UC1, UC3 | HẢO | 🔴 P1 |
| BR03 | RBAC Strict Enforcement | UC2 | HẢO | 🔴 P1 |
| BR04 | First-Login Password Change | UC2 | HẢO | 🟡 P2 |
| BR05 | Auto-Lock 30 Minutes | UC3 | HẢO | 🟡 P2 |
| BR06 | Account Lockout Policy | UC3 | HẢO | 🔴 P1 |
| BR07 | Mandatory Rx/OTC Classification | UC4 | HẢO | 🔴 P1 |
| BR08 | Soft Delete Only | UC4 | HẢO | 🔴 P1 |
| BR09 | Supplier Email Mandatory | UC5, UC13 | HẢO | 🟡 P2 |
| BR10 | Batch & Expiry Date Mandatory | UC6 | TRUNG | 🔴 P1 |
| BR11 | FEFO Mandatory Execution | UC6, UC10 | TRUNG | 🔴 P1 |
| BR12 | Staff Cannot Modify Unit Price | UC7 | TRUNG | 🔴 P1 |
| BR13 | Mandatory Rx Check at POS | UC7, UC19 | TRUNG/TÀI | 🔴 P1 |
| BR14 | Payment Method Mandatory | UC8 | TRUNG | 🔴 P1 |
| BR15 | Batch & Expiry on Receipt | UC9 | TRUNG | 🔴 P1 |
| BR16 | No Negative Inventory | UC10 | TRUNG | 🔴 P1 |
| BR17 | Low Stock Alert | UC11 | TRUNG | 🔴 P1 |
| BR18 | No Expired Drug Sales | UC12, UC7 | HÙNG | 🔴 P1 |
| BR19 | Admin-Only PO Approval | UC13 | HÙNG | 🔴 P1 |
| BR20 | Staff Cannot View Revenue | UC15, UC16 | HÙNG | 🔴 P1 |
| BR21 | FEFO-Based COGS | UC16 | HÙNG | 🟡 P2 |
| BR22 | No PII to AI Service | UC17 | HÙNG | 🔴 P1 |
| BR23 | Base Unit Inventory Storage | UC18 | TÀI | 🔴 P1 |
| BR24 | Prescription Before Rx Payment | UC19 | TÀI | 🔴 P1 |
| BR25 | Patient Data Protection | UC20 | TÀI | 🔴 P1 |
| BR26 | Drug Return & Cold Chain Policy | UC21 | TÀI | 🟡 P2 |
| BR27 | Open Shift Before POS | UC23 | PHÁT | 🔴 P1 |
| BR28 | Pharmacist-Only DDI Override | UC24 | PHÁT | 🔴 P1 |
| BR29 | 24-Hour GPP Sync | UC25 | PHÁT | 🔴 P1 |
| BR30 | No Discount on Rx Drugs | UC26 | PHÁT | 🟡 P2 |

**Chú thích mức độ ưu tiên:**
- 🔴 **P1 (Critical):** Phải hoàn thành trước go-live — Vi phạm gây rủi ro pháp lý hoặc mất an toàn điều trị
- 🟡 **P2 (High):** Phải hoàn thành trong Sprint chính — Vi phạm ảnh hưởng nghiêm trọng nghiệp vụ
- 🟢 **P3 (Medium):** Có thể trì hoãn — Vi phạm gây bất tiện nhưng không nguy hiểm

---

## PHẦN V: HƯỚNG DẪN TRIỂN KHAI (IMPLEMENTATION GUIDELINES)

### 5.1. Kiến trúc 3 lớp thực thi Business Rules

```
┌─────────────────────────────────────────────────────────────────┐
│  LAYER 1: UI/Frontend Validation (React/Vue)                    │
│  → Phản hồi tức thời, UX protection                            │
│  → Áp dụng: BR02, BR07, BR12, BR13, BR14, BR17, BR24, BR28,   │
│             BR30                                                 │
└────────────────────────────────────┬────────────────────────────┘
                                     ↓
┌─────────────────────────────────────────────────────────────────┐
│  LAYER 2: Application Business Logic (Backend Service Layer)    │
│  → Enforced before DB write, sau auth check                     │
│  → Áp dụng: BR01, BR03, BR04, BR05, BR06, BR08, BR09, BR10,   │
│             BR11, BR15, BR18, BR19, BR20, BR21, BR22, BR25,    │
│             BR26, BR27, BR28, BR29, BR30                         │
└────────────────────────────────────┬────────────────────────────┘
                                     ↓
┌─────────────────────────────────────────────────────────────────┐
│  LAYER 3: Database Constraints (Last Line of Defense)           │
│  → UNIQUE, CHECK, NOT NULL, FK, TRIGGER                         │
│  → Áp dụng: BR01 (UNIQUE), BR02 (CHECK), BR10 (NOT NULL),      │
│             BR16 (CHECK quantity >= 0), BR23 (INTEGER base unit) │
└─────────────────────────────────────────────────────────────────┘
```

### 5.2. Business Rules cần Background Jobs / Cron

| BR | Cơ chế kỹ thuật đề xuất |
| :--- | :--- |
| **BR11** | SQL `ORDER BY expiry_date ASC` trong query xuất kho real-time |
| **BR17** | Database trigger sau mỗi UPDATE inventory_batches |
| **BR18** | Cron job chạy mỗi 00:00 đặt `status = 'EXPIRED'`; POS filter `expiry_date > NOW()` |
| **BR29** | Background job queue (BullMQ/Redis) + Exponential Backoff retry |
| **BR28** | Context-aware UI component kiểm tra role từ JWT |

---

## PHẦN VI: GLOSSARY — BẢNG THUẬT NGỮ NGHIỆP VỤ

| Thuật ngữ | Định nghĩa |
| :--- | :--- |
| **Business Rule (BR)** | Phát biểu chính sách hoặc ràng buộc nghiệp vụ mà hệ thống phải thực thi |
| **RBAC** | Role-Based Access Control — Phân quyền dựa theo vai trò |
| **FEFO** | First-Expired, First-Out — Lô hạn dùng sớm nhất xuất trước |
| **Soft Delete** | Xóa logic — Đặt `is_active = false` thay vì xóa thực sự khỏi DB |
| **Hard Delete** | Xóa vật lý — Xóa bản ghi khỏi database, không thể phục hồi |
| **COGS** | Cost of Goods Sold — Giá vốn hàng bán |
| **PII** | Personally Identifiable Information — Thông tin nhận dạng cá nhân |
| **DDI** | Drug-Drug Interaction — Tương tác thuốc-thuốc |
| **Rx** | Prescription Drug — Thuốc kê đơn, bắt buộc có đơn bác sĩ |
| **OTC** | Over-The-Counter Drug — Thuốc không kê đơn |
| **GPP** | Good Pharmacy Practice — Chuẩn thực hành tốt cơ sở bán lẻ thuốc |
| **DAV** | Drug Administration of Vietnam — Cục Quản lý Dược, Bộ Y tế VN |
| **PO** | Purchase Order — Đơn đặt hàng mua thuốc |
| **Tenant** | Đơn vị nhà thuốc độc lập trong hệ thống multi-tenant |
| **Base Unit** | Đơn vị tính cơ sở nhỏ nhất (Viên/Gói) — đơn vị lưu tồn kho |
| **Exponential Backoff** | Chiến lược thử lại với khoảng thời gian tăng dần khi gặp lỗi mạng |

---

*Tài liệu được soạn thảo bởi **Senior Business Analysis Agent** — Nhóm G3 — Dự án PharmaFlow ISP392/IS2005 — FA26*

*Mọi thay đổi Business Rule phải được phê duyệt bởi ít nhất 2 thành viên nhóm và cập nhật đồng bộ vào Use Case Specification tương ứng (`ISP392-IS2005-G3-REQ-UCS-v1.0`).*
