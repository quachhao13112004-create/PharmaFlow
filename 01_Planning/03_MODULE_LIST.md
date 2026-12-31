# DANH SÁCH CÁC MODULE QUẢN LÝ NHÀ THUỐC PHARMAFLOW (MODULE_LIST)
### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
#### (Smart Inventory & Sales Management System for Private Pharmacies — Module Specification)

> **Mã tài liệu:** `01_Planning/MODULE_LIST.md`  
> **Dự án:** PharmaFlow (ISP392 / IS2005 — Group 3)  
> **Phạm vi tài liệu:** Liệt kê, phân loại và mô tả chi tiết toàn bộ các module chức năng quản lý nhà thuốc tư nhân trong hệ thống PharmaFlow, ánh xạ tới 33 Use Cases, 7 luồng nghiệp vụ cốt lõi (SWL 2.1 → SWL 2.7), các quy định chuẩn mực GPP (Good Pharmacy Practice) và cơ sở mã nguồn thực tế.  
> **Tài liệu tham chiếu căn cứ:**  
> - `01_Planning/01_Project_Overview.md` (Tổng quan mục tiêu & phân quyền dự án)  
> - `01_Planning/02_PROJECT_SCOPE.md` (Phạm vi chức năng In-Scope / Out-of-Scope / Partial)  
> - `02_Requirement/PharmaFlow_Complete_Guide_FINAL.md` (Hướng dẫn triển khai chi tiết & SRS UC01 → UC33)  
> - `02_Requirement/7mainflow/Description SWL 1.md` → `Description SWL 7.md` (Mô tả 7 luồng nghiệp vụ)  
> - `07_Document - References/PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx`  
> - `07_Document - References/5.Business Rules _6.References & Regulatory Compliance (1).docx`  
> - Cơ sở dữ liệu: `05_Development/Pharma_Flow-main/db_vi_full.sql` (30 bảng thực thể)  
> - Mã nguồn thực tế: `05_Development/Pharma_Flow-main/` (Java 17 / Jakarta EE 10 / MVC)  
> **Ngày ban hành:** 26/10/2026 | **Phiên bản:** v1.0 — Baseline Release  

---

## MỤC LỤC

