# ĐẶC TẢ LUỒNG MÀN HÌNH (SCREEN FLOW SPECIFICATION)
## DỰ ÁN: PHARMAFLOW — HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (A SMART INVENTORY & SALES MANAGEMENT SYSTEM FOR PRIVATE PHARMACIES)

---

| **MÃ TÀI LIỆU** | **ISP392-IS2005-G3-REQ-SF-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 — Dự án Phát triển Hệ thống Thông tin (Information Systems Project) |
| **LỚP / HỌC KỲ** | IS2005 — Học kỳ Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 29/09/2026 |
| **PHIÊN BẢN (VERSION)** | 1.0 |
| **TỆP DRAW.IO GỐC** | [PharmaFlow_ScreenFlow.drawio](file:///e:/FA26_ISP392_IS2005_G3/02_Requirement/PharmaFlow_ScreenFlow.drawio) |
| **TÀI LIỆU THAM CHIẾU** | `ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`<br/>`PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx`<br/>`5.Business Rules _6.References & Regulatory Compliance (1).docx` |
| **VAI TRÒ SOẠN THẢO** | Chuyên gia Phân tích Thiết kế Giao diện & Luồng Màn hình (UI/UX & BA Specialist) |

---

### BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi |
| :---: | :---: | :--- | :--- |
| **v1.0** | 29/09/2026 | Senior UI/UX & BA Specialist (G3) | Khởi tạo tài liệu Đặc tả Screen Flow hoàn chỉnh; Tổng hợp 5 tác nhân (3 Human + 2 System); Thiết kế 5 trang diagram chuẩn Draw.io trong tệp `PharmaFlow_ScreenFlow.drawio`; Ánh xạ 100% 30 Business Rules (BR01–BR30) và 32 Use Cases (UC01–UC32). |

---

## PHẦN I: TỔNG HỢP VÀ PHÂN LOẠI TÁC NHÂN (ACTORS SYNTHESIS)

Căn cứ trên các tài liệu nghiệp vụ, hệ thống **PharmaFlow** được cấu trúc xung quanh **03 nhóm Tác nhân Con người (Human Actors)** và **04 Tác nhân Hệ thống bên ngoài (External System Actors)**:

```mermaid
graph TD
    subgraph HumanActors["TÁC NHÂN CON NGƯỜI (HUMAN ACTORS)"]
        Customer["👤 KHÁCH HÀNG (CUSTOMER)<br/>• Tra cứu thuốc, giỏ hàng, đặt hàng<br/>• Cam kết bảo vệ dữ liệu y tế (NĐ 13)<br/>• Sổ theo dõi bệnh mãn tính & Điểm"]
        Staff["👨‍⚕️ NHÂN VIÊN BÁN HÀNG (STAFF)<br/>• Mở/chốt ca thu ngân (BR27)<br/>• POS bán lẻ, quét mã, chuyển đơn vị (BR23)<br/>• Nhập đơn Rx (BR13, BR24), In lô/HSD (BR15)<br/>• Bị khóa: Giá vốn, Doanh thu tổng, Sửa giá"]
        Admin["👨‍💼 CHỦ NHÀ THUỐC / ADMIN / DƯỢC SĨ<br/>• Quản trị tenant MST (BR01), Phân quyền RBAC<br/>• Quản lý danh mục Rx/OTC (BR07), Nhập kho (BR10)<br/>• Phê duyệt PO (BR19), Override DDI (BR28)<br/>• Báo cáo COGS FEFO (BR21), Dự báo AI, Cổng DAV"]
    end

    subgraph ExternalSystems["HỆ THỐNG NGOÀI (EXTERNAL SYSTEMS)"]
        DAV["🏛️ CỔNG DƯỢC QUỐC GIA (DAV API)<br/>• Đồng bộ hóa đơn & phiếu nhập trong 24h (BR29)"]
        Gemini["🤖 GOOGLE GEMINI AI API<br/>• Dự báo nhu cầu bán hàng (Dữ liệu ẩn danh BR22)<br/>• Kiểm tra tương tác thuốc (DDI Alert)"]
        AuthGate["🔐 FIREBASE AUTH / NOTIFICATION<br/>• Xác thực Bcrypt, OAuth, OTP, SendGrid PO"]
        BankQR["💳 HỆ THỐNG THANH TOÁN / VIETQR<br/>• Thanh toán quét mã QR động, POS ngân hàng"]
    end

    Customer -->|Duyệt web / Đặt hàng| WebPortal["Cổng Khách hàng (Web Portal)"]
    Staff -->|Thao tác quầy| POSTerminal["Quầy Bán lẻ POS Quẹt Mã"]
    Admin -->|Điều hành & Quản trị| AdminConsole["Bảng Quản trị & Kho Admin"]
    
    POSTerminal -.->|Phân tích DDI| Gemini
    AdminConsole -.->|Dự báo nhu cầu| Gemini
    POSTerminal -.->|Đồng bộ bán hàng| DAV
    AdminConsole -.->|Đồng bộ nhập kho| DAV
    POSTerminal -.->|Thanh toán QR| BankQR
    AdminConsole -.->|Gửi PO PDF| AuthGate
```

---

## PHẦN II: DANH MỤC MÀN HÌNH & HỘP THOẠI HỆ THỐNG (SCREEN INVENTORY)

Toàn bộ hệ thống giao diện được chuẩn hóa với các tiền tố định danh:
- `SCR_`: Màn hình giao diện chính (Page / View)
- `MODAL_`: Hộp thoại nổi chặn thao tác (Modal / Popup Dialog)
- `DRAWER_`: Ngăn kéo trượt bên hông (Side Drawer)
- `DEC_`: Điểm rẽ nhánh điều kiện nghiệp vụ (Business Rule Gateway)

### 1. Phân hệ Chung & Xác thực (Public & Auth Layer)
| Mã Màn hình | Tên Giao diện | Loại | Vai trò truy cập | Business Rules |
| :--- | :--- | :---: | :---: | :---: |
| `SCR_PUB_LANDING` | Trang chủ giới thiệu giải pháp PharmaFlow | Screen | Công khai / Khách | BR01, BR03 |
| `SCR_ADM_REGISTER` | Đăng ký cơ sở Nhà thuốc mới & Tạo Admin | Screen | Chủ nhà thuốc | BR01 (MST duy nhất), BR02 |
| `SCR_AUTH_LOGIN` | Màn hình Đăng nhập tập trung (Email / OAuth) | Screen | Tất cả người dùng | BR02 (Bcrypt), BR06 |
| `MODAL_AUTH_LOCKOUT` | Thông báo Tạm khóa tài khoản 15 phút | Modal | Hệ thống tự động | BR06 (5 lần sai liên tiếp) |
| `MODAL_FIRST_PWD` | Bắt buộc Đổi mật khẩu lần đầu đăng nhập | Modal | Nhân viên mới (Staff) | BR04 (must_change=true), BR02 |
| `MODAL_AUTO_LOCK` | Màn hình Khóa do không hoạt động (30 phút) | Modal | Hệ thống tự động | BR05 (Auto-lock 30 mins) |
| `DEC_ROLE_DISPATCH` | Bộ điều hướng phân quyền theo vai trò RBAC | Gateway | Hệ thống tự động | BR03 (RBAC 3 vai trò) |

### 2. Phân hệ Khách hàng (Customer Web Portal)
| Mã Màn hình | Tên Giao diện | Loại | Use Case | Business Rules |
| :--- | :--- | :---: | :---: | :---: |
| `SCR_CUST_HOME` | Trang chủ Mua sắm Trực tuyến | Screen | UC01, UC03 | BR03, BR07 |
| `SCR_CUST_CATALOG` | Danh mục Thuốc & Tra cứu theo bệnh lý | Screen | UC03 | BR07 (Bắt buộc Rx/OTC) |
| `MODAL_CATALOG_FILTER` | Bộ lọc Nâng cao (Dạng bào chế, Giá, Hãng) | Modal | UC03 | — |
| `SCR_CUST_PROD_DETAIL` | Chi tiết Sản phẩm, Cảnh báo Rx & Quy cách | Screen | UC03, UC04 | BR07, BR23 (Quy đổi đơn vị) |
| `DEC_IS_RX_ONLINE` | Kiểm tra Thuốc có thuộc danh mục Kê đơn (Rx) | Gateway | UC04 | BR07, BR13 |
| `MODAL_RX_WARNING` | Cảnh báo Thuốc Rx cần có đơn thuốc bác sĩ | Modal | UC04, UC05 | BR13, Luật Dược 105 |
| `DRAWER_CUST_CART` | Ngăn kéo Giỏ hàng & Rà soát Đơn mua | Drawer | UC04 | BR30 (Cấm giảm giá Rx) |
| `SCR_CUST_CHECKOUT` | Xác nhận Đặt hàng & Địa chỉ Nhận hàng | Screen | UC05 | Nghị định 13/2023, BR14 |
| `MODAL_HEALTH_CONSENT` | Đồng ý Xử lý Dữ liệu Sức khỏe (Nghị định 13) | Modal | UC02, UC18 | Nghị định 13/2023, BR25 |
| `DEC_PAYMENT_SELECT` | Chọn Phương thức Thanh toán Trực tuyến | Gateway | UC05 | BR14 (Bắt buộc PTTT) |
| `MODAL_PAY_VIETQR` | Quét mã Chuyển khoản nhanh VietQR tự động | Modal | UC05 | BR14 |
| `MODAL_PAY_EWALLET` | Cổng Thanh toán Ví điện tử MoMo / ZaloPay | Modal | UC05 | BR14 |
| `MODAL_PAY_COD` | Xác nhận Thanh toán khi nhận hàng (COD) | Modal | UC05 | BR14 |
| `SCR_CUST_ORDER_CONFIRM`| Màn hình Đặt hàng Thành công & Mã vận đơn | Screen | UC05 | — |
| `SCR_CUST_ORDER_TRACK` | Theo dõi Lộ trình Đơn hàng Thời gian thực | Screen | UC07 | — |
| `SCR_CUST_HISTORY` | Lịch sử Đơn hàng & Nút Mua lại nhanh | Screen | UC06 | — |
| `SCR_CUST_PROFILE` | Hồ sơ Cá nhân & Sổ theo dõi Bệnh mãn tính | Screen | UC02, UC18 | BR25 (Bảo vệ dữ liệu y tế) |
| `MODAL_REMINDER_SETUP` | Cài đặt Lịch nhắc nhở uống/mua thuốc định kỳ | Modal | UC18 | — |

### 3. Phân hệ Nhân viên Quầy POS (Staff POS Terminal)
| Mã Màn hình | Tên Giao diện | Loại | Use Case | Business Rules |
| :--- | :--- | :---: | :---: | :---: |
| `DEC_CHECK_SHIFT` | Kiểm tra Ca làm việc hiện tại có mở không | Gateway | UC30 | BR27 (Bắt buộc mở ca) |
| `MODAL_SHIFT_OPEN` | Khai báo Số tiền mặt đầu ca & Mở ca làm việc | Modal | UC30 | BR27 |
| `SCR_POS_MAIN` | Giao diện Bán hàng POS Quầy Thuốc cảm ứng | Screen | UC21, UC22 | BR11 (FEFO), BR12 (Khóa giá), BR16, BR18 |
| `DRAWER_POS_SCANNER` | Quét Barcode qua Camera / Máy quét laser | Drawer | UC21 | BR11 |
| `POPOVER_UNIT_SELECT` | Chọn Đơn vị Quy đổi Bán (Hộp / Vỉ / Viên) | Popover | UC27 | BR23 (Tồn kho Base Unit) |
| `DEC_CART_RX` | Kiểm tra Giỏ hàng có thuốc kê đơn Rx? | Gateway | UC28 | BR07, BR13, BR24 |
| `MODAL_RX_INFO` | Ghi nhận Bác sĩ, Cơ sở y tế & Chụp ảnh đơn | Modal | UC28 | BR13, BR24 (Bắt buộc đính kèm) |
| `DEC_DDI_CHECK` | AI Gemini phát hiện tương tác thuốc nguy hiểm?| Gateway | UC31 | BR28 (DDI Alert) |
| `MODAL_DDI_ALERT` | Cảnh báo Tương tác Chống chỉ định (Contraindicated)| Modal | UC31 | BR28 (Staff bị khóa override) |
| `MODAL_DDI_OVERRIDE` | Dược sĩ Chuyên môn Xác thực Override DDI | Modal | UC31 | BR28 (Cần lý do >=10 ký tự) |
| `MODAL_POS_DISCOUNT` | Áp dụng Mã giảm giá & Điểm thành viên | Modal | UC20 | BR30 (Cấm giảm giá thuốc Rx) |
| `MODAL_POS_PAYMENT` | Thanh toán Đa kênh (Tiền mặt, VietQR, Thẻ) | Modal | UC22 | BR14 (Bắt buộc chọn PTTT) |
| `SYSTEM_FEFO_ENGINE` | Máy tính Trừ kho Tự động theo Lô FEFO | System | UC24 | BR11 (FEFO), BR16 (Cấm tồn âm) |
| `MODAL_POS_RECEIPT` | Xem trước & In Biên lai Bán lẻ có Số lô, HSD | Modal | UC23 | BR15 (Số lô/HSD), BR29 (DAV) |
| `SCR_POS_RETURN` | Tiếp nhận Đổi trả Thuốc từ Khách hàng | Screen | UC29 | BR26 (Đổi trả thuốc) |
| `DEC_COLD_CHAIN` | Kiểm tra Thuốc có thuộc Chuỗi Lạnh không? | Gateway | UC29 | BR26 (Cấm đổi trả thuốc lạnh) |
| `MODAL_REJECT_RETURN` | Từ chối Đổi trả Thuốc Chuỗi Lạnh (Cảnh báo đỏ) | Modal | UC29 | BR26 |
| `MODAL_RETURN_QC` | Dược sĩ Chuyên môn Kiểm định Cảm quan | Modal | UC29 | BR26 (Dược sĩ kiểm định) |
| `MODAL_RESTOCK_BATCH` | Xác nhận Nhập lại đúng Số Lô ban đầu | Modal | UC29 | BR10, BR26 (Đúng lô gốc) |
| `MODAL_REFUND_PAYOUT` | Hoàn tiền cho Khách & In Biên nhận Thu hồi | Modal | UC29 | BR14, BR20 |
| `MODAL_SHIFT_CLOSE` | Bàn giao, Đối soát Tiền két & In Báo cáo Ca | Modal | UC30 | BR20 (Không thấy DT tổng), BR27 |

### 4. Phân hệ Chủ Nhà thuốc / Admin (Management Console)
| Mã Màn hình | Tên Giao diện | Loại | Use Case | Business Rules |
| :--- | :--- | :---: | :---: | :---: |
| `SCR_ADM_DASHBOARD` | Bảng Điều hành Chỉ huy Doanh nghiệp | Screen | UC15 | BR17 (Tồn thấp), BR20, BR29 |
| `SCR_ADM_USERS` | Quản lý Danh sách Người dùng & Trạng thái | Screen | UC09 | BR03 (RBAC), BR04, BR06 |
| `MODAL_USER_CREATE` | Thêm Nhân viên Mới & Sinh Mật khẩu tạm | Modal | UC09 | BR02, BR03, BR04 (must_change) |
| `SCR_ADM_SETTINGS` | Cấu hình Ngưỡng Tồn, Cận hạn & 4 Giấy phép GPP| Screen | UC08, UC33 | BR17, Thông tư 02/2018 GPP |
| `SCR_ADM_CATALOG` | Quản lý Danh mục Thuốc & Bảng Quy đổi | Screen | UC10 | BR07 (Rx/OTC), BR08, BR23 |
| `MODAL_MED_CREATE_EDIT`| Thêm / Sửa Thuốc & Thiết lập Đơn vị cơ sở | Modal | UC10 | BR07, BR17, BR23 |
| `SCR_ADM_SUPPLIERS` | Danh bạ Nhà cung cấp Dược phẩm | Screen | UC11 | BR09 (Email NCC bắt buộc) |
| `SCR_ADM_PO_MANAGE` | Quản lý Danh sách Đơn Đặt Hàng PO | Screen | UC13, UC14 | UC13, UC14 |
| `SCR_ADM_PO_CREATE` | Lập PO Mới (Gợi ý Tồn thấp & AI Gemini) | Screen | UC13 | BR17 (Tồn thấp), Gemini AI |
| `MODAL_PO_APPROVE` | Admin Phê duyệt & Tự động Gửi SendGrid PDF | Modal | UC13 | BR09, BR19 (Admin duyệt PO) |
| `SCR_ADM_INBOUND` | Nhập kho Thực tế theo Số Lô & Hạn Dùng | Screen | UC12 | BR10 (Lô & HSD >= 180d), BR23 |
| `MODAL_INBOUND_APPROVE`| Xác nhận Phiếu Nhập & Đẩy vào Hàng đợi DAV | Modal | UC12, UC32 | BR21 (COGS FEFO), BR29 |
| `SCR_ADM_INVENTORY` | Giám sát Tồn kho theo Lô & Cảnh báo Hạn dùng | Screen | UC24, UC25, UC26 | BR11 (FEFO), BR16, BR18 |
| `SCR_ADM_STOCKTAKE` | Phiếu Kiểm kê Kho Định kỳ theo Kệ / Nhóm | Screen | UC12, UC19 | BR16, BR18, GPP 02/2018 |
| `MODAL_ADJUST_STOCK` | Điều chỉnh Chênh lệch Kho & Ghi Lý do Chuẩn | Modal | UC12 | BR16, BR18, Immutable Audit Log |
| `SCR_ADM_PATIENTS` | Danh bạ Bệnh nhân Mãn tính & Quyền riêng tư | Screen | UC18 | BR25 (Staff bị ẩn thông tin y tế) |
| `MODAL_PATIENT_DETAIL` | Chi tiết Tiền sử Bệnh án, Dị ứng & Nhắc thuốc | Modal | UC18 | BR25, Nghị định 13/2023 |
| `SCR_ADM_REPORTS` | Trung tâm Báo cáo Doanh thu, Lợi nhuận & COGS | Screen | UC16 | BR20 (Staff bị cấm), BR21 (COGS FEFO) |
| `SCR_ADM_AI_FORECAST` | Dự báo Nhu cầu Thuốc AI Gemini (Dữ liệu ẩn danh)| Screen | UC17 | BR22 (Cấm gửi PII lên AI) |
| `SCR_ADM_DAV_SYNC` | Giám sát Đồng bộ Cổng Dược Quốc Gia 24 Giờ | Screen | UC32 | BR29 (Đồng bộ DAV trong 24h) |
| `MODAL_DAV_RESOLVE` | Chi tiết Lỗi Phản hồi DAV & Nút Gửi lại | Modal | UC32 | BR29 (DAV API Retry) |

---

## PHẦN III: CẤU TRÚC TỆP DRAW.IO `PharmaFlow_ScreenFlow.drawio`

Tệp mô hình đồ họa hoàn chỉnh được lưu tại đường dẫn:
👉 **`E:\FA26_ISP392_IS2005_G3\02_Requirement\PharmaFlow_ScreenFlow.drawio`**

Tệp được thiết kế dạng **Multi-Tab / Multi-Page** bao gồm **05 trang bản vẽ** chuyên biệt:

```
PharmaFlow_ScreenFlow.drawio
├── Tab 1: [page-1-nav-sitemap] 1. Tổng quan & Kiến trúc Điều hướng (Sitemap)
├── Tab 2: [page-2-cust-flow]   2. Screen Flow - Khách hàng (Customer)
├── Tab 3: [page-3-staff-pos]   3. Screen Flow - Nhân viên POS (Staff)
├── Tab 4: [page-4-admin-mgmt]  4. Screen Flow - Quản trị & Kho (Admin)
└── Tab 5: [page-5-e2e-flows]   5. Luồng Màn hình Liên thông Cốt lõi (E2E Paths)
```

### Chi tiết Thống kê Kỹ thuật của Tệp Draw.io:
- **Tổng số phần tử đồ họa (Cells):** `293 mxCell`
- **Số lượng nút giao diện (Vertices):** `153 vertices`
- **Số lượng đường liên kết điều hướng (Edges):** `130 edges`
- **Tỷ lệ kiểm định tính đúng đắn (Validation Rate):** `100% Valid` — Zero Broken Edges, Zero Missing Target/Source IDs.

---

## PHẦN IV: CHI TIẾT 05 TRANG SƠ ĐỒ ĐIỀU HƯỚNG MÀN HÌNH

### 1. Trang 1: Tổng quan & Kiến trúc Điều hướng (Navigation Sitemap)
- **Mục tiêu:** Cung cấp bức tranh toàn cảnh về cách thức người dùng truy cập hệ thống từ Cổng công khai, qua Cổng xác thực bảo mật tập trung (Authentication Gate) đến 03 không gian làm việc chuyên biệt theo vai trò RBAC (Customer vs Staff vs Admin).
- **Điểm nổi bật:**
  - Thực thi BR01: Chặn đăng ký trùng Mã số thuế cơ sở.
  - Thực thi BR02 & BR06: Mã hóa Bcrypt và khóa tài khoản 15 phút sau 5 lần đăng nhập thất bại.
  - Thực thi BR04: Chuyển hướng bắt buộc đổi mật khẩu ở lần đăng nhập đầu tiên với nhân viên mới (`must_change_password=true`).
  - Thực thi BR05: Tự động khóa màn hình bảo mật sau 30 phút không hoạt động để bảo vệ quầy thu ngân.
  - Phân luồng điều hướng RBAC (BR03) đưa từng nhóm người dùng về đúng khu vực chức năng được phân quyền.

### 2. Trang 2: Screen Flow Khách hàng (Customer Commerce Flow)
- **Mục tiêu:** Đặc tả toàn bộ hành trình trải nghiệm của bệnh nhân / khách hàng từ lúc tìm kiếm thuốc, thẩm tra quy định kê đơn trực tuyến, tiến hành đặt hàng, cam kết bảo vệ dữ liệu y tế đến theo dõi vận đơn và chăm sóc sau bán hàng.
- **Hành trình 4 giai đoạn:**
  - *Giai đoạn 1 (Discovery):* `SCR_CUST_HOME` ➔ `SCR_CUST_CATALOG` ➔ `MODAL_CATALOG_FILTER` ➔ `SCR_CUST_PROD_DETAIL`.
  - *Giai đoạn 2 (Cart & Rx Policy):* Rẽ nhánh `DEC_IS_RX_ONLINE`: Nếu là thuốc kê đơn (Rx) ➔ Hiển thị `MODAL_RX_WARNING` yêu cầu xuất trình đơn thuốc hợp lệ ➔ `DRAWER_CUST_CART`.
  - *Giai đoạn 3 (Checkout & Payment):* `SCR_CUST_CHECKOUT` ➔ `MODAL_HEALTH_CONSENT` (Cam kết Nghị định 13/2023/NĐ-CP) ➔ Rẽ nhánh `DEC_PAYMENT_SELECT`: VietQR động, Ví MoMo/ZaloPay, hoặc COD.
  - *Giai đoạn 4 (CRM & Chronic Care):* `SCR_CUST_ORDER_CONFIRM` ➔ `SCR_CUST_ORDER_TRACK` ➔ `SCR_CUST_HISTORY` (Nút mua lại đơn cũ) ➔ `SCR_CUST_PROFILE` ➔ `MODAL_REMINDER_SETUP` (Nhắc nhở uống thuốc định kỳ).

### 3. Trang 3: Screen Flow Nhân viên Bán hàng Quầy POS (Staff Operations)
- **Mục tiêu:** Mô hình hóa giao diện quầy thuốc chuyên nghiệp với các chốt chặn nghiệp vụ nghiêm ngặt về an toàn dược học và kiểm soát dòng tiền ca trực.
- **Hành trình 5 giai đoạn nghiệp vụ:**
  - *Giai đoạn 1 (Quản lý Ca - BR27):* Rẽ nhánh `DEC_CHECK_SHIFT`: Nếu chưa có ca mở ➔ Khóa màn hình POS, buộc mở `MODAL_SHIFT_OPEN` để nhập tiền đầu ca (Opening Float).
  - *Giai đoạn 2 (Thao tác Quầy - BR11, BR12, BR23):* `SCR_POS_MAIN` (Khóa giá niêm yết với Staff) ➔ `DRAWER_POS_SCANNER` (Quét mã vạch) ➔ `POPOVER_UNIT_SELECT` (Chọn Hộp/Vỉ/Viên cơ sở).
  - *Giai đoạn 3 (An toàn Dược - BR13, BR24, BR28):* 
    * Kiểm tra Rx: Nếu có thuốc kê đơn ➔ Bắt buộc mở `MODAL_RX_INFO` nhập Bác sĩ, Cơ sở khám và Tải ảnh đơn thuốc.
    * Kiểm tra DDI: Google Gemini phân tích giỏ hàng ➔ Nếu phát hiện tương tác Chống chỉ định ➔ Bật `MODAL_DDI_ALERT` (Cảnh báo đỏ). Staff bị chặn override; Dược sĩ chuyên môn phải xác thực `MODAL_DDI_OVERRIDE` kèm lý do chuyên môn (>=10 ký tự) mới cho phép tiếp tục.
  - *Giai đoạn 4 (Thanh toán & In biên lai - BR14, BR15, BR30):* `MODAL_POS_DISCOUNT` (Tự động khóa không giảm giá thuốc Rx theo BR30) ➔ `MODAL_POS_PAYMENT` (Tiền mặt, VietQR, Thẻ) ➔ Tự động trừ kho theo FEFO (BR11, BR16) ➔ `MODAL_POS_RECEIPT` (Bắt buộc in Số lô & HSD).
  - *Giai đoạn 5 (Đổi trả & Chốt ca - BR26, BR27):*
    * `SCR_POS_RETURN`: Quét hóa đơn cũ ➔ Kiểm tra chuỗi lạnh (`DEC_COLD_CHAIN`): Nếu là Insulin, Vắc-xin ➔ Mở `MODAL_REJECT_RETURN` (Từ chối tuyệt đối) ➔ Nếu thuốc thường: Dược sĩ kiểm định (`MODAL_RETURN_QC`) ➔ Nhập lại đúng Số lô gốc (`MODAL_RESTOCK_BATCH`) ➔ Hoàn tiền (`MODAL_REFUND_PAYOUT`).
    * `MODAL_SHIFT_CLOSE`: Đối soát tiền két, nhập giải trình chênh lệch, in biên bản bàn giao ca và đăng xuất.

### 4. Trang 4: Screen Flow Chủ Nhà thuốc / Admin (Management & Governance)
- **Mục tiêu:** Cung cấp luồng màn hình quản trị toàn diện dành cho Chủ cơ sở và Dược sĩ phụ trách chuyên môn, từ quản lý danh mục, mua hàng, kho FEFO, đến báo cáo tài chính và giám sát tuân thủ GPP.
- **5 Phân hệ Vận hành:**
  - *Bảng chỉ huy & RBAC:* `SCR_ADM_DASHBOARD` (KPIs, Cảnh báo tồn thấp, Hạn dùng) ➔ `SCR_ADM_USERS` (Tạo tài khoản, gán RBAC BR03, mật khẩu tạm BR04) ➔ `SCR_ADM_SETTINGS` (Cấu hình ngưỡng tồn an toàn, Quản lý 4 giấy phép GPP).
  - *Danh mục & Thu mua:* `SCR_ADM_CATALOG` (Phân loại Rx/OTC BR07, Soft-delete BR08, Đơn vị quy đổi BR23) ➔ `SCR_ADM_SUPPLIERS` (Email bắt buộc BR09) ➔ `SCR_ADM_PO_MANAGE` ➔ `SCR_ADM_PO_CREATE` (Gợi ý tồn thấp BR17 & AI) ➔ `MODAL_PO_APPROVE` (Admin duyệt BR19 & Tự động gửi SendGrid).
  - *Nhập kho & Kiểm soát FEFO:* `SCR_ADM_INBOUND` (Bắt buộc Số lô, HSD >= 180 ngày BR10, Giá vốn thực tế) ➔ `MODAL_INBOUND_APPROVE` ➔ `SCR_ADM_INVENTORY` (FEFO BR11, Cấm tồn âm BR16, Highlight màu sắc 30-90-180 ngày) ➔ `SCR_ADM_STOCKTAKE` (Kiểm kê, Điều chỉnh chênh lệch, Immutable Audit Log).
  - *Quản lý Bệnh nhân Mãn tính:* `SCR_ADM_PATIENTS` (Staff bị ẩn thông tin y tế theo BR25) ➔ `MODAL_PATIENT_DETAIL` (Dị ứng, Đơn thuốc tái khám, Nhắc lịch dùng thuốc).
  - *Báo cáo & AI & Đồng bộ DAV:* `SCR_ADM_REPORTS` (Staff bị cấm truy cập BR20; Báo cáo Doanh thu, Lợi nhuận, COGS thực tế FEFO BR21) ➔ `SCR_ADM_AI_FORECAST` (Gemini AI dự báo nhu cầu; Dữ liệu ẩn danh tuyệt đối BR22) ➔ `SCR_ADM_DAV_SYNC` (Giám sát đồng bộ 24 giờ BR29) ➔ `MODAL_DAV_RESOLVE` (Xử lý lỗi phản hồi & Gửi lại).

### 5. Trang 5: Các Luồng Màn hình Liên thông Cốt lõi (E2E Critical Paths)
Trực quan hóa chi tiết từng bước chuyển dịch trạng thái màn hình (Step-by-step Screen Transitions) cho 03 tình huống vận hành trọng yếu:
1. **Luồng A — Bán lẻ Thuốc Kê đơn (Rx), Kiểm tra Tương tác AI & Xuất kho FEFO:**
   `MODAL_SHIFT_OPEN` ➔ `SCR_POS_MAIN` ➔ `POPOVER_UNIT_SELECT` ➔ `MODAL_RX_INFO` (BR13, BR24) ➔ `MODAL_DDI_ALERT` (Gemini DDI) ➔ `MODAL_DDI_OVERRIDE` (Dược sĩ BR28) ➔ `MODAL_POS_DISCOUNT` (BR30) ➔ `MODAL_POS_PAYMENT` (BR14) ➔ `SYSTEM_FEFO_ENGINE` (BR11, BR16) ➔ `MODAL_POS_RECEIPT` (BR15) ➔ `SCR_ADM_DAV_SYNC` (BR29).
2. **Luồng B — Cảnh báo Tồn thấp ➔ Dự báo AI ➔ Lập & Duyệt PO ➔ Nhập kho FEFO ➔ Đồng bộ DAV:**
   `SCR_ADM_DASHBOARD` (BR17) ➔ `SCR_ADM_AI_FORECAST` (BR22) ➔ `SCR_ADM_PO_CREATE` (BR09) ➔ `MODAL_PO_APPROVE` (BR19 Admin duyệt) ➔ `SENDGRID_EMAIL_SERVICE` (Tự động gửi PDF) ➔ `SCR_ADM_PO_TRACK` ➔ `SCR_ADM_INBOUND` (BR10 HSD >= 180d) ➔ `MODAL_INBOUND_APPROVE` (BR21 COGS) ➔ `SYSTEM_INVENTORY_CORE` (BR23 Base Unit) ➔ `SCR_ADM_DAV_SYNC` (BR29).
3. **Luồng C — Tiếp nhận Đổi trả Thuốc, Kiểm soát Chuỗi Lạnh & Hoàn tiền Khách hàng:**
   `FRONT_DESK_RECEPTION` ➔ `SCR_POS_RETURN` (Quét HĐ cũ) ➔ `SYSTEM_COLD_CHAIN_CHECK` ➔ Nếu thuốc lạnh: `MODAL_REJECT_RETURN` (Từ chối BR26) ➔ Nếu thuốc thường: `MODAL_RETURN_QC` (Dược sĩ thẩm định bao bì) ➔ `MODAL_RESTOCK_BATCH` (Khớp đúng lô gốc) ➔ `SYSTEM_INVENTORY_UPDATE` (Cộng tồn Base Unit) ➔ `MODAL_REFUND_PAYOUT` (Hoàn tiền) ➔ `RECEIPT_RETURN_PRINT` (In biên nhận thu hồi).

---

## PHẦN V: MA TRẬN ÁNH XẠ 30 BUSINESS RULES LÊN SCREEN FLOW

| Mã BR | Tên Quy tắc Nghiệp vụ | Màn hình / Modal Thực thi | Cơ chế Kiểm soát Giao diện (UI Enforcement) |
| :---: | :--- | :--- | :--- |
| **BR01** | Unique Tenant per Tax Code | `SCR_ADM_REGISTER` | Validation trực tiếp: Chặn submit form nếu Mã số thuế đã tồn tại trên cơ sở dữ liệu. |
| **BR02** | Password Strength & Bcrypt | `SCR_AUTH_LOGIN`, `MODAL_FIRST_PWD` | Regex kiểm tra mật khẩu >= 8 ký tự, 1 hoa, 1 số, 1 ký tự đặc biệt. Hiển thị thanh đo độ mạnh (Password Strength Meter). |
| **BR03** | RBAC Strict Enforcement | `DEC_ROLE_DISPATCH`, Toàn hệ thống | Điều hướng người dùng về đúng phân hệ theo vai trò JWT; Ẩn menu và chặn route trái thẩm quyền. |
| **BR04** | First-Login Password Change | `MODAL_FIRST_PWD` | Chặn toàn bộ tương tác giao diện khi `must_change_password=true`, buộc đổi mật khẩu mới. |
| **BR05** | Auto-Lock 30 Minutes | `MODAL_AUTO_LOCK` | Đồng hồ đếm ngược phía client; Tự động bật modal khóa và xóa JWT token sau 30 phút idle. |
| **BR06** | Account Lockout Policy | `MODAL_AUTH_LOCKOUT` | Hiển thị thông báo đỏ và bộ đếm ngược 15 phút sau 5 lần nhập sai mật khẩu liên tiếp. |
| **BR07** | Mandatory Rx/OTC Classification| `SCR_ADM_CATALOG`, `MODAL_MED_CREATE_EDIT` | Dropdown phân loại thuốc `NOT NULL`, không có giá trị mặc định, buộc người dùng phải chọn Rx hoặc OTC. |
| **BR08** | Soft Delete Only | `SCR_ADM_CATALOG` | Ẩn nút "Xóa vĩnh viễn" nếu thuốc đã có lịch sử giao dịch; Chỉ hiển thị nút "Vô hiệu hóa" (`is_active=false`). |
| **BR09** | Supplier Email Mandatory | `SCR_ADM_SUPPLIERS`, `MODAL_PO_APPROVE` | Validate trường Email NCC hợp lệ; Là điều kiện kích hoạt SendGrid API tự động gửi PO. |
| **BR10** | Batch & Expiry Date Mandatory | `SCR_ADM_INBOUND`, `MODAL_INBOUND_APPROVE` | Bắt buộc nhập Số lô & HSD; Datepicker chặn chọn ngày hết hạn nhỏ hơn 180 ngày so với ngày nhập kho. |
| **BR11** | FEFO Mandatory Execution | `SCR_POS_MAIN`, `SYSTEM_FEFO_ENGINE` | Bảng giỏ hàng tự động hiển thị và phân bổ Số lô có HSD gần nhất còn tồn; Không cho phép nhân viên tự chọn lô quá hạn. |
| **BR12** | Staff Cannot Modify Unit Price | `SCR_POS_MAIN` | Khóa trường giá bán (Readonly) đối với vai trò Staff; Chỉ hiển thị tổng tiền tự động tính. |
| **BR13** | Mandatory Rx Check at POS | `SCR_POS_MAIN`, `MODAL_RX_INFO` | Bật cờ cảnh báo đỏ khi giỏ hàng có thuốc Rx; Khóa nút "Thanh toán" cho đến khi hoàn tất Modal Rx. |
| **BR14** | Payment Method Mandatory | `MODAL_POS_PAYMENT`, `MODAL_CUST_PAYMENT` | Yêu cầu chọn ít nhất 1 phương thức (Tiền mặt, VietQR, Thẻ, Ví); Tự động tính tiền thối khi nhận tiền mặt. |
| **BR15** | Batch & Expiry on Receipt | `MODAL_POS_RECEIPT` | Layout biên lai in bắt buộc có cột Số lô (Batch No) và HSD của từng dòng thuốc; Kèm mã QR tra cứu điện tử. |
| **BR16** | No Negative Inventory | `SCR_POS_MAIN`, `SYSTEM_FEFO_ENGINE` | Chặn giao dịch và hiển thị Toast thông báo lỗi nếu số lượng bán vượt tồn kho khả dụng của các lô còn hạn. |
| **BR17** | Low Stock Alert | `SCR_ADM_DASHBOARD`, `SCR_ADM_PO_CREATE` | Badge đỏ trên header và thẻ cảnh báo khi tồn <= ngưỡng an toàn; Nút "Thêm nhanh vào PO". |
| **BR18** | No Expired Drug Sales | `SCR_POS_MAIN`, `SCR_ADM_INVENTORY` | Ẩn hoàn toàn các lô có `expiry_date <= CURRENT_DATE` khỏi ô tìm kiếm POS; Đánh dấu trạng thái `EXPIRED`. |
| **BR19** | Admin-Only PO Approval | `SCR_ADM_PO_MANAGE`, `MODAL_PO_APPROVE` | Nút "Phê duyệt & Gửi PO" CHỈ hiển thị với vai trò Admin; Dược sĩ chỉ có nút "Lưu bản nháp". |
| **BR20** | Staff Cannot View Revenue | `SCR_ADM_REPORTS`, `MODAL_SHIFT_CLOSE` | Ẩn toàn bộ menu Báo cáo doanh thu, COGS, Lợi nhuận với Staff; Modal giao ca chỉ hiển thị số liệu ca trực của chính họ. |
| **BR21** | FEFO-Based Actual COGS | `SCR_ADM_REPORTS` | Hệ thống báo cáo tài chính tính giá vốn theo giá mua thực tế của các lô xuất kho theo FEFO. |
| **BR22** | No PII to AI Service | `SCR_ADM_AI_FORECAST` | Thuật toán tổng hợp dữ liệu chuỗi thời gian bán hàng ẩn danh hoàn toàn trước khi gọi Gemini API. |
| **BR23** | Base Unit Storage | `POPOVER_UNIT_SELECT`, `SCR_ADM_CATALOG` | Giao diện cho phép chọn Hộp/Vỉ/Viên nhưng hệ thống luôn quy đổi và trừ tồn kho ở đơn vị cơ sở nhỏ nhất. |
| **BR24** | Prescription Attachment for Rx | `MODAL_RX_INFO` | Validate bắt buộc: Phải có ảnh chụp đơn thuốc hoặc Tên Bác sĩ + Cơ sở khám mới mở nút thanh toán. |
| **BR25** | Patient Health Data Protection | `SCR_ADM_PATIENTS`, `SCR_CUST_PROFILE` | Staff bị ẩn hồ sơ bệnh lý; Chỉ Dược sĩ/Admin mới xem được chẩn đoán và tiền sử dị ứng thuốc. |
| **BR26** | Return Policy & Cold Chain Ban| `SCR_POS_RETURN`, `MODAL_REJECT_RETURN` | Hệ thống tự kiểm tra cờ `is_cold_chain`: Nếu là Insulin/Vắc-xin ➔ Bật cảnh báo từ chối đổi trả ngay lập tức. |
| **BR27** | Open Shift Required for POS | `DEC_CHECK_SHIFT`, `MODAL_SHIFT_OPEN` | Chặn truy cập POS và tự động mở modal Mở ca nếu chưa có ca làm việc ở trạng thái `Open`. |
| **BR28** | Pharmacist Override for DDI | `MODAL_DDI_ALERT`, `MODAL_DDI_OVERRIDE`| Popup đỏ cảnh báo DDI non-dismissible với Staff; Nút Override yêu cầu mật khẩu Dược sĩ và lý do >= 10 ký tự. |
| **BR29** | 24h GPP Sync to DAV | `SCR_ADM_DAV_SYNC`, `MODAL_POS_RECEIPT` | Đẩy giao dịch vào hàng đợi đồng bộ Cổng Dược trong 24h; Hiển thị dashboard theo dõi và nút gửi lại lỗi. |
| **BR30** | No Discount on Rx Drugs | `DRAWER_CUST_CART`, `MODAL_POS_DISCOUNT`| Hệ thống tự động khóa không áp dụng % giảm giá hoặc trừ tiền cho các sản phẩm có nhãn phân loại `Rx`. |

---

## PHẦN VI: HƯỚNG DẪN MỞ & XEM TỆP DRAW.IO

1. **Xem trực tuyến bằng Web Browser:**
   - Truy cập trang web: [https://app.diagrams.net](https://app.diagrams.net)
   - Chọn menu `File` ➔ `Open From` ➔ `Device...`
   - Chọn tệp: `E:\FA26_ISP392_IS2005_G3\02_Requirement\PharmaFlow_ScreenFlow.drawio`
2. **Xem bằng phần mềm Draw.io Desktop:**
   - Mở ứng dụng Draw.io trên máy tính.
   - Chọn `Open Existing Diagram` và điều hướng tới thư mục `02_Requirement`.
3. **Thao tác chuyển đổi giữa các trang (Tabs):**
   - Ở thanh điều hướng phía dưới cùng của cửa sổ Draw.io, nhấn vào các tab tương ứng:
     * `1. Tổng quan & Kiến trúc Điều hướng (Sitemap)`
     * `2. Screen Flow - Khách hàng (Customer)`
     * `3. Screen Flow - Nhân viên POS (Staff)`
     * `4. Screen Flow - Quản trị & Kho (Admin)`
     * `5. Luồng Màn hình Liên thông Cốt lõi (E2E Paths)`

---
*Tài liệu được biên soạn và chuẩn hóa bởi Nhóm dự án ISP392 - IS2005 - Group 3.*