1. [Tổng quan Kiến trúc Module Hệ thống](#1-tổng-quan-kiến-trúc-module-hệ-thống)
2. [Bảng Ma trận Tổng hợp Danh mục Module (Module Master Matrix)](#2-bảng-ma-trận-tổng-hợp-danh-mục-module-module-master-matrix)
3. [Mô tả Chi tiết Từng Module Quản lý Nhà thuốc](#3-mô-tả-chi-tiết-từng-module-quản-lý-nhà-thuốc)
   - [Module 01: Quản trị Hệ thống, Xác thực & Phân quyền (MOD-SYS)](#module-01-quản-trị-hệ-thống-xác-thực--phân-quyền-mod-sys)
   - [Module 02: Quản lý Danh mục Dược phẩm & Nhà cung cấp (MOD-CAT)](#module-02-quản-lý-danh-mục-dược-phẩm--nhà-cung-cấp-mod-cat)
   - [Module 03: Quản lý Mua hàng & Nhập kho theo Lô (MOD-PUR)](#module-03-quản-lý-mua-hàng--nhập-kho-theo-lô-mod-pur)
   - [Module 04: Quản lý Kho Dược & Hạn dùng Thông minh FEFO (MOD-INV)](#module-04-quản-lý-kho-dược--hạn-dùng-thông-minh-fefo-mod-inv)
   - [Module 05: Quản lý Bán lẻ tại Quầy & Đơn thuốc POS (MOD-POS)](#module-05-quản-lý-bán-lẻ-tại-quầy--đơn-thuốc-pos-mod-pos)
   - [Module 06: Cửa hàng Trực tuyến & Đặt hàng E-Commerce (MOD-ECO)](#module-06-cửa-hàng-trực-tuyến--đặt-hàng-e-commerce-mod-eco)
   - [Module 07: Điều phối Đóng gói & Giao hàng Tận nơi (MOD-FUL)](#module-07-điều-phối-đóng-gói--giao-hàng-tận-nơi-mod-ful)
   - [Module 08: Báo cáo Thống kê & Phân tích Kinh doanh (MOD-REP)](#module-08-báo-cáo-thống-kê--phân-tích-kinh-doanh-mod-rep)
   - [Module 09: Chăm sóc Khách hàng, Tích điểm & Hồ sơ Sức khỏe (MOD-CRM)](#module-09-chăm-sóc-khách-hàng-tích-điểm--hồ-sơ-sức-khỏe-mod-crm)
   - [Module 10: Mở rộng Tuân thủ GPP, Liên thông Dược & AI (MOD-EXT)](#module-10-mở-rộng-tuân-thủ-gpp-liên-thông-dược--ai-mod-ext)
4. [Ma trận Phân quyền Truy cập Module (Module Access Control Matrix - RBAC)](#4-ma-trận-phân-quyền-truy-cập-module-module-access-control-matrix---rbac)
5. [Sơ đồ Luồng Tích hợp & Dòng Dữ liệu Giữa các Module (Module Inter-Connectivity)](#5-sơ-đồ-luồng-tích-hợp--dòng-dữ-liệu-giữa-các-module-module-inter-connectivity)
6. [Tổng kết & Lộ trình Hoàn thiện](#6-tổng-kết--lộ-trình-hoàn-thiện)

---

## 1. TỔNG QUAN KIẾN TRÚC MODULE HỆ THỐNG

Hệ thống **PharmaFlow** được cấu trúc theo mô hình phân hệ quản trị doanh nghiệp dược phẩm vi mô (Micro-ERP for Retail Pharmacy), tích hợp đồng bộ giữa kênh bán hàng truyền thống tại quầy và thương mại điện tử trực tuyến.

Toàn bộ hệ thống được chia thành **10 Module chức năng chuyên biệt**, hỗ trợ khép kín toàn bộ chuỗi giá trị vận hành của một nhà thuốc tư nhân đạt chuẩn GPP:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                                   HỆ THỐNG PHARMAFLOW                                  │
└───────────────────────────────────────────┬────────────────────────────────────────────┘
                                            │
    ┌───────────────────┬───────────────────┼───────────────────┬───────────────────┐
    ▼                   ▼                   ▼                   ▼                   ▼
┌───────────────┐ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐
│  01. MOD-SYS  │ │  02. MOD-CAT  │ │  03. MOD-PUR  │ │  04. MOD-INV  │ │  05. MOD-POS  │
│  Xác thực &   │ │  Danh mục     │ │  Mua hàng &   │ │  Kho Dược &   │ │  Bán lẻ quầy  │
│  Phân quyền   │ │  Thuốc & NCC  │ │  Nhập kho Lô  │ │  FEFO Alerts  │ │  & Đơn thuốc  │
└───────────────┘ └───────────────┘ └───────────────┘ └───────────────┘ └───────────────┘
    │                   │                   │                   │                   │
    ├───────────────────┼───────────────────┼───────────────────┼───────────────────┤
    ▼                   ▼                   ▼                   ▼                   ▼
┌───────────────┐ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐
│  06. MOD-ECO  │ │  07. MOD-FUL  │ │  08. MOD-REP  │ │  09. MOD-CRM  │ │  10. MOD-EXT  │
│  Storefront & │ │  Xử lý đơn &  │ │  Báo cáo &    │ │  Khách hàng & │ │  Tuân thủ GPP │
│  VNPAY Checkout││  Giao hàng    │ │  Dashboard    │ │  Tích điểm    │ │  & AI Gemini  │
└───────────────┘ └───────────────┘ └───────────────┘ └───────────────┘ └───────────────┘
```

### 1.1. Nguyên tắc Thiết kế Module
1. **Độc lập Nghiệp vụ (High Cohesion):** Mỗi module phụ trách trọn vẹn một mảng nghiệp vụ chuyên trách, giảm thiểu sự phụ thuộc chéo không cần thiết.
2. **Đồng bộ Dữ liệu Tồn kho Thời gian thực (Single Source of Truth):** Dữ liệu tồn kho được chia sẻ tức thời giữa Module Kho (`MOD-INV`), Quầy Bán lẻ (`MOD-POS`) và Cửa hàng Online (`MOD-ECO`) thông qua cơ chế phân bổ 3 tầng (On-hand, Reserved, Available).
3. **An toàn Giao dịch & Toàn vẹn Dữ liệu (ACID Compliance):** Mọi giao dịch ghi nhiều bảng (bán hàng POS, nhập kho, hủy giữ kho) đều thực thi trong một Database Transaction duy nhất với cơ chế khóa bi quan (`SELECT ... FOR UPDATE`).
4. **Bảo mật & Phân quyền Vai trò nghiêm ngặt (Strict RBAC):** 4 vai trò chuẩn (`CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`) được kiểm soát chặt chẽ ở cả tầng Controller và tầng View.

---

## 2. BẢNG MA TRẬN TỔNG HỢP DANH MỤC MODULE (MODULE MASTER MATRIX)

| Mã Module | Tên Phân hệ Nghiệp vụ | Use Cases Bao hàm | Luồng SWL Chính | Đối tượng Sử dụng Chính | Trạng thái Triển khai | Số File Triển khai (Ctrl / DAO / JSP) |
|:---|:---|:---:|:---:|:---:|:---:|:---:|
| **MOD-SYS** | Quản trị Hệ thống, Xác thực & Phân quyền | UC01, UC02, UC09 | Dùng chung | Toàn bộ 4 Vai trò | 🟢 Hoàn thành 100% | 3 Ctrl / 3 DAO / 9 JSPs |
| **MOD-CAT** | Quản lý Danh mục Dược phẩm & Đối tác | UC10, UC11 | Dùng chung | Admin | 🟢 Hoàn thành 100% | 2 Ctrl / 3 DAO / 6 JSPs |
| **MOD-PUR** | Quản lý Mua hàng & Nhập kho theo Lô | UC12, UC13, UC14 | SWL 2.4 | Admin, Nhân viên | 🟢 Hoàn thành 100% | 2 Ctrl / 2 DAO / 6 JSPs |
| **MOD-INV** | Quản lý Kho Dược & Hạn dùng Thông minh FEFO | UC24, UC25, UC26 | SWL 2.5, 2.6, 2.7 | Admin, Nhân viên | 🟢 Hoàn thành 100% | 4 Ctrl / 4 DAO / 9 JSPs |
| **MOD-POS** | Quản lý Bán lẻ tại Quầy & Đơn thuốc POS | UC21, UC22, UC23, UC28 | SWL 2.3 | Nhân viên (Dược sĩ quầy) | 🟢 In-Scope / 🟡 Partial (Rx, Print) | 1 Ctrl / 1 DAO / 3 JSPs |
| **MOD-ECO** | Cửa hàng Trực tuyến & Đặt hàng E-Commerce | UC03, UC04, UC05 | SWL 2.1 | Khách hàng, Khách vãng lai | 🟢 Hoàn thành 100% | 5 Ctrl / 3 DAO / 6 JSPs |
| **MOD-FUL** | Điều phối Đóng gói & Giao hàng Tận nơi | UC06, UC07 | SWL 2.2 | Nhân viên, Shipper | 🟢 Hoàn thành 100% | 3 Ctrl / 2 DAO / 5 JSPs |
| **MOD-REP** | Báo cáo Thống kê & Phân tích Kinh doanh | UC15, UC16 | Toàn hệ thống | Admin | 🟢 Hoàn thành 100% | 2 Ctrl / 1 DAO / 2 JSPs |
| **MOD-CRM** | Chăm sóc Khách hàng, Tích điểm & Hồ sơ Sức khỏe | UC18, UC20 | SWL 2.1, 2.3 | Admin, Dược sĩ, Khách hàng | 🟡 Triển khai Một phần | 1 Ctrl / 1 DAO / 2 JSPs |
| **MOD-EXT** | Mở rộng Tuân thủ GPP, Liên thông Dược & AI | UC17, UC27, UC29, UC30, UC31, UC32, UC33 | Lộ trình tương lai | Toàn hệ thống, Cơ quan QL | 🔴 Ngoài phạm vi v1.0 | Đã có schema DB & tài liệu |

---

## 3. MÔ TẢ CHI TIẾT TỪNG MODULE QUẢN LÝ NHÀ THUỐC

### MODULE 01: QUẢN TRỊ HỆ THỐNG, XÁC THỰC & PHÂN QUYỀN (MOD-SYS)

#### 1. Mục đích & Vai trò
Module đóng vai trò là "cánh cổng bảo mật" của PharmaFlow, đảm bảo xác thực danh tính người dùng, kiểm soát phiên làm việc (Session Management) và phân quyền chặt chẽ theo vai trò (Role-Based Access Control). Ngăn chặn tuyệt đối việc nhân viên bán hàng truy cập dữ liệu tài chính hoặc can thiệp cấu hình hệ thống.

#### 2. Danh sách Chức năng Chi tiết
* **SYS-01 (Đăng ký tài khoản khách hàng):** Khách hàng tự đăng ký tài khoản trực tuyến với họ tên, email, số điện thoại, mật khẩu mã hóa SHA-256.
* **SYS-02 (Xác thực Email bằng Token/OTP):** Gửi email chứa token kích hoạt tài khoản (`verification_tokens`) nhằm xác minh email chính chủ trước khi kích hoạt trạng thái `ACTIVE`.
* **SYS-03 (Đăng nhập hệ thống đa vai trò):** Hỗ trợ đăng nhập cho cả 4 nhóm người dùng, tự động điều hướng đúng giao diện làm việc tương ứng với quyền hạn (`/admin`, `/staff`, `/shipper`, `/home`).
* **SYS-04 (Quên mật khẩu & Đặt lại mật khẩu an toàn):** Luồng xác minh qua email OTP có giới hạn thời gian (expiry time) để cấp quyền đặt lại mật khẩu mới.
* **SYS-05 (Quản lý Hồ sơ cá nhân):** Xem và cập nhật thông tin cá nhân, số điện thoại, địa chỉ nhận hàng mặc định, đổi mật khẩu định kỳ.
* **SYS-06 (Quản lý Danh sách Tài khoản Nhân viên):** Dành riêng cho Chủ nhà thuốc (Admin) để tạo mới, khóa/mở khóa (`ACTIVE` / `INACTIVE`), cập nhật vai trò (`NHAN_VIEN` hoặc `NHAN_VIEN_GIAO_HANG`) và reset mật khẩu nhân viên.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* Mật khẩu lưu trữ bắt buộc phải được băm an toàn (hashing). Không lưu mật khẩu dạng plaintext.
* Session Timeout được cấu hình an toàn trên Tomcat; tự động hủy phiên sau 30 phút không tương tác.
* Mọi Servlet quản trị đều phải xác thực đối tượng `User` trong Session và kiểm tra trường `role_id` trước khi xử lý request.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `users`, `roles`, `staff_profiles`, `verification_tokens`.
* **Controllers:** `AuthenController.java`, `StaffAccountServlet.java`, `ProfileServlet.java`.
* **DAOs:** `UserDAO.java`, `StaffAccountDAO.java`, `VerificationTokenDAO.java`.
* **JSP Views:** `web/WEB-INF/views/auth/*.jsp` (login, register, forgot-password, reset-password, verify-email), `web/WEB-INF/views/admin/staff-account-*.jsp`, `web/WEB-INF/views/customer/profile.jsp`.

---

### MODULE 02: QUẢN LÝ DANH MỤC DƯỢC PHẨM & NHÀ CUNG CẤP (MOD-CAT)

#### 1. Mục đích & Vai trò
Module quản lý dữ liệu gốc (Master Data) của toàn bộ nhà thuốc. Dược phẩm là mặt hàng đặc thù đòi hỏi quản lý chặt chẽ thông tin hoạt chất, nồng độ, biệt dược, phân loại pháp lý (kê đơn hay không kê đơn) và thông tin đối tác cung ứng thuốc uy tín.

#### 2. Danh sách Chức năng Chi tiết
* **CAT-01 (Quản lý Phân loại Thuốc - Categories):** Tạo, sửa, xóa, tìm kiếm danh mục nhóm sản phẩm (Ví dụ: Kháng sinh, Giảm đau hạ sốt, Tim mạch, Vitamin & TPCN, Dụng cụ y tế).
* **CAT-02 (Quản lý Danh mục Thuốc - Products Master):**
  - Quản lý mã vạch (`barcode`), mã sản phẩm (`sku`), tên thương mại, tên hoạt chất (`active_ingredient`).
  - Phân loại sản phẩm (`product_type`): `THUOC_KE_DON` (Rx), `THUOC_KHONG_KE_DON` (OTC), `THUC_PHAM_CHUC_NANG`, `THIET_BI_Y_TE`.
  - Quy cách đóng gói, đơn vị cơ sở (`base_unit`: Viên, Gói, Chai, Tuýp).
  - Định mức giá niêm yết bán lẻ (`price`), thuế suất VAT.
  - Hướng dẫn sử dụng, liều dùng, chống chỉ định, điều kiện bảo quản (nhiệt độ phòng, ngăn mát 2-8°C).
* **CAT-03 (Quản lý Hồ sơ Nhà cung cấp - Suppliers):**
  - Quản lý tên công ty dược/nhà phân phối, mã số thuế, số điện thoại, địa chỉ, người đại diện kinh doanh, ghi chú công nợ.
* **CAT-04 (Quản lý Danh mục Cung ứng - Supplier Products):**
  - Ánh xạ sản phẩm nào do nhà cung cấp nào phân phối, mã sản phẩm phía nhà cung cấp, giá nhập thỏa thuận gần nhất.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Ràng buộc Thuốc Kê đơn (Rx Flag):** Thuốc thuộc nhóm `THUOC_KE_DON` bắt buộc phải kích hoạt cờ cảnh báo trên toàn hệ thống; không được phép bán tự do trên Online và tại quầy phải có bằng chứng đơn thuốc hợp lệ.
* **Mã vạch duy nhất (Unique Barcode):** Mã vạch là khóa định danh phụ trong việc tra cứu nhanh tại quầy POS.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `categories`, `products`, `suppliers`, `supplier_products`.
* **Controllers:** `AdminServlet.java` (các action: `category-list`, `category-form`, `product-list`, `product-form`, `supplier-list`, `supplier-form`), `ProductServlet.java`.
* **DAOs:** `CategoryDAO.java`, `ProductDAO.java`, `SupplierDAO.java`.
* **JSP Views:** `web/WEB-INF/views/admin/category-*.jsp`, `web/WEB-INF/views/admin/product-*.jsp`, `web/WEB-INF/views/admin/supplier-*.jsp`.

---

### MODULE 03: QUẢN LÝ MUA HÀNG & NHẬP KHO THEO LÔ (MOD-PUR)

#### 1. Mục đích & Vai trò
Module đảm nhiệm việc số hóa quy trình mua sắm dược phẩm từ các công ty dược và tiếp nhận nhập kho vật lý. Đây là điểm khởi đầu cho vòng đời hàng hóa trong nhà thuốc, thiết lập số lô và hạn dùng cho từng hộp thuốc.

#### 2. Danh sách Chức năng Chi tiết
* **PUR-01 (Lập Đơn Đặt hàng Mua - Purchase Order Draft):**
  - Khởi tạo PO dựa trên cảnh báo hàng tồn thấp hoặc dự trù của Dược sĩ.
  - Chọn nhà cung cấp, chọn danh mục thuốc cần nhập, số lượng dự kiến và đơn giá thỏa thuận.
* **PUR-02 (Phê duyệt & Gửi Đơn Đặt hàng - Approve & Send PO):**
  - Thẩm quyền phê duyệt chính thức thuộc về Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`).
  - Chuyển trạng thái PO: `DRAFT` → `ORDERED` → `PARTIALLY_RECEIVED` → `RECEIVED` / `CANCELLED`.
  - Hỗ trợ xuất phiếu đặt hàng gửi qua email cho nhà cung cấp.
* **PUR-03 (Tiếp nhận Hàng & Nhập kho theo Lô - Goods Receipt Entry - SWL 2.4):**
  - Nhập kho theo đơn PO hoặc nhập trực tiếp từ nhà phân phối.
  - Bắt buộc kiểm tra và nhập thông tin lô: **Số lô sản xuất (Batch Code)**, **Hạn sử dụng (Expiry Date)**, **Ngày sản xuất (Manufacturing Date)**, số lượng thực nhận, đơn giá nhập thực tế.
  - Kiểm tra đối chiếu số lượng thực nhận so với PO; hỗ trợ nhận từng phần (Partial Delivery).
* **PUR-04 (Tự động Sinh Lô kho & Ghi vết Biến động Kho):**
  - Mỗi dòng thuốc nhập thành công tự động tạo một bản ghi mới trong bảng `inventory_batches`.
  - Tự động ghi bản ghi loại `IMPORT` vào nhật ký biến động kho `inventory_movements`.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Kiểm tra Hạn sử dụng khi Nhập (Near-Expiry Rule on Receipt):** Hệ thống từ chối hoặc cảnh báo nghiêm ngặt nếu thuốc nhập kho có hạn sử dụng dưới 6 tháng (hoặc dưới ngưỡng quy định của nhà thuốc).
* **Tính toán Giá trị Nhập kho:** Tự động tính tổng tiền thanh toán, tiền thuế VAT, chiết khấu hóa đơn và cập nhật giá vốn hàng nhập.
* **Giao dịch Nguyên tử (Atomic Transaction):** Thao tác lưu phiếu nhập kho (`goods_receipts`), chi tiết nhập (`goods_receipt_items`), tạo lô kho (`inventory_batches`) và cập nhật số lượng tồn kho phải nằm trong một giao dịch JDBC duy nhất (`conn.setAutoCommit(false)`).

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `purchase_orders`, `purchase_order_items`, `goods_receipts`, `goods_receipt_items`, `inventory_batches`, `inventory_movements`.
* **Controllers:** `PurchaseOrderServlet.java`, `GoodsReceiptServlet.java`.
* **DAOs:** `PurchaseOrderDAO.java`, `GoodsReceiptDAO.java`.
* **JSP Views:** `web/WEB-INF/views/admin/purchase-order-*.jsp`, `web/WEB-INF/views/admin/goods-receipt-*.jsp`.

---

### MODULE 04: QUẢN LÝ KHO DƯỢC & HẠN DÙNG THÔNG MINH FEFO (MOD-INV)

#### 1. Mục đích & Vai trò
Module cốt lõi đóng vai trò "trái tim vận hành" của PharmaFlow. Quản trị chặt chẽ hàng hóa theo Số lô (Batch) và Hạn dùng (Expiry Date), thực thi nguyên tắc xuất kho **FEFO (First-Expired, First-Out)** và mô hình tồn kho 3 tầng, ngăn chặn tối đa rủi ro thuốc quá hạn và sai lệch tồn kho.

#### 2. Danh sách Chức năng Chi tiết
* **INV-01 (Mô hình Quản lý Tồn kho 3 Tầng - Three-Tier Inventory Tracking):**
  - Quản lý đồng thời 3 chỉ số số lượng trên từng sản phẩm và từng lô:
    $$\text{Tồn Thực tế (On-Hand)} = \text{Số lượng vật lý đang có trong kho}$$
    $$\text{Tồn Giữ chỗ (Reserved)} = \text{Số lượng đang chờ đóng gói cho đơn Online}$$
    $$\text{Tồn Khả dụng (Available)} = \text{Tồn Thực tế} - \text{Tồn Giữ chỗ}$$
* **INV-02 (Quản lý Vòng đời & Trạng thái Lô kho - SWL 2.5):**
  - Quản lý danh sách toàn bộ các lô thuốc trong kho (`inventory_batches`).
  - Tự động đánh giá và gán nhãn trạng thái lô:
    - `ACTIVE`: Lô thuốc bình thường, còn hạn, sẵn sàng bán.
    - `NEAR_EXPIRY`: Lô thuốc sắp hết hạn (trong vòng 30, 60, 90 ngày theo cấu hình).
    - `EXPIRED`: Lô thuốc đã quá hạn sử dụng, **lập tức khóa không cho phép bán**.
    - `LOCKED`: Lô thuốc bị khóa thủ công do nghi ngờ chất lượng, hỏng vỏ bao bì hoặc có lệnh thu hồi từ Cục Quản lý Dược.
    - `DEPLETED`: Lô thuốc đã xuất bán hết số lượng (tồn = 0).
* **INV-03 (Cảnh báo Tồn kho Thông minh - Smart Inventory Alerts):**
  - Cảnh báo tồn dưới mức an toàn tối thiểu (`min_stock_alert`).
  - Cảnh báo thuốc cận hạn dùng (`near_expiry_alert`) theo mốc cấu hình linh hoạt.
  - Cảnh báo thuốc hết hạn (`expired_alert`) để đưa vào khu vực biệt trữ chờ xử lý hủy.
  - Cho phép tùy chỉnh ngưỡng cảnh báo riêng cho từng sản phẩm hoặc cấu hình chung toàn nhà thuốc.
* **INV-04 (Điều chỉnh Tồn kho có Lưu vết - Inventory Adjustment - SWL 2.6):**
  - Xử lý các nghiệp vụ hao hụt thực tế: thuốc vỡ hỏng, ẩm mốc, điều chỉnh số dư sau đối soát, hàng mẫu thử.
  - Bắt buộc ghi nhận lý do điều chỉnh (`DAMAGE`, `EXPIRY_DISPOSAL`, `DISCREPANCY_ADJUSTMENT`), số lô, số lượng tăng/giảm và định danh nhân viên thực hiện.
* **INV-05 (Kiểm kê Kho & Đối soát Định kỳ - Stocktake & Reconciliation - SWL 2.7):**
  - Khởi tạo phiếu kiểm kê định kỳ (tháng/quý) theo toàn bộ kho hoặc theo từng nhóm thuốc.
  - Ghi nhận số lượng đếm thực tế (Actual Counted Quantity) tại quầy và kho.
  - Hệ thống tự động so khớp và tính toán độ chênh lệch (Variance = Actual - System).
  - Chủ nhà thuốc phê duyệt phiếu kiểm kê để tự động sinh phiếu điều chỉnh cân bằng kho.
* **INV-06 (Nhật ký Kiểm toán Biến động Kho - Audit Trail):**
  - Bảng `inventory_movements` ghi nhận chi tiết 100% các biến động kho: thời gian, loại biến động (`IMPORT`, `SALE_POS`, `RESERVE_ONLINE`, `RELEASE_ONLINE`, `SHIP_ONLINE`, `ADJUSTMENT`, `STOCKTAKE`), số lượng, số dư trước và sau giao dịch.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Quy tắc FEFO Tuyệt đối:** Khi xuất bán hoặc xuất điều chuyển, hệ thống luôn tự động gợi ý hoặc ép buộc xuất lô có ngày hết hạn gần nhất còn hiệu lực.
* **Ngăn chặn Tồn kho Âm (Non-Negative Stock Rule):** Không một giao dịch nào được phép làm số lượng tồn kho giảm xuống dưới 0.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `inventory_batches`, `inventory_movements`, `inventory_reservations`, `inventory_alert_settings`, `inventory_adjustments`, `stocktakes`, `stocktake_items`.
* **Controllers:** `InventoryServlet.java`, `InventoryAlertServlet.java`, `InventoryAdjustmentServlet.java`, `StocktakeServlet.java`.
* **DAOs:** `InventoryDAO.java`, `InventoryAlertDAO.java`, `InventoryAdjustmentDAO.java`, `StocktakeDAO.java`.
* **JSP Views:** `web/WEB-INF/views/admin/inventory-*.jsp`, `web/WEB-INF/views/admin/stocktake-*.jsp`.

---

### MODULE 05: QUẢN LÝ BÁN LẺ TẠI QUẦY & ĐƠN THUỐC POS (MOD-POS)

#### 1. Mục đích & Vai trò
Module phục vụ trực tiếp cho Dược sĩ quầy thuốc trong hoạt động bán lẻ hàng ngày. Thiết kế giao diện chuyên biệt cho thao tác một chạm, tìm kiếm nhanh theo tên/mã vạch, kiểm soát đơn thuốc bác sĩ và hoàn tất thanh toán trong vòng vài giây.

#### 2. Danh sách Chức năng Chi tiết
* **POS-01 (Giao diện Quầy Thuốc Tối ưu hóa - Fast POS Interface - SWL 2.3):**
  - Tìm kiếm sản phẩm thông minh qua ô nhập liệu nhanh: hỗ trợ tìm theo tên thương mại, tên hoạt chất, mã SKU hoặc quét barcode.
  - Hỗ trợ nhập barcode bằng máy quét quang học cầm tay (Barcode Scanner) hoặc camera.
  - Bảng giỏ hàng hiển thị tên thuốc, quy cách, đơn giá, số lượng bán, chiết khấu và thành tiền.
* **POS-02 (Tự động Phân bổ Lô theo FEFO khi Bán lẻ - Batch Allocation):**
  - Hệ thống tự động chia nhỏ số lượng mua vào các lô có hạn dùng gần nhất còn khả dụng (`sale_item_batch_allocations`).
  - Hiển thị rõ ràng cho Dược sĩ biết thuốc đang được lấy từ số lô nào, hạn sử dụng ngày bao nhiêu để nhặt thuốc trên kệ chính xác.
* **POS-03 (Kiểm soát Thuốc Kê đơn - Prescription Validation & Recording - UC28):**
  - Khi giỏ hàng có ít nhất một thuốc loại `THUOC_KE_DON` (Rx), hệ thống tự động khóa nút "Thanh toán".
  - Bắt buộc Dược sĩ phải mở form ghi nhận đơn thuốc: nhập mã đơn thuốc, họ tên bác sĩ kê đơn, cơ sở khám bệnh / bệnh viện, họ tên bệnh nhân, chẩn đoán bệnh.
  - Lưu thông tin vào bảng `prescriptions` và liên kết với hóa đơn bán lẻ.
* **POS-04 (Tính tiền & Thanh toán Đa phương thức - Checkout & Payments):**
  - Tính tổng tiền hàng, áp dụng giảm giá khuyến mãi (chỉ cho phép giảm giá thuốc OTC / TPCN, cấm giảm giá thuốc Rx theo luật Dược).
  - Ghi nhận phương thức thanh toán: Tiền mặt (`TIEN_MAT`), Chuyển khoản qua mã VietQR tĩnh (`CHUYEN_KHOAN`), Thẻ / Ví điện tử.
  - Tự động tính tiền thừa trả lại khách hàng.
* **POS-05 (Xuất Hóa đơn Bán lẻ & In Biên lai GPP - Receipts - UC23):**
  - Tạo hóa đơn bán hàng lưu vào `sale_transactions` và `sale_items`.
  - Tự động tạo bản ghi biên lai `receipts`.
  - Hỗ trợ in biên lai đạt chuẩn GPP (hiển thị đầy đủ: tên nhà thuốc, địa chỉ, dược sĩ bán, tên thuốc, số lô, hạn dùng, liều dùng, tổng tiền).
* **POS-06 (Tra cứu Lịch sử Giao dịch POS):**
  - Dược sĩ và Quản trị viên xem lại danh sách các giao dịch bán lẻ đã thực hiện trong ca hoặc theo khoảng thời gian, xem chi tiết từng hóa đơn và lô thuốc đã xuất.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Khóa dòng chống Race Condition:** Sử dụng `SELECT ... FOR UPDATE` khi đọc số lượng tồn kho của các lô thuốc để trừ hàng, đảm bảo không bị bán âm khi hai quầy cùng bán một mặt hàng tại cùng một thời điểm.
* **Trừ kho tức thì:** Hàng bán tại quầy trừ trực tiếp vào `on_hand_quantity` ngay tại thời điểm bấm thanh toán thành công, đồng thời ghi log `SALE_POS` vào `inventory_movements`.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `sale_transactions`, `sale_items`, `sale_item_batch_allocations`, `receipts`, `prescriptions`, `customer_profiles`.
* **Controllers:** `PosServlet.java`.
* **DAOs:** `PosDAO.java`.
* **JSP Views:** `web/WEB-INF/views/pos/dashboard.jsp`, `web/WEB-INF/views/pos/pos-detail.jsp`, `web/WEB-INF/views/pos/pos-history.jsp`.

---

### MODULE 06: CỬA HÀNG TRỰC TUYẾN & ĐẶT HÀNG E-COMMERCE (MOD-ECO)

#### 1. Mục đích & Vai trò
Module mở rộng kênh tiếp cận khách hàng trên môi trường Internet. Cho phép người tiêu dùng tra cứu thông tin dược phẩm, kiểm tra giá niêm yết minh bạch, quản lý giỏ hàng và tiến hành đặt hàng trực tuyến với cổng thanh toán VNPAY.

#### 2. Danh sách Chức năng Chi tiết
* **ECO-01 (Trang chủ & Tra cứu Sản phẩm Trực tuyến - Storefront):**
  - Hiển thị danh mục sản phẩm theo nhóm, sản phẩm nổi bật, sản phẩm chăm sóc sức khỏe.
  - Bộ lọc tìm kiếm thông minh theo danh mục, mức giá, dạng bào chế.
  - Trang chi tiết sản phẩm: hình ảnh, công dụng, thành phần hoạt chất, hướng dẫn sử dụng, tình trạng còn hàng / hết hàng (dựa trên `available_quantity`).
* **ECO-02 (Quản lý Giỏ hàng Mua sắm - Online Cart Management - UC04):**
  - Khách hàng thêm sản phẩm vào giỏ, điều chỉnh số lượng, xóa sản phẩm.
  - Kiểm tra tính khả dụng của sản phẩm theo thời gian thực; không cho phép thêm vào giỏ số lượng lớn hơn `available_quantity`.
* **ECO-03 (Đặt hàng & Đặt trước Giữ tồn kho - Checkout & Reservation - SWL 2.1):**
  - Khách hàng nhập thông tin giao hàng: họ tên người nhận, số điện thoại, địa chỉ chi tiết, ghi chú đơn hàng.
  - Chọn phương thức thanh toán: Thanh toán khi nhận hàng (`COD`) hoặc Thanh toán trực tuyến (`VNPAY`).
  - **Cơ chế Giữ kho (Reservation Engine):** Ngay khi đơn hàng được tạo với trạng thái `PENDING_CONFIRMATION` hoặc `AWAITING_PAYMENT`, hệ thống tự động tạo bản ghi trong `inventory_reservations`, tăng `reserved_quantity` của sản phẩm lên tương ứng, bảo vệ hàng cho khách online không bị quầy POS bán mất.
* **ECO-04 (Tích hợp Thanh toán Trực tuyến VNPAY Sandbox - UC05):**
  - Khởi tạo URL chuyển hướng sang cổng thanh toán VNPAY với các tham số chuẩn hóa.
  - Tạo chữ ký số bảo mật `vnp_SecureHash` sử dụng thuật toán mã hóa `HMAC-SHA512`.
  - Tiếp nhận và xử lý kết quả thanh toán từ VNPAY qua Return URL (`vnpay_return`) và IPN:
    - Nếu giao dịch thành công (`vnp_ResponseCode == "00"`): Cập nhật đơn hàng thành `PAID` / `PROCESSING`, lưu thông tin giao dịch vào bảng `online_payments`.
    - Nếu giao dịch thất bại / hủy bỏ: Cập nhật đơn hàng thành `PAYMENT_FAILED` và **lập tức nhả kho giữ chỗ** (Release Reservation).
* **ECO-05 (Tra cứu & Theo dõi Lịch sử Đơn hàng - Order Tracking):**
  - Khách hàng xem danh sách đơn hàng đã mua, theo dõi tiến trình giao hàng theo từng nấc trạng thái (`PENDING_CONFIRMATION` → `PROCESSING` → `SHIPPING` → `DELIVERED`).

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Không bán online Thuốc Kê đơn (Rx Restriction):** Khách hàng chỉ được phép xem thông tin tham khảo thuốc Rx, nút "Thêm vào giỏ" bị vô hiệu hóa; hiển thị khuyến cáo "Thuốc kê đơn - Vui lòng mang đơn thuốc của bác sĩ đến mua trực tiếp tại quầy thuốc".
* **Thời gian Giữ kho (Reservation Expiration):** Đơn hàng thanh toán VNPAY có hạn chờ thanh toán (15 phút). Quá thời gian này nếu chưa nhận được tín hiệu thanh toán thành công, hệ thống tự động hủy đơn và hoàn trả số lượng khả dụng.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `carts`, `cart_items`, `online_orders`, `online_order_items`, `online_payments`, `inventory_reservations`.
* **Controllers:** `HomeServlet.java`, `ProductServlet.java`, `CartServlet.java`, `OnlineOrderServlet.java`, `VnpayPaymentServlet.java`.
* **DAOs:** `CartDAO.java`, `OnlineOrderDAO.java`, `VnpayPaymentDAO.java`, `ProductDAO.java`.
* **JSP Views:** `web/WEB-INF/views/home.jsp`, `web/WEB-INF/views/products.jsp`, `web/WEB-INF/views/product-detail.jsp`, `web/WEB-INF/views/customer/cart.jsp`, `web/WEB-INF/views/customer/checkout.jsp`, `web/WEB-INF/views/customer/order-*.jsp`.

---

### MODULE 07: ĐIỀU PHỐI ĐÓNG GÓI & GIAO HÀNG TẬN NƠI (MOD-FUL)

#### 1. Mục đích & Vai trò
Module kết nối giữa khâu chốt đơn bán hàng trực tuyến và khâu vận chuyển hàng hóa vật lý. Cung cấp quy trình làm việc chuẩn cho nhân viên nhà thuốc nhặt hàng đóng gói và giao diện chuyên biệt cho nhân viên giao hàng (Shipper) tiếp nhận đơn, cập nhật tiến độ giao và xử lý hoàn hàng.

#### 2. Danh sách Chức năng Chi tiết
* **FUL-01 (Xử lý Đóng gói Đơn hàng tại Quầy - Fulfillment Processing - SWL 2.2):**
  - Dược sĩ nhà thuốc xem danh sách đơn hàng online cần xử lý (`online-order-list`).
  - Kiểm tra tính hợp lệ của đơn hàng, xác nhận đơn (`CONFIRM_ORDER`).
  - Nhặt thuốc theo thông tin đơn hàng, thực hiện đóng gói thuốc vào bao bì niêm phong.
  - Chuyển trạng thái đơn hàng sang `READY_FOR_DELIVERY` (Sẵn sàng giao hàng).
* **FUL-02 (Điều phối Hàng đợi Giao hàng - Delivery Queue Management):**
  - Đơn hàng sau khi đóng gói được tự động đưa vào Hàng đợi giao hàng (`delivery-list`).
  - Cho phép điều phối hoặc phân công đơn hàng cho nhân viên giao hàng cụ thể (`assigned_shipper_id`), hoặc Shipper tự nhận đơn trên giao diện của mình.
* **FUL-03 (Giao diện Vận chuyển cho Shipper - Shipper Interface):**
  - Shipper xem danh sách các đơn hàng được phân công hoặc đơn đang chờ nhận.
  - Thao tác "Nhận đơn đi giao" (`PICKUP`):
    - Đơn hàng chuyển trạng thái sang `SHIPPING`.
    - **Kho vật lý chính thức xuất hàng:** Trừ số lượng thực tế trong kho (`on_hand_quantity`) và xóa bản ghi giữ chỗ (`inventory_reservations`). Ghi log `SHIP_ONLINE` vào `inventory_movements`.
* **FUL-04 (Cập nhật Kết quả Giao hàng - Delivery Confirmation & Failure Handling):**
  - **Trường hợp Giao thành công (`DELIVERED`):** Shipper xác nhận giao thành công, thu tiền mặt COD (nếu đơn chưa thanh toán VNPAY), đơn hàng kết thúc chu trình hoàn tất.
  - **Trường hợp Giao thất bại (`DELIVERY_FAILED`):** Shipper ghi nhận lý do giao thất bại (Không liên lạc được khách, Khách từ chối nhận, Sai địa chỉ).
* **FUL-05 (Quy trình Xử lý Hoàn kho khi Đơn Thất bại / Hủy đơn):**
  - Thuốc mang về nhà thuốc được Dược sĩ kiểm tra tính nguyên vẹn của niêm phong bao bì.
  - Thực hiện thao tác nhập hoàn kho: cộng lại số lượng thực tế (`on_hand_quantity`) vào đúng số lô ban đầu, ghi nhận biến động hoàn kho.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Phân tách Rõ ràng Trạng thái Hàng hóa:** Hàng chỉ được trừ khỏi tồn thực tế vật lý khi Shipper thực sự cầm thuốc rời khỏi nhà thuốc. Tránh tình trạng đơn mới đóng gói để trên bàn nhưng trong phần mềm đã mất tích khỏi tồn kho.
* **Bảo vệ Thuốc Đặc biệt trong Quá trình Vận chuyển:** Đơn hàng có thuốc yêu cầu bảo quản lạnh (2-8°C) phải có cảnh báo thùng xốp đá gel cho Shipper.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `online_orders`, `online_order_items`, `inventory_reservations`, `inventory_batches`, `inventory_movements`.
* **Controllers:** `OnlineFulfillmentServlet.java`, `DeliveryServlet.java`, `StaffServlet.java`.
* **DAOs:** `OnlineFulfillmentDAO.java`, `DeliveryDAO.java`.
* **JSP Views:** `web/WEB-INF/views/staff/online-order-*.jsp`, `web/WEB-INF/views/shipper/delivery-*.jsp`.

---

### MODULE 08: BÁO CÁO THỐNG KÊ & PHÂN TÍCH KINH DOANH (MOD-REP)

#### 1. Mục đích & Vai trò
Module cung cấp bức tranh tài chính và vận hành toàn diện cho Chủ nhà thuốc. Tổng hợp dữ liệu giao dịch từ mọi kênh bán hàng, phân tích biên lợi nhuận, hiệu quả quay vòng hàng tồn kho và hỗ trợ ra quyết định kinh doanh chính xác.

#### 2. Danh sách Chức năng Chi tiết
* **REP-01 (Bảng Điều khiển Tổng quan - Executive Dashboard - UC15):**
  - Doanh thu bán hàng hôm nay, tổng số hóa đơn đã xuất.
  - Số lượng đơn hàng online đang chờ xác nhận / đang giao.
  - Widget cảnh báo khẩn cấp: số lượng mặt hàng chạm đáy tồn kho an toàn, số lượng lô thuốc sắp hết hạn trong 30 ngày tới.
* **REP-02 (Báo cáo Doanh thu & Dòng tiền - Revenue Reports - UC16):**
  - Báo cáo doanh thu theo mốc thời gian tùy biến (Hôm nay, Tuần này, Tháng này, Quý này, Tùy chọn từ ngày... đến ngày...).
  - Phân tích cơ cấu doanh thu theo kênh bán hàng: Doanh thu tại quầy POS vs Doanh thu Online Storefront.
  - Phân tích cơ cấu doanh thu theo phương thức thanh toán: Tiền mặt, Cổng VNPAY, Chuyển khoản VietQR.
* **REP-03 (Báo cáo Lợi nhuận Gộp - Profit & Margin Analysis):**
  - Tính toán lợi nhuận gộp dựa trên chênh lệch giữa Giá bán thực tế và Giá vốn hàng nhập:
    $$\text{Lợi nhuận Gộp} = \text{Doanh thu Thuần} - \text{Giá vốn Hàng bán (COGS)}$$
* **REP-04 (Báo cáo Giá trị Tồn kho & Mặt hàng Bán chạy - Inventory Valuation):**
  - Thống kê tổng giá trị vốn đang nằm trong kho dược phẩm.
  - Top 10 sản phẩm bán chạy nhất (Best-selling products) về số lượng và doanh thu.
  - Danh sách các sản phẩm tồn kho lâu ngày không phát sinh giao dịch (Dead stock / Slow-moving) để có chiến lược xả hàng hoặc trả nhà cung cấp.
* **REP-05 (Báo cáo Hao hụt & Thuốc Quá hạn):**
  - Thống kê tổng giá trị thiệt hại do thuốc hết hạn phải tiêu hủy hoặc vỡ hỏng trong kỳ kiểm kê.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Bảo mật Báo cáo Tài chính:** 100% chức năng báo cáo tài chính chỉ mở cho vai trò `CHU_QUAN_QUAN_TRI`. Nhân viên bán hàng và Shipper tuyệt đối không được cấp quyền truy cập URL `/admin/reports` hoặc `/admin/dashboard`.
* **Hiệu năng Truy vấn Thống kê:** Các câu truy vấn báo cáo sử dụng các hàm gom nhóm SQL (`SUM`, `COUNT`, `AVG`, `GROUP BY`) có kèm bộ chỉ mục (Indexes) trên cột `created_at`, `status`, `sale_date` để đảm bảo tốc độ phản hồi dưới 1 giây.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `sale_transactions`, `sale_items`, `online_orders`, `online_order_items`, `inventory_batches`, `goods_receipts`.
* **Controllers:** `AdminServlet.java` (action: `dashboard`), `ReportServlet.java`.
* **DAOs:** `ReportDAO.java`.
* **JSP Views:** `web/WEB-INF/views/admin/dashboard.jsp`, `web/WEB-INF/views/admin/reports.jsp`.

---

### MODULE 09: CHĂM SÓC KHÁCH HÀNG, TÍCH ĐIỂM & HỒ SƠ SỨC KHỎE (MOD-CRM)

#### 1. Mục đích & Vai trò
Module hỗ trợ xây dựng mối quan hệ lâu dài với khách hàng và bệnh nhân quen thuộc của nhà thuốc. Quản lý thông tin tiền sử dị ứng, hỗ trợ nhắc lịch uống thuốc hoặc mua lại thuốc định kỳ đối với các bệnh mãn tính (huyết áp, tim mạch, tiểu đường).

#### 2. Danh sách Chức năng Chi tiết
* **CRM-01 (Quản lý Hồ sơ Khách hàng - Customer Profiles):**
  - Lưu trữ thông tin khách hàng: họ tên, số điện thoại, ngày sinh, giới tính, địa chỉ, lịch sử mua thuốc.
  - Tìm kiếm nhanh khách hàng tại quầy POS qua số điện thoại để gắn vào hóa đơn.
* **CRM-02 (Chương trình Khách hàng Thân thiết & Tích điểm - Loyalty Points - UC20):**
  - Tích điểm tự động dựa trên giá trị hóa đơn bán lẻ (ví dụ: 100.000 VNĐ = 1 điểm).
  - Sử dụng điểm tích lũy để chiết khấu trừ tiền trực tiếp trên đơn mua tiếp theo.
  - **Quy tắc tuân thủ:** Không áp dụng đổi điểm giảm giá cho các mặt hàng thuốc kê đơn (Rx) theo quy định cấm khuyến mại thuốc của Bộ Y Tế.
* **CRM-03 (Quản lý Hồ sơ Sức khỏe & Dị ứng Thuốc - Patient Health Profiles - UC18):**
  - Ghi nhận thông tin nhóm máu, tiền sử dị ứng thuốc (ví dụ: dị ứng Penicillin, dị ứng Aspirin).
  - Lưu thông tin bệnh lý nền (Tiểu đường type 2, Tăng huyết áp, Suy thận).
  - Cảnh báo tức thì cho Dược sĩ quầy nếu đơn thuốc đang bán có chứa hoạt chất mà khách hàng có tiền sử dị ứng.
* **CRM-04 (Nhắc lịch Mua lại Thuốc định kỳ - Refill Reminders):**
  - Hỗ trợ Dược sĩ lọc danh sách khách hàng điều trị bệnh mãn tính sắp hết thuốc theo liều ngày kê đơn để chủ động gọi điện hoặc gửi tin nhắn chăm sóc.

#### 3. Quy tắc Nghiệp vụ & Ràng buộc Kỹ thuật
* **Bảo vệ Dữ liệu Cá nhân & Y tế:** Tuân thủ Nghị định 13/2023/NĐ-CP về bảo vệ dữ liệu cá nhân. Hồ sơ bệnh án và dị ứng của khách hàng chỉ được phép hiển thị cho Dược sĩ có thẩm quyền chuyên môn; nghiêm cấm trích xuất dữ liệu bệnh nhân vì mục đích thương mại trái phép.

#### 4. Ánh xạ Kỹ thuật & CSDL
* **Bảng dữ liệu:** `customer_profiles`, `sale_transactions`, `prescriptions`.
* **Controllers:** `ProfileServlet.java`, `PosServlet.java` (hỗ trợ tra cứu customer qua số điện thoại).
* **DAOs:** `CustomerProfileDAO.java`, `PosDAO.java`.
* **JSP Views:** `web/WEB-INF/views/customer/profile.jsp`, form tra cứu khách hàng trong `web/WEB-INF/views/pos/dashboard.jsp`.

---

### MODULE 10: MỞ RỘNG TUÂN THỦ GPP, LIÊN THÔNG DƯỢC & AI (MOD-EXT)

#### 1. Mục đích & Vai trò
Module định hướng phát triển trong tương lai (Roadmap Phase 2 / Future Release) nhằm hoàn thiện 100% các tiêu chuẩn khắt khe nhất của Bộ Y Tế, liên thông cơ sở dữ liệu Dược Quốc gia và ứng dụng trí tuệ nhân tạo (Google Gemini AI) hỗ trợ Dược sĩ chuyên môn.

#### 2. Danh sách Chức năng Chi tiết
* **EXT-01 (Đồng bộ Dữ liệu với Cổng Dược Quốc gia - DAV Sync - UC32):**
  - Tích hợp chuẩn API của Cục Quản lý Dược (DAV) — Bộ Y Tế theo Thông tư 02/2018/TT-BYT.
  - Tự động liên thông hóa đơn xuất bán lẻ và phiếu nhập kho lên hệ thống Cơ sở dữ liệu Dược Quốc gia.
  - Quản lý nhật ký truyền dữ liệu, mã phản hồi đồng bộ và cơ chế gửi lại khi đường truyền mạng lỗi.
* **EXT-02 (Cảnh báo Tương tác Thuốc bằng Trí tuệ Nhân tạo - AI Drug Interactions - UC31):**
  - Tích hợp Google Gemini API phân tích thành phần hoạt chất của các thuốc trong cùng một đơn bán hàng.
  - Đưa ra cảnh báo mức độ tương tác: Nghiêm trọng (Chống chỉ định phối hợp), Trung bình (Thận trọng, cần theo dõi), Nhẹ.
  - Hỗ trợ Dược sĩ tư vấn cho bệnh nhân cách uống thuốc giãn cách thời gian để tránh tác dụng phụ.
* **EXT-03 (Dự báo Nhu cầu Mua sắm Dược phẩm AI - AI Sales Forecasting - UC17):**
  - Ứng dụng Gemini AI phân tích dữ liệu lịch sử bán hàng theo mùa (dịch cảm cúm, sốt xuất huyết, viêm đường hô hấp theo thời tiết).
  - Tự động đưa ra gợi ý số lượng đặt mua PO cho từng mặt hàng nhằm tránh đứt gãy nguồn cung hoặc tồn dư vốn quá mức.
* **EXT-04 (Quản lý Ca Bán hàng & Bàn giao Két tiền - Cash Handover & Shifts - UC30):**
  - Mở ca đầu ngày với số tiền mặt lẻ ban đầu (Opening Float).
  - Chốt ca cuối ngày: đếm tiền mặt thực tế trong két, so sánh với doanh thu tiền mặt trên hệ thống, lập biên bản bàn giao ca có chữ ký xác nhận của hai nhân viên.
* **EXT-05 (Chính sách Đổi trả & Hoàn tiền theo chuẩn GPP - Returns & Refunds - UC29):**
  - Quy trình tiếp nhận đổi trả thuốc trong vòng 24-48 giờ có hóa đơn gốc.
  - Kiểm tra chất lượng thuốc trước khi nhập hoàn kho; tuyệt đối không chấp nhận đổi trả đối với thuốc bảo quản lạnh hoặc thuốc dạng lỏng đã mở nắp.
* **EXT-06 (Quản lý Đơn vị Quy đổi Nâng cao - Unit Conversions - UC27):**
  - Cấu hình hệ số quy đổi linh hoạt đa cấp: 1 Thùng = 50 Hộp, 1 Hộp = 10 Vỉ, 1 Vỉ = 10 Viên.
  - Bán lẻ theo vỉ hoặc viên lẻ, hệ thống tự động quy đổi về đơn vị cơ sở để trừ tồn kho chính xác.

---

## 4. MA TRẬN PHÂN QUYỀN TRUY CẬP MODULE (MODULE ACCESS CONTROL MATRIX - RBAC)

Hệ thống PharmaFlow phân quyền nghiêm ngặt theo 4 vai trò người dùng chuẩn mực:

| Mã Module | Tên Module | Chủ Nhà thuốc (`CHU_QUAN_QUAN_TRI`) | Dược sĩ Quầy (`NHAN_VIEN`) | Nhân viên Giao hàng (`NHAN_VIEN_GIAO_HANG`) | Khách hàng (`KHACH_HANG`) |
|:---|:---|:---:|:---:|:---:|:---:|
| **MOD-SYS** | Quản trị Hệ thống & Phân quyền | **Toàn quyền** (CRUD nhân viên) | Đổi mật khẩu cá nhân | Đổi mật khẩu cá nhân | Quản lý hồ sơ cá nhân |
| **MOD-CAT** | Quản lý Danh mục Dược phẩm & NCC | **Toàn quyền** (CRUD thuốc, NCC) | Xem thông tin thuốc | ❌ Không có quyền | Xem thuốc hiển thị |
| **MOD-PUR** | Mua hàng & Nhập kho theo Lô | **Toàn quyền** (Tạo, Duyệt PO, Nhập) | Nhập hàng theo phân công | ❌ Không có quyền | ❌ Không có quyền |
| **MOD-INV** | Quản lý Kho Dược & Cảnh báo FEFO | **Toàn quyền** (Cảnh báo, Đ/chỉnh, Kiểm kê) | Xem tồn kho, Nhận cảnh báo | ❌ Không có quyền | ❌ Không có quyền |
| **MOD-POS** | Quản lý Bán lẻ tại Quầy & POS | Xem lịch sử, Báo cáo POS | **Toàn quyền Bán lẻ POS** | ❌ Không có quyền | ❌ Không có quyền |
| **MOD-ECO** | Cửa hàng Online & Đặt hàng E-Com | Xem đơn hàng toàn hệ thống | ❌ Không có quyền | ❌ Không có quyền | **Toàn quyền Mua sắm Online** |
| **MOD-FUL** | Đóng gói Đơn & Điều phối Giao hàng | Giám sát, Điều phối đơn | **Đóng gói đơn hàng** | **Tiếp nhận & Giao đơn hàng** | Theo dõi trạng thái đơn |
| **MOD-REP** | Báo cáo Thống kê & Phân tích | **Toàn quyền Báo cáo** | ❌ Không có quyền | ❌ Không có quyền | ❌ Không có quyền |
| **MOD-CRM** | Chăm sóc Khách hàng & Tích điểm | Cấu hình tích điểm, Xem KH | Tra cứu & Ghi nhận KH tại quầy | ❌ Không có quyền | Xem điểm tích lũy của mình |
| **MOD-EXT** | Tuân thủ GPP, Liên thông & AI | Cấu hình API, Xem dự báo AI | Xem cảnh báo DDI tại quầy | ❌ Không có quyền | ❌ Không có quyền |

*Ghi chú ký hiệu:*
- **Toàn quyền:** Cho phép Tạo mới, Xem, Sửa, Xóa, Phê duyệt (Full Control).
- **Quyền hạn chế:** Chỉ được thực hiện các thao tác tác nghiệp nghiệp vụ được phân công cụ thể.
- **❌ Không có quyền:** Bị chặn hoàn toàn từ tầng URL Filter / Controller, nếu cố tình truy cập sẽ bị chuyển hướng sang trang báo lỗi 403 Forbidden.

---

## 5. SƠ ĐỒ LUỒNG TÍCH HỢP & DÒNG DỮ LIỆU GIỮA CÁC MODULE (MODULE INTER-CONNECTIVITY)

Sơ đồ dưới đây minh họa dòng chảy dữ liệu khép kín giữa các module chức năng trong hệ thống PharmaFlow:

```
┌────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                       CHUỖI GIÁ TRỊ VẬN HÀNH PHARMAFLOW                                │
└───────────────────────────────────────────────────┬────────────────────────────────────────────────────┘
                                                    │
                ┌───────────────────────────────────┴───────────────────────────────────┐
                ▼                                                                       ▼
   ┌─────────────────────────┐                                             ┌─────────────────────────┐
   │       MOD-CAT           │ ──(Đồng bộ danh mục, giá, quy cách)─────────▶│       MOD-ECO           │
   │  Danh mục Thuốc & NCC   │                                             │   Cửa hàng Trực tuyến   │
   └────────────┬────────────┘                                             └────────────┬────────────┘
                │                                                                       │ (Đặt hàng & Giữ kho)
                │ (Cung cấp Master Data)                                                ▼
                ▼                                                          ┌─────────────────────────┐
   ┌─────────────────────────┐                                             │       MOD-INV           │
   │       MOD-PUR           │ ──(Nhập thuốc theo Lô & HSD)───────────────▶│    Kho Dược & FEFO      │
   │  Mua hàng & Nhập kho    │                                             │   3-Tier Stock & Alerts │
   └─────────────────────────┘                                             └────────────┬────────────┘
                                                                                        ▲
                                                                                        │ (Trừ kho theo FEFO)
                                                                                        │
                ┌───────────────────────────────────────────────────────────────────────┴────────────┐
                ▼                                                                                    ▼
   ┌─────────────────────────┐                                                          ┌─────────────────────────┐
   │       MOD-FUL           │◀──(Chuyển đơn online đã đóng gói)────────────────────────│       MOD-POS           │
   │   Đóng gói & Giao hàng  │                                                          │   Bán lẻ quầy & Đơn Rx  │
   └────────────┬────────────┘                                                          └────────────┬────────────┘
                │                                                                                    │
                │ (Giao thành công / Hoàn đơn)                                                       │ (Hóa đơn, doanh thu)
                ▼                                                                                    ▼
   ┌───────────────────────────────────────────────────────────────────────────────────────────────────────┐
   │                                              MOD-REP                                                  │
   │                                 Báo cáo Doanh thu, Lợi nhuận & Tồn kho                                │
   └───────────────────────────────────────────────────┬───────────────────────────────────────────────────┘
                                                       │
                                                       ▼
                                     ┌───────────────────────────────────┐
                                     │        BAN QUẢN TRỊ / CHỦ TIỆM    │
                                     │   Ra quyết định bổ sung nguồn hàng│
                                     └───────────────────────────────────┘
```

### Giải thích Luồng Dữ liệu Chính:
1. **Luồng Khởi tạo Hàng hóa:** `MOD-CAT` khai báo danh mục sản phẩm và nhà cung cấp → `MOD-PUR` lập PO mua hàng và thực hiện nhập kho `Goods Receipt` → Tự động đẩy lô vào `MOD-INV` với các thông tin Batch, Expiry, Cost Price.
2. **Luồng Bán lẻ Trực tiếp:** Dược sĩ tại quầy thao tác trên `MOD-POS` → Hệ thống truy vấn tồn kho khả dụng từ `MOD-INV` → Áp dụng thuật toán FEFO tự động nhặt lô còn hạn gần nhất → Trừ kho thực tế tức thì → Ghi nhận giao dịch và biên lai.
3. **Luồng Bán hàng Trực tuyến Đa kênh:** Khách hàng duyệt sản phẩm trên `MOD-ECO` → Đặt hàng thành công → `MOD-INV` kích hoạt cơ chế `Reservation`, khóa số lượng tương ứng để bảo vệ hàng → `MOD-FUL` tiếp nhận đóng gói → Shipper nhận hàng đi giao mới chính thức trừ kho vật lý → Nếu giao thất bại, `MOD-INV` tự động nhả kho hoàn lại số lượng khả dụng.
4. **Luồng Phân tích & Tối ưu:** Toàn bộ giao dịch từ `MOD-POS`, `MOD-ECO`, `MOD-PUR`, `MOD-INV` đều tự động đổ về `MOD-REP` để tính toán doanh số, lợi nhuận gộp, hàng cận date và gợi ý kế hoạch nhập hàng chu kỳ tiếp theo.

---

## 6. TỔNG KẾT & LỘ TRÌNH HOÀN THIỆN

### 6.1. Đánh giá Mức độ Hoàn thiện Hệ thống v1.0
* **8 Module Nền tảng (MOD-01 đến MOD-08):** Đã được xây dựng hoàn chỉnh, kiểm thử đồng bộ từ Database MySQL, tầng DAO JDBC, tầng Controller Servlet đến tầng View JSP, sẵn sàng phục vụ toàn diện cho hoạt động của một nhà thuốc tư nhân độc lập.
* **Module Chăm sóc Khách hàng (MOD-09):** Đã hoàn thiện phần lớn hạ tầng CSDL và hồ sơ khách hàng; sẵn sàng kết nối mở rộng chức năng tích điểm nâng cao.
* **Module Mở rộng & AI (MOD-10):** Đã hoàn thành phân tích kiến trúc, xác lập sẵn các trường dữ liệu và sơ đồ luồng; sẵn sàng tích hợp các API bên ngoài (Gemini API, DAV Portal) trong giai đoạn nâng cấp tiếp theo.

### 6.2. Giá trị Nghiệp vụ Mang lại
1. **Triệt tiêu Thất thoát do Hết hạn:** Quản lý thuốc theo từng lô và hạn sử dụng kết hợp FEFO giúp giảm thiểu tới 90% nguy cơ thuốc quá hạn nằm chết trên kệ.
2. **Tối ưu Vận hành Đa kênh:** Cơ chế giữ kho (Inventory Reservation) xóa bỏ hoàn toàn tình trạng bán trùng, đè hàng giữa kênh bán trực tiếp tại quầy và online.
3. **Tuân thủ Chuẩn mực GPP:** Kiểm soát chặt chẽ đơn thuốc kê đơn (Rx), lưu trữ đầy đủ thông tin bác sĩ và lịch sử biến động kho theo quy định của Bộ Y Tế.

---

> **Kết luận:** Tài liệu `MODULE_LIST.md` đóng vai trò là chuẩn mực tham chiếu danh mục phân hệ cho toàn bộ dự án PharmaFlow, làm cơ sở để phân chia công việc, viết tài liệu kiểm thử (Test Cases), xây dựng hướng dẫn sử dụng (User Manual) và báo cáo bảo vệ dự án.
