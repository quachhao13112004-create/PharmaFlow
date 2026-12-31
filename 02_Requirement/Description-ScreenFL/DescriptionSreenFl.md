# ĐẶC TẢ CHI TIẾT LUỒNG HOẠT ĐỘNG & CHỨC NĂNG SCREEN FLOW
## DỰ ÁN: PHARMAFLOW — HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (Smart Inventory & Sales Management System for Private Pharmacies)

---

| **MÃ TÀI LIỆU** | **ISP392-IS2005-G3-REQ-SF-DESC-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 — Information Systems Project (Dự án Phát triển Hệ thống Thông tin) |
| **LỚP / HỌC KỲ** | IS2005 — Học kỳ Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 14/10/2026 |
| **PHIÊN BẢN (VERSION)** | v1.0 |
| **TỆP THIẾT KẾ GỐC** | [pharma.drawio](file:///e:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio) (Trang diagram: `Screen Flow`) |
| **TÀI LIỆU THAM CHIẾU** | `02_Requirement/PharmaFlow_Complete_Guide_FINAL.md`<br/>`02_Requirement/ISP392_IS2005_G3_PharmaFlow_ScreenFlow_Specification.md`<br/>`02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md` |
| **MÃ NGUỒN THỰC THI** | [05_Development/Pharma_Flow-main](file:///e:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main) |

---

## MỤC LỤC
1. [TỔNG QUAN VỀ SƠ ĐỒ SCREEN FLOW](#1-tổng-quan-về-sơ-đồ-screen-flow)
   - 1.1. Mục tiêu và Ý nghĩa của Screen Flow
   - 1.2. Phân loại Quyền Truy cập và Ký hiệu Màu sắc (Screen Permission by Color)
   - 1.3. Tổng quan Sơ đồ Chuyển giao diện (High-Level Screen Flow Diagram)
2. [DANH MỤC MÀN HÌNH VÀ ÁNH XẠ KỸ THUẬT (SCREEN INVENTORY & TECHNICAL MAPPING)](#2-danh-mục-màn-hình-và-ánh-xạ-kỹ-thuật)
3. [MÔ TẢ CHI TIẾT LUỒNG HOẠT ĐỘNG & CHỨC NĂNG THEO TỪNG PHÂN HỆ](#3-mô-tả-chi-tiết-luồng-hoạt-động--chức-năng-theo-từng-phân-hệ)
   - 3.1. Phân hệ Xác thực & Điều hướng Chung (Authentication & Role Dispatch Layer)
   - 3.2. Phân hệ Cổng Khách hàng Trực tuyến (Customer Web Portal Flow)
   - 3.3. Phân hệ Bán lẻ tại Quầy & Quản lý Đơn bán (Staff POS Sales Flow)
   - 3.4. Phân hệ Xử lý Đơn hàng Trực tuyến (Staff Online Order Fulfillment Flow)
   - 3.5. Phân hệ Quản lý Kho Dược & Kiểm soát Lô Hàng (Staff Inventory Management Flow)
   - 3.6. Phân hệ Quản trị & Điều hành Hệ thống (Admin Management Flow)
4. [MA TRẬN CHUYỂN DỊCH MÀN HÌNH & SỰ KIỆN KÍCH HOẠT (TRANSITION MATRIX)](#4-ma-trận-chuyển-dịch-màn-hình--sự-kiện-kích-hoạt)
5. [CÁC QUY TẮC NGHIỆP VỤ CỐT LÕI RÀNG BUỘC TRÊN MÀN HÌNH (BUSINESS RULES ENFORCEMENT)](#5-các-quy-tắc-nghiệp-vụ-cốt-lõi-ràng-buộc-trên-màn-hình)

---

## 1. TỔNG QUAN VỀ SƠ ĐỒ SCREEN FLOW

### 1.1. Mục tiêu và Ý nghĩa của Screen Flow
Sơ đồ **Screen Flow** trong tệp thiết kế `03_Design/pharma.drawio` mô tả toàn bộ cấu trúc định tuyến giao diện người dùng, trình tự chuyển màn hình (UI navigation), quyền truy cập theo vai trò (RBAC) và sự tương tác giữa các tác nhân người dùng với các chức năng nghiệp vụ của hệ thống **PharmaFlow**.

Hệ thống được thiết kế theo mô hình Web MVC chuẩn Java (Servlet + JSP + DAO + MSSQL), kết nối chặt chẽ giữa 3 phân hệ người dùng chính:
1. **Khách hàng (Customer):** Mua sắm thuốc trực tuyến, tìm kiếm danh mục, theo dõi đơn hàng và hồ sơ sức khỏe.
2. **Nhân viên / Dược sĩ quầy (Staff / Pharmacist):** Bán lẻ tại quầy (POS), kiểm tra đơn thuốc kê đơn (Rx), kiểm soát lô theo FEFO, đóng gói đơn online và kiểm soát vận hành kho hàng ngày.
3. **Chủ nhà thuốc / Quản trị viên (Admin / Owner):** Quản trị danh mục thuốc, nhà cung cấp, phân quyền nhân sự, phê duyệt mua hàng, cấu hình cảnh báo kho và theo dõi báo cáo doanh thu, giá vốn.

---

### 1.2. Phân loại Quyền Truy cập và Ký hiệu Màu sắc (Screen Permission by Color)
Theo bảng quy ước chú giải trực tiếp trong tệp [pharma.drawio](file:///e:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio) (trang `Screen Flow`, ký hiệu `Screen Permission Symbol (by colors)`), các màn hình được phân loại rõ ràng qua mã màu:

| Ký hiệu màu | Mã màu HEX | Nhóm vai trò (Role) | Mô tả phạm vi truy cập | Các màn hình tiêu biểu |
| :---: | :---: | :--- | :--- | :--- |
| **Hồng nhạt** | `#f8cecc` | **All roles** (Tất cả vai trò / Khách) | Màn hình công khai, xác thực ban đầu, không phân biệt quyền | `Login`, `Register Account` |
| **Xanh lá nhạt** | `#d5e8d4` | **Customer** (Khách hàng) | Cổng thông tin mua sắm trực tuyến, tra cứu và đặt hàng | `Home page`, `Product Catalog`, `Product Details`, `Shopping Cart`, `Checkout`, `Order Success`, `My Order`, `Order Details`, `Customer Profile` |
| **Xanh dương nhạt** | `#dae8fc` | **Staff** (Nhân viên / Dược sĩ) | Không gian làm việc tại quầy thuốc, xử lý xuất nhập kho, bán hàng POS | `Staff Dashboard`, `POS Main`, `Prescription Validation`, `Batch Selection`, `Confirm Sale`, `Receipt`, `Sale Transactions`, `Transaction Detail`, `Online Order List`, `Process Online Order`, `Pick Products`, `Dispatch Confirmation`, `Inventory List`, `Inventory History`, `Inventory Alert`, `Stocktake List`, `Stocktake Details`, `Inventory Adjustment`, `Receive Stock`, `Product Inventory Detail`, `Batch Detail` |
| **Cam nhạt** | `#ffe6cc` | **Admin** (Chủ nhà thuốc / Quản trị) | Khu vực điều hành quản trị cấp cao, cấu hình tham số, giám sát kinh doanh | `Admin Dashboard`, `Staff Account List`, `Staff Account Form`, `Product List`, `Product Form`, `Category List`, `Category Form`, `Supplier List`, `Supplier Form`, `Sales Overview`, `Online Order Overview`, `Inventory Alert Setting` |

---

### 1.3. Tổng quan Sơ đồ Chuyển giao diện (High-Level Screen Flow Diagram)

Dưới đây là sơ đồ Mermaid tái hiện 100% cấu trúc liên kết và luồng chuyển màn hình từ sơ đồ [pharma.drawio](file:///e:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio):

```mermaid
graph TD
    %% Định nghĩa Style
    classDef allRole fill:#f8cecc,stroke:#b85450,stroke-width:2px;
    classDef custRole fill:#d5e8d4,stroke:#82b366,stroke-width:2px;
    classDef staffRole fill:#dae8fc,stroke:#6c8ebf,stroke-width:2px;
    classDef adminRole fill:#ffe6cc,stroke:#d79b00,stroke-width:2px;

    %% Phân hệ Xác thực
    RegAccount["Register Account"]:::allRole --> Login["Login"]:::allRole
    Login -->|"Customer Login"| HomePage["Home page"]:::custRole
    Login -->|"Staff Login"| StaffDash["Staff Dashboard"]:::staffRole
    Login -->|"Admin Login"| AdminDash["Admin Dashboard"]:::adminRole

    %% Phân hệ Khách hàng
    HomePage --> CustProfile["Customer Profile"]:::custRole
    HomePage --> ProdCatalog["Product Catalog"]:::custRole
    HomePage --> Cart["Shopping Cart"]:::custRole
    HomePage --> MyOrder["My Order"]:::custRole

    ProdCatalog --> ProdDetails["Product Details"]:::custRole
    Cart --> Checkout["Checkout"]:::custRole
    Checkout --> OrderSuccess["Order Success"]:::custRole
    OrderSuccess --> OrderDetails["Order Details"]:::custRole
    MyOrder --> OrderDetails

    %% Phân hệ Nhân viên - POS
    StaffDash --> POSMain["POS Main"]:::staffRole
    POSMain --> RxVal["Prescription Validation"]:::staffRole
    POSMain --> BatchSel["Batch Selection"]:::staffRole
    RxVal --> BatchSel
    BatchSel --> ConfirmSale["Confirm Sale"]:::staffRole
    ConfirmSale --> Receipt["Receipt"]:::staffRole

    %% Phân hệ Nhân viên - Giao dịch bán lẻ
    StaffDash --> SaleTrans["Sale Transactions"]:::staffRole
    SaleTrans --> TransDetail["Transaction Detail"]:::staffRole
    TransDetail --> Receipt

    %% Phân hệ Nhân viên - Đơn hàng Online
    StaffDash --> OnlineOrderList["Online Order List"]:::staffRole
    OnlineOrderList --> ProcessOrder["Process Online Order"]:::staffRole
    ProcessOrder --> PickProd["Pick Products"]:::staffRole
    ProcessOrder --> DispatchConf["Dispatch Confirmation"]:::staffRole

    %% Phân hệ Nhân viên - Quản lý Kho & Lô
    StaffDash --> InvList["Inventory List"]:::staffRole
    InvList --> InvHist["Inventory History"]:::staffRole
    InvList --> InvAlert["Inventory Alert"]:::staffRole
    InvList --> StocktakeList["Stocktake List"]:::staffRole
    StocktakeList --> StocktakeDetail["Stocktake Details"]:::staffRole
    InvList --> InvAdj["Inventory Adjustment"]:::staffRole
    InvList --> RecvStock["Receive Stock"]:::staffRole
    InvList --> ProdInvDetail["Product Inventory Detail"]:::staffRole
    ProdInvDetail --> BatchDetail["Batch Detail"]:::staffRole

    %% Phân hệ Quản trị (Admin)
    AdminDash --> StaffAccList["Staff Account List"]:::adminRole
    StaffAccList --> StaffAccForm["Staff Account Form"]:::adminRole

    AdminDash --> SupList["Supplier List"]:::adminRole
    SupList --> SupForm["Supplier Form"]:::adminRole

    AdminDash --> CatList["Category List"]:::adminRole
    CatList --> CatForm["Category Form"]:::adminRole

    AdminDash --> SalesOver["Sales Overview"]:::adminRole
    SalesOver --> TransDetail

    AdminDash --> OnlineOver["Online Order Overview"]:::adminRole
    AdminDash --> InvAlertSet["Inventory Alert Setting"]:::adminRole

    AdminDash --> ProdList["Product List"]:::adminRole
    ProdList --> ProdForm["Product Form"]:::adminRole
```

---

## 2. DANH MỤC MÀN HÌNH VÀ ÁNH XẠ KỸ THUẬT

Toàn bộ các màn hình trong sơ đồ Screen Flow được ánh xạ trực tiếp đến các file mã nguồn JSP trong thư mục `05_Development/Pharma_Flow-main/web/WEB-INF/views` và các Controller Servlet đảm nhiệm trong gói `controller`:

| STT | Tên màn hình trên Screen Flow | Mã định danh chuẩn | File JSP giao diện trong Project | Controller / Servlet xử lý | Vai trò truy cập | Use Case ánh xạ |
| :---: | :--- | :--- | :--- | :--- | :---: | :---: |
| **I** | **PHÂN HỆ XÁC THỰC (AUTH)** | | | | | |
| 1 | `Login` | `SCR_AUTH_LOGIN` | `views/auth/login.jsp` | `AuthenController.java` (`/auth/login`) | All roles | UC02 |
| 2 | `Register Account` | `SCR_AUTH_REGISTER` | `views/auth/register.jsp` | `AuthenController.java` (`/auth/register`) | All roles / Khách | UC01 |
| **II** | **PHÂN HỆ KHÁCH HÀNG (CUSTOMER PORTAL)** | | | | | |
| 3 | `Home page` | `SCR_CUST_HOME` | `views/home.jsp` | `HomeServlet.java` (`/home`) | All roles / Customer | UC04 |
| 4 | `Product Catalog` | `SCR_CUST_CATALOG` | `views/products.jsp` | `ProductServlet.java` (`/products`) | Customer | UC04 |
| 5 | `Product Details` | `SCR_CUST_PROD_DETAIL`| `views/product-detail.jsp` | `ProductServlet.java` (`/product-detail`) | Customer | UC05 |
| 6 | `Shopping Cart` | `SCR_CUST_CART` | `views/customer/cart.jsp` | `CartServlet.java` (`/cart`) | Customer | UC06 |
| 7 | `Checkout` | `SCR_CUST_CHECKOUT` | `views/customer/checkout.jsp` | `CartServlet.java` (`/checkout`) | Customer | UC07, UC29 |
| 8 | `Order Success` | `SCR_CUST_ORDER_OK` | `views/customer/order-success.jsp` | `CartServlet.java` (`/checkout/success`) | Customer | UC07 |
| 9 | `My Order` | `SCR_CUST_ORDER_LIST` | `views/customer/order-list.jsp` | `OnlineOrderServlet.java` (`/customer/orders`) | Customer | UC08, UC10 |
| 10 | `Order Details` | `SCR_CUST_ORDER_DETAIL`| `views/customer/order-detail.jsp` | `OnlineOrderServlet.java` (`/customer/orders/detail`) | Customer | UC08, UC09 |
| 11 | `Customer Profile` | `SCR_CUST_PROFILE` | `views/customer/profile.jsp` | `ProfileServlet.java` (`/customer/profile`) | Customer | UC03 |
| **III** | **PHÂN HỆ BÁN HÀNG TẠI QUẦY (STAFF POS)** | | | | | |
| 12 | `Staff Dashboard` | `SCR_STAFF_DASHBOARD` | `views/staff/dashboard.jsp` | `StaffServlet.java` (`/staff/dashboard`) | Staff | UC31 |
| 13 | `POS Main` | `SCR_POS_MAIN` | `views/pos/dashboard.jsp` | `PosServlet.java` (`/pos`) | Staff | UC11 |
| 14 | `Prescription Validation` | `MODAL_POS_RX_VALIDATE`| `views/pos/prescription-modal.jsp` | `PosServlet.java` (`/pos/validate-rx`) | Staff | UC12 |
| 15 | `Batch Selection` | `MODAL_POS_FEFO_SELECT`| `views/pos/batch-modal.jsp` | `PosServlet.java` (`/pos/batches`) | Staff | UC11, UC17 |
| 16 | `Confirm Sale` | `MODAL_POS_CONFIRM` | `views/pos/confirm-modal.jsp` | `PosServlet.java` (`/pos/confirm`) | Staff | UC11 |
| 17 | `Receipt` | `SCR_POS_RECEIPT` | `views/pos/pos-receipt.jsp` | `PosServlet.java` (`/pos/receipt`) | Staff / Admin | UC11, UC13 |
| 18 | `Sale Transactions` | `SCR_POS_TRANS_LIST` | `views/pos/pos-history.jsp` | `PosServlet.java` (`/pos/history`) | Staff | UC13 |
| 19 | `Transaction Detail` | `SCR_POS_TRANS_DETAIL` | `views/pos/pos-detail.jsp` | `PosServlet.java` (`/pos/detail`) | Staff / Admin | UC13, UC27 |
| **IV** | **PHÂN HỆ XỬ LÝ ĐƠN ONLINE (STAFF FULFILLMENT)** | | | | | |
| 20 | `Online Order List` | `SCR_STAFF_ORDER_LIST` | `views/staff/online-order-list.jsp` | `OnlineFulfillmentServlet.java` (`/staff/online-orders`) | Staff | UC14 |
| 21 | `Process Online Order` | `SCR_STAFF_ORDER_PROC` | `views/staff/online-order-detail.jsp` | `OnlineFulfillmentServlet.java` (`/staff/online-orders/detail`)| Staff | UC14 |
| 22 | `Pick Products` | `MODAL_PICK_FEFO` | `views/staff/pick-modal.jsp` | `OnlineFulfillmentServlet.java` (`/staff/online-orders/pick`)| Staff | UC14, UC17 |
| 23 | `Dispatch Confirmation` | `MODAL_DISPATCH_CONF` | `views/staff/dispatch-modal.jsp` | `OnlineFulfillmentServlet.java` (`/staff/online-orders/dispatch`)| Staff | UC14 |
| **V** | **PHÂN HỆ QUẢN LÝ KHO DƯỢC (STAFF INVENTORY)** | | | | | |
| 24 | `Inventory List` | `SCR_INV_LIST` | `views/admin/inventory-list.jsp` | `InventoryServlet.java` (`/staff/inventory`) | Staff / Admin | UC15 |
| 25 | `Product Inventory Detail`| `SCR_INV_PROD_DETAIL`| `views/admin/inventory-product.jsp`| `InventoryServlet.java` (`/staff/inventory/product`) | Staff / Admin | UC15 |
| 26 | `Batch Detail` | `SCR_INV_BATCH_DETAIL` | `views/admin/inventory-batch.jsp` | `InventoryServlet.java` (`/staff/inventory/batch`) | Staff / Admin | UC17 |
| 27 | `Receive Stock` | `SCR_GOODS_RECEIPT_FORM`| `views/admin/goods-receipt-form.jsp`| `GoodsReceiptServlet.java` (`/staff/goods-receipts/create`)| Staff / Admin | UC16 |
| 28 | `Inventory History` | `SCR_INV_HISTORY` | `views/admin/inventory-history.jsp`| `InventoryServlet.java` (`/staff/inventory/history`) | Staff / Admin | UC20 |
| 29 | `Inventory Alert` | `SCR_INV_ALERTS` | `views/admin/inventory-alerts.jsp` | `InventoryAlertServlet.java` (`/staff/inventory-alerts`)| Staff / Admin | UC21 |
| 30 | `Inventory Adjustment` | `SCR_INV_ADJUST_FORM` | `views/admin/inventory-adjustment-form.jsp`| `InventoryAdjustmentServlet.java` (`/staff/inventory-adjustments`)| Staff / Admin | UC18 |
| 31 | `Stocktake List` | `SCR_STOCKTAKE_LIST` | `views/admin/stocktake-list.jsp` | `StocktakeServlet.java` (`/staff/stocktakes`) | Staff / Admin | UC19 |
| 32 | `Stocktake Details` | `SCR_STOCKTAKE_DETAIL`| `views/admin/stocktake-detail.jsp` | `StocktakeServlet.java` (`/staff/stocktakes/detail`) | Staff / Admin | UC19 |
| **VI** | **PHÂN HỆ QUẢN TRỊ VIÊN (ADMIN CONSOLE)** | | | | | |
| 33 | `Admin Dashboard` | `SCR_ADM_DASHBOARD` | `views/admin/dashboard.jsp` | `AdminServlet.java` (`/admin/dashboard`) | Admin | UC31, UC33 |
| 34 | `Staff Account List` | `SCR_ADM_STAFF_LIST` | `views/admin/staff-account-list.jsp`| `StaffAccountServlet.java` (`/admin/staff-accounts`) | Admin | UC22 |
| 35 | `Staff Account Form` | `SCR_ADM_STAFF_FORM` | `views/admin/staff-account-form.jsp`| `StaffAccountServlet.java` (`/admin/staff-accounts/form`) | Admin | UC22 |
| 36 | `Product List` | `SCR_ADM_PROD_LIST` | `views/admin/product-list.jsp` | `AdminServlet.java` (`/admin/products`) | Admin | UC23 |
| 37 | `Product Form` | `SCR_ADM_PROD_FORM` | `views/admin/product-form.jsp` | `AdminServlet.java` (`/admin/products/form`) | Admin | UC23 |
| 38 | `Category List` | `SCR_ADM_CAT_LIST` | `views/admin/category-list.jsp` | `AdminServlet.java` (`/admin/categories`) | Admin | UC24 |
| 39 | `Category Form` | `SCR_ADM_CAT_FORM` | `views/admin/category-form.jsp` | `AdminServlet.java` (`/admin/categories/form`) | Admin | UC24 |
| 40 | `Supplier List` | `SCR_ADM_SUP_LIST` | `views/admin/supplier-list.jsp` | `AdminServlet.java` (`/admin/suppliers`) | Admin | UC25 |
| 41 | `Supplier Form` | `SCR_ADM_SUP_FORM` | `views/admin/supplier-form.jsp` | `AdminServlet.java` (`/admin/suppliers/form`) | Admin | UC25 |
| 42 | `Sales Overview` | `SCR_ADM_SALES_OVERVIEW`| `views/admin/reports.jsp` | `ReportServlet.java` (`/admin/reports/sales`) | Admin | UC27 |
| 43 | `Online Order Overview` | `SCR_ADM_ONLINE_OVERVIEW`| `views/admin/online-order-list.jsp` | `AdminServlet.java` (`/admin/online-orders`) | Admin | UC28 |
| 44 | `Inventory Alert Setting`| `SCR_ADM_ALERT_SETTINGS`| `views/admin/inventory-alert-settings.jsp`| `InventoryAlertServlet.java` (`/admin/inventory-alert-settings`)| Admin | UC26 |

---

## 3. MÔ TẢ CHI TIẾT LUỒNG HOẠT ĐỘNG & CHỨC NĂNG THEO TỪNG PHÂN HỆ

---

### 3.1. Phân hệ Xác thực & Điều hướng Chung (Authentication & Role Dispatch Layer)

```
[Register Account] ---> [Login] ---> Phân luồng theo Role (RBAC) ---> Home page / Staff Dashboard / Admin Dashboard
```

#### 1. Màn hình: `Register Account` (Đăng ký tài khoản khách hàng)
* **Ký hiệu màu:** `#f8cecc` (All roles / Khách vãng lai).
* **Mục đích & Chức năng:**
  - Cho phép người dùng mới tạo tài khoản khách hàng trên hệ thống.
  - Thu thập thông tin cá nhân: Họ và tên, Email, Số điện thoại, Mật khẩu.
  - Kiểm tra tính duy nhất của Email và Số điện thoại trong cơ sở dữ liệu.
  - Gửi mã xác thực qua Email để hoàn tất đăng ký trước khi kích hoạt tài khoản (`status = ACTIVE`).
* **Luồng chuyển màn hình:**
  - Sau khi đăng ký thành công -> Chuyển hướng người dùng sang màn hình `Login`.

#### 2. Màn hình: `Login` (Đăng nhập tập trung)
* **Ký hiệu màu:** `#f8cecc` (All roles).
* **Mục đích & Chức năng:**
  - Điểm tiếp nhận xác thực duy nhất cho toàn bộ người dùng trong hệ thống (Khách hàng, Nhân viên bán hàng, Chủ nhà thuốc/Admin).
  - Xác thực Email/Tên đăng nhập và Mật khẩu (đã băm bằng Bcrypt).
  - Cơ chế kiểm soát bảo mật: Khóa tài khoản tạm thời 15 phút nếu nhập sai mật khẩu quá 5 lần liên tiếp.
* **Luồng điều hướng sau đăng nhập (Role Dispatching):**
  - **Nếu Role = `CUSTOMER`** -> Điều hướng sang `Home page` (Cổng mua hàng trực tuyến).
  - **Nếu Role = `STAFF`** -> Điều hướng sang `Staff Dashboard` (Khu vực vận hành bán hàng & kho của Dược sĩ/Nhân viên).
  - **Nếu Role = `ADMIN`** -> Điều hướng sang `Admin Dashboard` (Trung tâm điều hành và quản trị của Chủ nhà thuốc).

---

### 3.2. Phân hệ Cổng Khách hàng Trực tuyến (Customer Web Portal Flow)

Phân hệ phục vụ trải nghiệm mua sắm thuốc và sản phẩm chăm sóc sức khỏe trực tuyến của khách hàng.

```
                  [Customer Profile]
                         ^
                         |
[Login] ---> [Home page] ---> [Product Catalog] ---> [Product Details]
                |
                +---> [Shopping Cart] ---> [Checkout] ---> [Order Success] ---> [Order Details]
                |                                                                  ^
                +---> [My Order] --------------------------------------------------+
```

#### 1. Màn hình: `Home page` (Trang chủ cửa hàng trực tuyến)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Hiển thị banner khuyến mãi, danh mục nổi bật, thuốc OTC phổ biến, thực phẩm chức năng.
  - Thanh tìm kiếm nhanh sản phẩm theo tên, hoạt chất hoặc công dụng.
  - Menu điều hướng nhanh dẫn tới: `Product Catalog`, `Shopping Cart`, `My Order`, `Customer Profile`.
* **Luồng tương tác:**
  - Nhấp vào "Danh mục sản phẩm" -> Chuyển đến `Product Catalog`.
  - Nhấp biểu tượng giỏ hàng -> Mở `Shopping Cart`.
  - Nhấp vào "Đơn hàng của tôi" -> Mở `My Order`.
  - Nhấp vào tên tài khoản / "Hồ sơ cá nhân" -> Mở `Customer Profile`.

#### 2. Màn hình: `Product Catalog` (Danh mục thuốc & tra cứu sản phẩm)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Liệt kê toàn bộ thuốc và sản phẩm y tế đang mở bán trên kênh online.
  - Bộ lọc thông minh: Phân loại theo nhóm danh mục, thương hiệu, mức giá, dạng bào chế (Viên nén, Siro, Hỗn dịch...).
  - Hiển thị nhãn cảnh báo rõ ràng cho từng sản phẩm: Nhãn xanh `OTC` (Thuốc không kê đơn) hoặc nhãn đỏ `Rx` (Thuốc kê đơn bắt buộc có chỉ định bác sĩ).
* **Luồng chuyển tiếp:**
  - Nhấp vào thẻ sản phẩm bất kỳ -> Chuyển đến `Product Details`.

#### 3. Màn hình: `Product Details` (Chi tiết thuốc & quy cách)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Hiển thị thông tin y khoa chi tiết: Thành phần hoạt chất, hàm lượng, chỉ định, chống chỉ định, liều dùng, tác dụng phụ.
  - Chọn đơn vị đóng gói (Ví dụ: Viên, Vỉ, Hộp) với hệ số quy đổi và giá niêm yết tương ứng.
  - **Ràng buộc nghiệp vụ thuốc Rx:** Nếu sản phẩm thuộc danh mục `Rx`, hệ thống hiển thị cảnh báo "Thuốc chỉ dùng khi có chỉ định của Bác sĩ" và yêu cầu chuẩn bị đơn thuốc khi nhận hàng.
  - Nút hành động: "Thêm vào giỏ hàng" hoặc "Mua ngay".
* **Luồng chuyển tiếp:**
  - Nhấn "Thêm vào giỏ hàng" -> Cập nhật số lượng giỏ hàng -> Người dùng tiếp tục mua sắm hoặc chuyển đến `Shopping Cart`.

#### 4. Màn hình: `Shopping Cart` (Giỏ hàng của khách)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Xem danh sách các mặt hàng đã chọn, đơn vị tính, số lượng, đơn giá và tổng số tiền dự tính.
  - Cho phép tăng/giảm số lượng hoặc xóa mặt hàng.
  - Kiểm tra điều kiện tồn kho online: Hệ thống tự động kiểm tra số lượng tồn kho khả dụng (`available_quantity`). Nếu kho không đủ, hiển thị cảnh báo để khách điều chỉnh.
* **Luồng chuyển tiếp:**
  - Nhấn "Tiến hành đặt hàng" -> Chuyển sang màn hình `Checkout`.

#### 5. Màn hình: `Checkout` (Thanh toán & Xác nhận giao hàng)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Thu thập thông tin giao hàng: Họ tên người nhận, Số điện thoại nhận hàng, Địa chỉ chi tiết, Ghi chú giao hàng.
  - Lựa chọn phương thức thanh toán:
    1. **COD (Cash on Delivery):** Thanh toán tiền mặt khi Shipper giao hàng.
    2. **VNPAY Sandbox:** Cổng thanh toán trực tuyến quét mã VNPAY-QR hoặc thẻ ATM/Quốc tế.
  - **Cơ chế giữ hàng (Stock Hold):** Khi khách nhấn "Xác nhận đặt hàng", hệ thống KHÔNG trừ kho ngay mà tạo bản ghi đơn hàng với trạng thái `PENDING` và cập nhật trường `hold_quantity` trong kho để bảo lưu sản phẩm, tránh trường hợp bị quầy POS bán mất.
* **Luồng chuyển tiếp:**
  - Sau khi xác nhận đặt hàng thành công (hoặc sau khi VNPAY phản hồi thanh toán thành công `vnp_ResponseCode = '00'`) -> Chuyển sang màn hình `Order Success`.

#### 6. Màn hình: `Order Success` (Đặt hàng thành công)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Thông báo đơn hàng đã được tiếp nhận thành công vào hệ thống PharmaFlow.
  - Hiển thị Mã đơn hàng (`Order Code`), Thời gian đặt, Tổng tiền, Phương thức thanh toán và Lời nhắc chuẩn bị nhận cuộc gọi xác nhận từ Dược sĩ.
* **Luồng chuyển tiếp:**
  - Nhấp vào "Xem chi tiết đơn hàng" -> Chuyển đến `Order Details`.

#### 7. Màn hình: `My Order` (Danh sách đơn hàng của tôi)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Liệt kê toàn bộ các đơn hàng khách hàng đã từng đặt qua kênh trực tuyến.
  - Bộ lọc trạng thái đơn: `PENDING` (Chờ xử lý), `CONFIRMED` (Đã duyệt), `PREPARING` (Đang soạn hàng), `SHIPPING` (Đang giao), `COMPLETED` (Hoàn tất), `CANCELLED` (Đã hủy).
  - Cho phép khách hủy đơn nếu đơn đang ở trạng thái `PENDING` (Đơn COD). Đối với đơn VNPAY đã trả tiền, khách không được tự hủy trên giao diện mà phải gọi hotline nhà thuốc để hoàn tiền.
* **Luồng chuyển tiếp:**
  - Nhấp vào một đơn hàng bất kỳ -> Chuyển đến `Order Details`.

#### 8. Màn hình: `Order Details` (Chi tiết đơn hàng khách)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Xem chi tiết từng món thuốc trong đơn, số lượng, đơn vị, giá bán.
  - Lộ trình vận chuyển và trạng thái xử lý theo thời gian thực (Timeline tracking).
  - Thông tin người giao hàng (Shipper) khi đơn chuyển sang giai đoạn `SHIPPING`.

#### 9. Màn hình: `Customer Profile` (Hồ sơ khách hàng)
* **Ký hiệu màu:** `#d5e8d4` (Customer).
* **Chức năng:**
  - Quản lý thông tin tài khoản: Họ tên, Email, Số điện thoại, Địa chỉ giao hàng mặc định.
  - Lịch sử tích lũy điểm thưởng thành viên.
  - Đổi mật khẩu tài khoản cá nhân.

---

### 3.3. Phân hệ Bán lẻ tại Quầy & Quản lý Đơn bán (Staff POS Sales Flow)

Phân hệ trung tâm phục vụ công việc của Dược sĩ tại quầy thuốc, xử lý giao dịch bán hàng trực tiếp với tốc độ cao, độ chính xác tuyệt đối về lô, hạn sử dụng và tuân thủ quy chế thuốc kê đơn.

```
                     [Prescription Validation]
                               |
                               v
[Staff Dashboard] ---> [POS Main] ---> [Batch Selection] ---> [Confirm Sale] ---> [Receipt]
       |                                                                             ^
       |                                                                             |
       +-------------> [Sale Transactions] -------------------> [Transaction Detail] -+
```

#### 1. Màn hình: `Staff Dashboard` (Bảng điều khiển nhân viên)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Bảng thông tin tổng quan đầu ca làm việc của Dược sĩ/Nhân viên.
  - Phím tắt truy cập nhanh vào 4 trung tâm tác nghiệp:
    1. **Bán hàng tại quầy:** `POS Main`
    2. **Lịch sử giao dịch bán:** `Sale Transactions`
    3. **Quản lý đơn hàng trực tuyến:** `Online Order List`
    4. **Quản lý tồn kho & kiểm lô:** `Inventory List`
  - Thống kê nhanh: Số đơn online đang chờ duyệt, số lô thuốc cận hạn trong kho, cảnh báo tồn kho thấp.

#### 2. Màn hình: `POS Main` (Giao diện quầy thu ngân & bán lẻ thuốc)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Tìm kiếm thuốc cực nhanh bằng máy quét mã vạch (Barcode Scanner) hoặc gõ tìm kiếm theo Tên thuốc, Hoạt chất.
  - Hiển thị danh sách mặt hàng trong giỏ bán tại quầy, cho phép chọn đơn vị bán (Viên/Vỉ/Hộp) và số lượng.
  - Tự động tính toán tổng tiền hàng, áp dụng chiết khấu (nếu có, nhưng nghiêm cấm giảm giá thuốc Rx theo luật).
  - Tích hợp phím tắt thao tác nhanh: `F2` (Tìm thuốc), `F8` (Xác nhận đơn thuốc Rx), `F9` (Thanh toán).
* **Luồng rẽ nhánh điều kiện:**
  - **Nếu trong giỏ có thuốc kê đơn `Rx`:** Bắt buộc mở màn hình/hộp thoại `Prescription Validation` để kiểm tra đơn bác sĩ trước khi cho phép xuất kho.
  - **Nếu là thuốc thông thường hoặc sau khi xác nhận đơn Rx:** Chuyển sang màn hình `Batch Selection` để chọn lô xuất hàng.

#### 3. Màn hình: `Prescription Validation` (Kiểm tra & Nhập thông tin đơn thuốc Rx)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Thực thi quy định của Bộ Y Tế về quản lý thuốc kê đơn (Đơn thuốc điện tử / Đơn thuốc giấy).
  - Yêu cầu Dược sĩ nhập/xác nhận các trường bắt buộc:
    + Mã đơn thuốc (`Prescription Code`).
    + Họ tên Bác sĩ kê đơn & Mã chứng chỉ hành nghề.
    + Cơ sở y tế / Bệnh viện kê đơn.
    + Tên bệnh nhân, tuổi, chẩn đoán bệnh.
  - Hệ thống ghi vết kiểm tra (Audit trail) gắn liền với hóa đơn bán lẻ để phục vụ thanh tra Dược và đồng bộ Cổng Dược Quốc Gia.
* **Luồng chuyển tiếp:**
  - Sau khi xác nhận đơn thuốc hợp lệ -> Chuyển sang `Batch Selection`.

#### 4. Màn hình: `Batch Selection` (Chọn lô xuất kho theo nguyên tắc FEFO)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - **Nguyên tắc FEFO (First Expired, First Out):** Hệ thống tự động gợi ý và xếp lên đầu danh sách các lô thuốc có **Hạn sử dụng gần nhất (Expiry Date)** còn hiệu lực.
  - Hiển thị chi tiết từng lô: Số lô (`Batch No`), Hạn dùng (`Expiry Date`), Số lượng tồn thực tế trên kệ (`Available Qty`).
  - **Khóa lô hết hạn:** Tuyệt đối không cho phép chọn các lô đã hết hạn (`Expiry Date ≤ Ngày hiện tại`) hoặc các lô đang bị tạm khóa (`Status = BLOCKED`).
  - Cho phép Dược sĩ linh hoạt tách số lượng bán từ nhiều lô khác nhau nếu lô gần nhất không đủ số lượng yêu cầu của khách.
* **Luồng chuyển tiếp:**
  - Sau khi chọn đủ số lượng theo lô -> Chuyển sang `Confirm Sale`.

#### 5. Màn hình: `Confirm Sale` (Xác nhận thanh toán hóa đơn quầy)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Rà soát toàn bộ danh sách mặt hàng, số lô, hạn dùng, tổng tiền hàng.
  - Chọn phương thức thanh toán tại quầy:
    + Tiền mặt: Nhập tiền khách đưa, hệ thống tự động tính tiền thừa trả lại khách.
    + Chuyển khoản VietQR / Quẹt thẻ POS ngân hàng.
  - **Xử lý trừ kho tức thì (Immediate Inventory Deduction):** Khi nhấn "Hoàn tất bán lẻ", hệ thống lập tức thực hiện giao dịch trong cơ sở dữ liệu:
    + Trừ trực tiếp `on_hand_quantity` của từng lô thuốc tương ứng.
    + Tạo phiếu xuất kho bán hàng (`GOODS_ISSUE`).
    + Ghi nhận bản ghi hóa đơn bán lẻ (`SALES_INVOICE`).
* **Luồng chuyển tiếp:**
  - Hoàn tất bán lẻ -> Tự động chuyển sang màn hình hiển thị và in hóa đơn `Receipt`.

#### 6. Màn hình: `Receipt` (Hóa đơn bán lẻ & In phiếu thanh toán)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Xem trước và in phiếu tính tiền cho khách hàng (Khổ giấy 80mm hoặc A5).
  - Nội dung hóa đơn thể hiện đầy đủ: Tên nhà thuốc, Địa chỉ, Số điện thoại, Mã hóa đơn, Tên thu ngân, Tên từng loại thuốc kèm **Số lô (Batch No)** và **Hạn dùng (Exp Date)** (yêu cầu pháp lý bắt buộc đối với dược phẩm), Tổng tiền, Tiền khách đưa, Tiền thối lại.
  - Cung cấp nút "In hóa đơn" và "Tạo đơn bán mới" (quay lại `POS Main`).

#### 7. Màn hình: `Sale Transactions` (Lịch sử giao dịch bán lẻ tại quầy)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Danh sách toàn bộ các hóa đơn bán lẻ đã thực hiện trong ngày hoặc theo khoảng ngày.
  - Bộ lọc theo: Nhân viên thu ngân, Phương thức thanh toán, Khoảng giá trị hóa đơn, Mã hóa đơn.
  - Cho phép tra cứu nhanh để giải quyết khiếu nại của khách hàng hoặc tra cứu lô thuốc đã bán khi có thông báo thu hồi thuốc.
* **Luồng chuyển tiếp:**
  - Nhấp vào một giao dịch -> Mở màn hình `Transaction Detail`.

#### 8. Màn hình: `Transaction Detail` (Chi tiết giao dịch hóa đơn)
* **Ký hiệu màu:** `#dae8fc` (Staff) / Có thể truy cập từ `Sales Overview` của Admin.
* **Chức năng:**
  - Xem lại toàn bộ thông tin gốc của hóa đơn: Danh sách thuốc, số lô đã xuất, đơn giá, nhân viên thực hiện, thông tin đơn thuốc Rx đính kèm (nếu có).
  - Tích hợp nút "In lại hóa đơn" -> Chuyển tới giao diện in `Receipt`.

---

### 3.4. Phân hệ Xử lý Đơn hàng Trực tuyến (Staff Online Order Fulfillment Flow)

Quy trình quản lý và điều phối các đơn hàng do khách đặt từ Cổng Web, đảm bảo hàng được nhặt chính xác theo lô FEFO và bàn giao an toàn cho nhân viên giao hàng (Shipper).

```
[Staff Dashboard] ---> [Online Order List] ---> [Process Online Order] ---> [Pick Products] (Chọn lô FEFO)
                                                                       ---> [Dispatch Confirmation] (Bàn giao Shipper)
```

#### 1. Màn hình: `Online Order List` (Danh sách đơn hàng trực tuyến cần xử lý)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Hiển thị bảng danh sách các đơn hàng online theo các tab trạng thái:
    1. `PENDING`: Đơn mới đặt, đang chờ nhân viên kiểm tra xác nhận.
    2. `CONFIRMED`: Đơn đã được xác nhận, chờ soạn hàng trong kho.
    3. `PREPARING`: Đơn đang trong quá trình lấy thuốc theo lô và đóng gói.
    4. `SHIPPING`: Đơn đã bàn giao cho Shipper đi giao.
  - Bộ lọc theo Mã đơn, Tên khách hàng, Số điện thoại, Loại thanh toán (COD / VNPAY).
* **Luồng chuyển tiếp:**
  - Nhấp "Xử lý" trên một đơn hàng -> Mở màn hình `Process Online Order`.

#### 2. Màn hình: `Process Online Order` (Chi tiết & Tiến trình xử lý đơn online)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Rà soát thông tin đơn: Tên khách hàng, Địa chỉ giao, Số điện thoại, Danh sách sản phẩm đặt.
  - Kiểm tra trạng thái thanh toán: Đơn VNPAY (đã thanh toán thành công) hay đơn COD (thu tiền khi giao).
  - **Nút "Xác nhận đơn hàng" (Confirm):** Đổi trạng thái từ `PENDING` sang `CONFIRMED`.
  - **Nút "Soạn hàng / Nhặt thuốc" (Pick):** Mở hộp thoại `Pick Products` để nhân viên quét chọn lô thuốc xuất kho.
  - **Nút "Xuất kho & Giao cho Shipper" (Dispatch):** Mở hộp thoại `Dispatch Confirmation`.

#### 3. Màn hình: `Pick Products` (Nhặt hàng theo lô FEFO trong kho)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Hệ thống hiển thị vị trí kệ và gợi ý chính xác Số lô (`Batch No`) có hạn dùng gần nhất (FEFO) đang còn tồn kho.
  - Nhân viên dùng máy quét hoặc kiểm tra đối chiếu mã lô vật lý trên hộp thuốc với màn hình để chọn lô.
  - Sau khi nhặt đủ số lượng theo lô cho từng món -> Trạng thái đơn hàng chuyển sang `PREPARING` (Đã đóng gói xong).

#### 4. Màn hình: `Dispatch Confirmation` (Xác nhận xuất kho & Bàn giao Shipper)
* **Ký hiệu màu:** `#dae8fc` (Staff).
* **Chức năng:**
  - Chọn Shipper phụ trách giao hàng (nội bộ nhà thuốc hoặc đơn vị vận chuyển đối tác).
  - **Thời điểm trừ kho vật lý chính thức (Crucial Inventory Deduction Point):**
    + Khi nhân viên bấm "Xác nhận xuất kho giao hàng", hệ thống sẽ:
      1. Trừ số lượng khỏi `hold_quantity` (giải phóng số lượng giữ chỗ).
      2. Trừ trực tiếp số lượng khỏi `on_hand_quantity` của các lô đã chọn.
      3. Ghi nhận phiếu xuất kho chính thức (`GOODS_ISSUE`).
      4. Chuyển trạng thái đơn sang `SHIPPING`.
  - In phiếu giao hàng (Packing slip / Shipping label) dán lên gói hàng.

---

### 3.5. Phân hệ Quản lý Kho Dược & Kiểm soát Lô Hàng (Staff Inventory Management Flow)

Đây là phân hệ nền tảng của PharmaFlow, nơi Dược sĩ và Admin theo dõi toàn diện số lượng tồn kho, lịch sử biến động, cảnh báo hạn dùng và thực hiện các nghiệp vụ kho chuẩn GPP.

```
                                            +---> [Inventory History]
                                            +---> [Inventory Alert]
                                            +---> [Stocktake List] ---> [Stocktake Details]
[Staff Dashboard] ---> [Inventory List] ----+---> [Inventory Adjustment]
                                            +---> [Receive Stock]
                                            +---> [Product Inventory Detail] ---> [Batch Detail]
```

#### 1. Màn hình: `Inventory List` (Bảng tổng hợp tồn kho dược phẩm)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Hiển thị danh sách tổng hợp tất cả các mặt hàng thuốc trong kho.
  - **Quy tắc 3 con số tồn kho:**
    + `On-hand Quantity` (Tồn thực tế trong kho vật lý).
    + `Hold Quantity` (Số lượng đang giữ cho các đơn online chưa xuất giao).
    + `Available Quantity` (Số lượng khả dụng để bán = `On-hand` - `Hold`).
  - Thanh công cụ điều hướng trực tiếp sang 6 nghiệp vụ kho nhánh:
    1. Nhập kho (`Receive Stock`).
    2. Cảnh báo kho (`Inventory Alert`).
    3. Thẻ kho / Lịch sử biến động (`Inventory History`).
    4. Điều chỉnh tồn kho (`Inventory Adjustment`).
    5. Kiểm kê kho (`Stocktake List`).
    6. Xem chi tiết tồn theo sản phẩm (`Product Inventory Detail`).

#### 2. Màn hình: `Product Inventory Detail` (Chi tiết tồn kho theo sản phẩm)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Xem danh mục tất cả các lô thuốc đang có trong kho của sản phẩm được chọn.
  - Thống kê tổng tồn kho khả dụng, tổng tồn thực tế, ngưỡng cảnh báo min/max.
  - Liệt kê bảng các lô thuốc: Số lô, Hạn dùng, Số ngày còn lại đến khi hết hạn, Số lượng tồn, Trạng thái (`ACTIVE`, `BLOCKED`, `EXPIRED`).
* **Luồng chuyển tiếp:**
  - Nhấp vào một lô cụ thể -> Mở màn hình `Batch Detail`.

#### 3. Màn hình: `Batch Detail` (Chi tiết lô thuốc & Trạng thái khóa)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Xem thông tin khai sinh của lô: Nhà cung cấp, Số hóa đơn nhập, Ngày nhập kho, Giá nhập (chỉ hiển thị với Admin), Hạn sử dụng.
  - Cho phép thực hiện thao tác **Khóa lô (Block Batch) / Mở khóa (Unblock Batch)**: Khi có thông báo khẩn cấp từ Cục Quản lý Dược về lô thuốc kém chất lượng hoặc đang chờ kiểm định lại, nhân viên có quyền khóa lô để hệ thống ngăn chặn hoàn toàn việc xuất bán ở cả POS lẫn Online.

#### 4. Màn hình: `Receive Stock` (Nhập kho hàng từ Nhà cung cấp)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Lập phiếu nhập kho (Goods Receipt) khi hàng từ Nhà cung cấp được giao đến nhà thuốc.
  - Chọn Nhà cung cấp, nhập Số hóa đơn/chứng từ giao hàng (`Invoice Number`), Ngày nhận.
  - Thêm từng dòng hàng:
    + Chọn sản phẩm.
    + Nhập **Số lô (Batch No)** bắt buộc.
    + Nhập **Hạn sử dụng (Expiry Date)** bắt buộc (Hệ thống chặn nếu hạn dùng ≤ ngày hiện tại).
    + Nhập số lượng thực nhận và giá nhập (giá vốn).
  - Khi lưu phiếu nhập: Hệ thống tự động tạo các bản ghi lô mới trong bảng `batches`, cộng dồn vào `on_hand_quantity` của sản phẩm và ghi nhận giao dịch nhập kho `RECEIVE`.

#### 5. Màn hình: `Inventory History` (Lịch sử biến động kho / Thẻ kho)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Đóng vai trò như Thẻ kho điện tử (Stock Ledger) theo quy định Dược.
  - Truy vết 100% mọi giao dịch làm tăng/giảm tồn kho:
    + `RECEIVE` (Nhập hàng từ NCC).
    + `SALE_POS` (Xuất bán lẻ quầy).
    + `SALE_ONLINE` (Xuất giao đơn online).
    + `ADJUSTMENT` (Điều chỉnh sai lệch).
    + `STOCKTAKE` (Cân bằng sau kiểm kê).
  - Chi tiết từng dòng: Thời gian, Loại giao dịch, Mã chứng từ tham chiếu, Sản phẩm, Số lô, Số lượng biến động (+/-), Số tồn trước, Số tồn sau, Người thực hiện.

#### 6. Màn hình: `Inventory Alert` (Danh sách cảnh báo kho thông minh)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Hệ thống tự động quét và phân loại cảnh báo thành 2 nhóm quan trọng:
    1. **Cảnh báo tồn kho thấp (Low Stock):** Các thuốc có `available_quantity ≤ min_threshold`. Giúp Dược sĩ kịp thời đề xuất đặt thêm hàng, tránh đứt hàng bán.
    2. **Cảnh báo cận hạn sử dụng (Near-Expiry):** Các lô thuốc có hạn sử dụng còn lại dưới ngưỡng cảnh báo (mặc định ≤ 90 ngày). Giúp Dược sĩ ưu tiên xả hàng hoặc liên hệ NCC để đổi trả lô mới.
  - Hiển thị badge màu phân biệt: Đỏ (Nguy cấp / Dưới mức an toàn), Vàng (Cảnh báo cận date).

#### 7. Màn hình: `Inventory Adjustment` (Điều chỉnh tồn kho đột xuất)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Dùng trong các tình huống phát sinh sai lệch đột xuất hàng ngày: Thuốc bị vỡ, hỏng, đổ vỡ bao bì, phát hiện thuốc hết hạn trong kho cần loại bỏ.
  - Chọn Sản phẩm và Lô thuốc cụ thể cần điều chỉnh.
  - Nhập số lượng điều chỉnh (+ tăng hoặc - giảm) hoặc nhập số tồn thực tế mới.
  - **Bắt buộc chọn lý do điều chỉnh:** Hư hỏng do bảo quản, Hết hạn sử dụng, Thất thoát, Đền bù hàng, Khác (kèm ghi chú giải trình).
  - **Quy tắc an toàn:** Tuyệt đối không cho phép điều chỉnh số tồn thực tế nhỏ hơn số lượng đang giữ cho đơn online (`hold_quantity`).

#### 8. Màn hình: `Stocktake List` (Danh sách các đợt kiểm kê kho)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Quản lý các phiên kiểm kê định kỳ (cuối tháng, cuối quý hoặc đột xuất).
  - Hiển thị danh sách các đợt kiểm kê kèm trạng thái: `IN_PROGRESS` (Đang kiểm), `COMPLETED` (Đã chốt cân bằng), `CANCELLED` (Đã hủy).
  - Nút "Tạo đợt kiểm kê mới".
* **Luồng chuyển tiếp:**
  - Nhấp vào một đợt kiểm kê -> Mở màn hình `Stocktake Details`.

#### 9. Màn hình: `Stocktake Details` (Bảng nhập liệu & Cân bằng kiểm kê)
* **Ký hiệu màu:** `#dae8fc` (Staff / Admin).
* **Chức năng:**
  - Bảng liệt kê toàn bộ sản phẩm và lô hàng cần đếm trong đợt kiểm kê.
  - Cột dữ liệu: Tồn hệ thống (`System Qty`), Tồn đếm thực tế (`Actual Qty`), Độ chênh lệch (`Variance`).
  - Cho phép nhân viên nhập số lượng thực tế đếm được tại quầy và kho.
  - Nút "Hoàn tất & Cân bằng kho" (Chỉ Admin hoặc Dược sĩ phụ trách có thẩm quyền): Hệ thống tự động sinh các bút toán điều chỉnh kho tương ứng với phần chênh lệch để đưa số tồn trên hệ thống khớp 100% với thực tế kiểm đếm.

---

### 3.6. Phân hệ Quản trị & Điều hành Hệ thống (Admin Management Flow)

Dành riêng cho Chủ nhà thuốc (Admin), cung cấp toàn quyền quản trị danh mục, nhân sự, tham số vận hành và các báo cáo phân tích kinh doanh chiến lược.

```
                      +---> [Staff Account List] -----------> [Staff Account Form]
                      +---> [Supplier List] ----------------> [Supplier Form]
                      +---> [Category List] ----------------> [Category Form]
[Admin Dashboard] ----+---> [Product List] -----------------> [Product Form]
                      +---> [Sales Overview] ---------------> [Transaction Detail]
                      +---> [Online Order Overview]
                      +---> [Inventory Alert Setting]
```

#### 1. Màn hình: `Admin Dashboard` (Trung tâm điều hành của Chủ nhà thuốc)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Tổng hợp các chỉ số kinh doanh then chốt (KPI Cards): Doanh thu trong ngày/tháng, Lợi nhuận gộp ước tính, Tổng giá trị tồn kho theo giá vốn FEFO, Số đơn hàng online mới, Số lượng thuốc dưới ngưỡng tồn an toàn.
  - Biểu đồ xu hướng doanh thu và biểu đồ phân bổ cơ cấu nhóm thuốc bán chạy.
  - Lối vào quản trị nhanh các phân hệ: Quản lý nhân viên, Quản lý sản phẩm, Quản lý danh mục, Quản lý nhà cung cấp, Cấu hình cảnh báo, Tổng quan bán hàng và Tổng quan đơn online.

#### 2. Màn hình: `Staff Account List` (Danh sách tài khoản nhân viên)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Liệt kê toàn bộ danh sách nhân viên trong cơ sở nhà thuốc (Dược sĩ bán hàng, Nhân viên kho, Thu ngân).
  - Hiển thị thông tin: Mã nhân viên, Họ tên, Email, Số điện thoại, Vai trò (`Role`), Trạng thái hoạt động (`ACTIVE` / `INACTIVE`).
  - Nút "Tạo tài khoản nhân viên mới".
  - **Quy tắc bảo vệ dữ liệu nhân sự:** Hệ thống không cung cấp chức năng xóa vĩnh viễn tài khoản nhân viên nhằm bảo toàn tính toàn vẹn dữ liệu của các hóa đơn và chứng từ kho do nhân viên đó từng lập; thay vào đó chỉ hỗ trợ thao tác Khóa/Vô hiệu hóa (`Deactivate`).
* **Luồng chuyển tiếp:**
  - Nhấn "Thêm nhân viên" hoặc nhấp "Chỉnh sửa" -> Mở `Staff Account Form`.

#### 3. Màn hình: `Staff Account Form` (Biểu mẫu tạo / cập nhật nhân viên)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Nhập thông tin nhân viên: Họ tên, Email công việc, Số điện thoại, Chức danh.
  - Phân quyền vai trò: `STAFF` hoặc `ADMIN`.
  - Cung cấp tính năng "Cấp lại mật khẩu mặc định" (Reset Password) và cờ `must_change_password = true` để buộc nhân viên phải đổi mật khẩu riêng ở lần đăng nhập kế tiếp.

#### 4. Màn hình: `Supplier List` (Danh mục Nhà cung cấp dược phẩm)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Danh sách các công ty dược phẩm, nhà phân phối thuốc hợp tác với nhà thuốc.
  - Thông tin: Tên nhà cung cấp, Mã số thuế, Người liên hệ, Số điện thoại, Email đặt hàng, Địa chỉ, Trạng thái hợp tác.
  - Tìm kiếm và lọc nhà cung cấp theo tên hoặc MST.
* **Luồng chuyển tiếp:**
  - Nhấn "Thêm nhà cung cấp" hoặc "Chỉnh sửa" -> Mở `Supplier Form`.

#### 5. Màn hình: `Supplier Form` (Thêm / Chỉnh sửa Nhà cung cấp)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Biểu mẫu nhập liệu thông tin pháp lý và liên lạc của Nhà cung cấp.
  - Ràng buộc: Email nhà cung cấp phải hợp lệ để hệ thống tự động gửi đơn đặt hàng (PO) qua email khi cần bổ sung hàng.

#### 6. Màn hình: `Category List` (Danh mục Phân loại Dược phẩm)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Quản lý cây phân loại thuốc và sản phẩm y tế (Ví dụ: Kháng sinh, Giảm đau hạ sốt, Tim mạch, Tiêu hóa, Dụng cụ y tế, Thực phẩm bảo vệ sức khỏe).
  - Thống kê số lượng mặt hàng thuộc từng nhóm danh mục.
* **Luồng chuyển tiếp:**
  - Nhấn "Tạo danh mục" hoặc "Sửa danh mục" -> Mở `Category Form`.

#### 7. Màn hình: `Category Form` (Biểu mẫu Danh mục)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Nhập Tên danh mục, Mô tả, Danh mục cha (nếu có phân cấp đa tầng), Trạng thái hiển thị trên Cổng khách hàng.

#### 8. Màn hình: `Product List` (Quản lý Danh mục Thuốc toàn hệ thống)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Danh sách toàn bộ các mặt hàng thuốc trong cơ sở dữ liệu.
  - Hiển thị các thuộc tính cốt lõi: Tên biệt dược, Tên hoạt chất, Nhóm phân loại (`Rx` / `OTC`), Đơn vị tính cơ bản (Viên/Gói), Đơn vị quy đổi (Hộp/Vỉ), Trạng thái kinh doanh.
  - Bộ lọc sản phẩm theo nhóm bệnh lý, loại thuốc Rx/OTC, tình trạng còn hàng/hết hàng.
* **Luồng chuyển tiếp:**
  - Nhấn "Thêm thuốc mới" hoặc "Chỉnh sửa thuốc" -> Mở màn hình `Product Form`.

#### 9. Màn hình: `Product Form` (Biểu mẫu khai báo thông tin Thuốc)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Khai báo đầy đủ hồ sơ kỹ thuật của thuốc:
    + Tên thuốc, Số đăng ký lưu hành (SĐK Bộ Y Tế).
    + Thành phần hoạt chất, nồng độ/hàm lượng, dạng bào chế.
    + Nhóm phân loại bắt buộc: Đánh dấu `is_prescription = true` nếu là thuốc kê đơn `Rx`.
    + Quy cách đóng gói và hệ số quy đổi đơn vị (Ví dụ: 1 Hộp = 10 Vỉ = 100 Viên).
    + Cấu hình ngưỡng cảnh báo tồn kho tối thiểu (`min_threshold`) và tối đa (`max_threshold`).
    + Tải lên hình ảnh sản phẩm và tài liệu hướng dẫn sử dụng.

#### 10. Màn hình: `Sales Overview` (Tổng quan Báo cáo Bán hàng & Dòng tiền)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Giám sát toàn bộ doanh thu bán hàng hợp nhất từ cả 2 kênh: Bán lẻ tại quầy POS và Đơn hàng trực tuyến Online.
  - Phân tích biểu đồ doanh thu theo khung giờ, theo ngày, tuần, tháng.
  - Thống kê tỷ trọng doanh thu theo từng Dược sĩ/Nhân viên bán hàng để tính hiệu suất làm việc.
* **Luồng chuyển tiếp:**
  - Nhấp vào bất kỳ mã giao dịch nào trong danh sách -> Xem chi tiết tại `Transaction Detail`.

#### 11. Màn hình: `Online Order Overview` (Giám sát Tổng quan Đơn hàng Online)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Giúp Chủ nhà thuốc giám sát tiến độ hoàn tất đơn hàng online trên toàn hệ thống.
  - Cảnh báo các đơn hàng bị nghẽn (Ví dụ: Đơn ở trạng thái `PENDING` quá 30 phút chưa có nhân viên nhận xác nhận, đơn `SHIPPING` quá thời gian cam kết).
  - Báo cáo tỷ lệ giao hàng thành công, tỷ lệ hủy đơn COD so với đơn VNPAY.

#### 12. Màn hình: `Inventory Alert Setting` (Cấu hình Tham số Cảnh báo Kho)
* **Ký hiệu màu:** `#ffe6cc` (Admin).
* **Chức năng:**
  - Thiết lập các tham số vận hành cho cỗ máy phát cảnh báo tự động:
    + Cấu hình số ngày cảnh báo cận hạn mặc định (Ví dụ: Cảnh báo trước 90 ngày, 60 ngày, 30 ngày).
    + Cấu hình ngưỡng tồn kho tối thiểu mặc định theo từng danh mục thuốc.
    + Cấu hình kênh thông báo: Bật/tắt gửi email cảnh báo tự động về hòm thư của Chủ nhà thuốc khi có mặt hàng chạm mức nguy cấp.

---

## 4. MA TRẬN CHUYỂN DỊCH MÀN HÌNH & SỰ KIỆN KÍCH HOẠT

Bảng ma trận dưới đây đặc tả chi tiết sự kiện kích hoạt (Event Trigger), điều kiện logic (Pre-condition / Guard Condition) và màn hình đích (Target Screen) cho toàn bộ các liên kết trong sơ đồ:

| Màn hình nguồn (Source) | Hành vi / Sự kiện kích hoạt (Trigger Event) | Điều kiện kiểm tra (Condition / Guard) | Màn hình đích (Target) |
| :--- | :--- | :--- | :--- |
| `Register Account` | Người dùng gửi form đăng ký hợp lệ | Email/SĐT chưa tồn tại trên hệ thống | `Login` |
| `Login` | Đăng nhập thành công với vai trò Customer | `role == 'CUSTOMER'` | `Home page` |
| `Login` | Đăng nhập thành công với vai trò Staff | `role == 'STAFF'` | `Staff Dashboard` |
| `Login` | Đăng nhập thành công với vai trò Admin | `role == 'ADMIN'` | `Admin Dashboard` |
| `Home page` | Nhấp menu "Danh mục thuốc" / Tìm kiếm | — | `Product Catalog` |
| `Home page` | Nhấp biểu tượng "Giỏ hàng" | — | `Shopping Cart` |
| `Home page` | Nhấp "Đơn hàng của tôi" | Người dùng đã đăng nhập tài khoản | `My Order` |
| `Home page` | Nhấp "Tài khoản của tôi" | Người dùng đã đăng nhập tài khoản | `Customer Profile` |
| `Product Catalog` | Nhấp chọn một sản phẩm trong danh sách | — | `Product Details` |
| `Shopping Cart` | Nhấp nút "Tiến hành đặt hàng" | Giỏ hàng có sản phẩm và kho còn khả dụng | `Checkout` |
| `Checkout` | Xác nhận đơn hàng thành công | Đơn COD hợp lệ hoặc VNPAY thành công | `Order Success` |
| `Order Success` | Nhấp "Xem chi tiết đơn hàng" | — | `Order Details` |
| `My Order` | Nhấp chọn một đơn hàng trong danh sách | — | `Order Details` |
| `Staff Dashboard` | Nhấn nút "Bán hàng POS" | Ca bán hàng đang mở | `POS Main` |
| `Staff Dashboard` | Nhấn nút "Lịch sử hóa đơn" | — | `Sale Transactions` |
| `Staff Dashboard` | Nhấn nút "Đơn hàng trực tuyến" | — | `Online Order List` |
| `Staff Dashboard` | Nhấn nút "Quản lý kho" | — | `Inventory List` |
| `POS Main` | Chọn thuốc có cờ kê đơn (`is_prescription = true`) | Giỏ hàng quầy chứa ít nhất 1 thuốc Rx | `Prescription Validation` |
| `POS Main` | Chọn thuốc không kê đơn (OTC) | Không có thuốc Rx trong giỏ | `Batch Selection` |
| `Prescription Validation`| Dược sĩ nhập đủ thông tin bác sĩ & bệnh nhân | Dữ liệu đơn thuốc hợp lệ | `Batch Selection` |
| `Batch Selection` | Chọn lô thuốc theo gợi ý FEFO đủ số lượng | Lô còn hạn và trạng thái `ACTIVE` | `Confirm Sale` |
| `Confirm Sale` | Nhận tiền/quẹt thẻ và bấm "Hoàn tất bán lẻ" | Trừ kho vật lý thành công | `Receipt` |
| `Sale Transactions` | Nhấp vào một mã hóa đơn trong bảng | — | `Transaction Detail` |
| `Transaction Detail` | Nhấn nút "In lại hóa đơn" | — | `Receipt` |
| `Online Order List` | Chọn đơn hàng cần xử lý và bấm "Chi tiết" | Đơn ở trạng thái hợp lệ | `Process Online Order` |
| `Process Online Order` | Nhấn "Soạn hàng" để nhặt thuốc | Đơn ở trạng thái `CONFIRMED` | `Pick Products` |
| `Process Online Order` | Nhấn "Xuất kho giao hàng" | Hàng đã soạn đủ theo lô FEFO | `Dispatch Confirmation` |
| `Inventory List` | Nhấn nút "Nhập kho hàng mới" | Quyền Staff / Admin | `Receive Stock` |
| `Inventory List` | Nhấn nút "Xem thẻ kho / Lịch sử" | — | `Inventory History` |
| `Inventory List` | Nhấn nút "Danh sách cảnh báo" | — | `Inventory Alert` |
| `Inventory List` | Nhấn nút "Điều chỉnh tồn kho" | Quyền Staff / Admin | `Inventory Adjustment` |
| `Inventory List` | Nhấn nút "Kiểm kê kho" | Quyền Staff / Admin | `Stocktake List` |
| `Inventory List` | Nhấp chọn một sản phẩm trong bảng kho | — | `Product Inventory Detail` |
| `Product Inventory Detail`| Nhấp chọn một mã lô cụ thể | — | `Batch Detail` |
| `Stocktake List` | Nhấp chọn một đợt kiểm kê | — | `Stocktake Details` |
| `Admin Dashboard` | Nhấp menu "Tài khoản nhân viên" | Quyền Admin | `Staff Account List` |
| `Staff Account List` | Nhấn "Tạo nhân viên" hoặc "Chỉnh sửa" | Quyền Admin | `Staff Account Form` |
| `Admin Dashboard` | Nhấp menu "Danh mục thuốc" | Quyền Admin | `Product List` |
| `Product List` | Nhấn "Thêm thuốc mới" hoặc "Chỉnh sửa" | Quyền Admin | `Product Form` |
| `Admin Dashboard` | Nhấp menu "Nhóm phân loại" | Quyền Admin | `Category List` |
| `Category List` | Nhấn "Thêm danh mục" hoặc "Sửa" | Quyền Admin | `Category Form` |
| `Admin Dashboard` | Nhấp menu "Nhà cung cấp" | Quyền Admin | `Supplier List` |
| `Supplier List` | Nhấn "Thêm nhà cung cấp" hoặc "Sửa" | Quyền Admin | `Supplier Form` |
| `Admin Dashboard` | Nhấp menu "Báo cáo doanh thu" | Quyền Admin | `Sales Overview` |
| `Sales Overview` | Nhấp chọn một giao dịch cụ thể | Quyền Admin | `Transaction Detail` |
| `Admin Dashboard` | Nhấp menu "Tổng quan đơn online" | Quyền Admin | `Online Order Overview` |
| `Admin Dashboard` | Nhấp menu "Cài đặt cảnh báo" | Quyền Admin | `Inventory Alert Setting` |

---

## 5. CÁC QUY TẮC NGHIỆP VỤ CỐT LÕI RÀNG BUỘC TRÊN MÀN HÌNH

Dựa trên tài liệu nghiệp vụ [PharmaFlow_Complete_Guide_FINAL.md](file:///e:/FA26_ISP392_IS2005_G3/02_Requirement/PharmaFlow_Complete_Guide_FINAL.md) và hệ thống mã nguồn dự án [05_Development/Pharma_Flow-main](file:///e:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main), các quy tắc sau được cài đặt chặt chẽ trên từng bước chuyển màn hình:

### 1. Nguyên tắc Xuất kho Cận hạn trước (FEFO - First Expired, First Out)
- **Áp dụng tại màn hình:** `Batch Selection` (Bán quầy) và `Pick Products` (Đơn online).
- **Cơ chế:** Khi hiển thị danh sách lô để xuất bán, câu lệnh SQL luôn được sắp xếp:
  ```sql
  ORDER BY b.expiry_date ASC, b.batch_id ASC
  ```
- Lô có hạn dùng gần nhất bắt buộc được đưa lên đầu để Dược sĩ chọn trước. Lô đã hết hạn (`expiry_date <= CURRENT_DATE`) hoặc lô bị khóa (`status = 'BLOCKED'`) bị ẩn hoặc vô hiệu hóa nút chọn.

### 2. Quy tắc 3 Con số Tồn kho & Trừ kho Đơn hàng Online
- **Áp dụng tại màn hình:** `Shopping Cart`, `Checkout`, `Process Online Order`, `Dispatch Confirmation`.
- **Cơ chế vận hành:**
  $$\text{Available Quantity (Khả dụng)} = \text{On-hand Quantity (Tồn vật lý)} - \text{Hold Quantity (Tạm giữ)}$$
  - Khi khách đặt đơn online tại `Checkout`: Hệ thống chỉ tăng `Hold Quantity`, giữ nguyên `On-hand Quantity` vì thuốc vẫn nằm trên giá kệ vật lý.
  - Khi nhân viên bán tại quầy qua `POS Main`: Chỉ được phép bán trong giới hạn `Available Quantity`, tránh trường hợp bán tranh hàng của khách đã đặt online.
  - Khi nhân viên bấm "Xác nhận xuất kho" tại `Dispatch Confirmation`: Lúc này thuốc rời khỏi nhà thuốc giao cho Shipper, hệ thống mới chính thức giảm `Hold Quantity` và trừ `On-hand Quantity`.

### 3. Quy chế Kiểm soát Thuốc kê đơn (Prescription Enforcement)
- **Áp dụng tại màn hình:** `Product Details`, `POS Main`, `Prescription Validation`.
- **Cơ chế:** Mọi thuốc có cờ `is_prescription = true` khi đưa vào giỏ bán tại quầy đều bắt buộc phải kích hoạt màn hình `Prescription Validation`. Hệ thống không cho phép xác nhận thanh toán (`Confirm Sale`) nếu bỏ trống thông tin bác sĩ và mã đơn thuốc.

### 4. Quy tắc Kiểm kê & Điều chỉnh Tồn kho An toàn
- **Áp dụng tại màn hình:** `Inventory Adjustment`, `Stocktake Details`.
- **Cơ chế:** Khi Dược sĩ hoặc Admin thực hiện điều chỉnh giảm tồn kho, hệ thống luôn kiểm tra điều kiện an toàn:
  $$\text{Số tồn thực tế mới} \ge \text{Hold Quantity (Số lượng đang giữ cho đơn online)}$$
  Nếu vi phạm, hệ thống hiển thị thông báo lỗi chặn lưu, yêu cầu nhân viên phải xử lý hoặc hủy đơn online trước khi điều chỉnh kho vật lý.

### 5. Phân quyền và Bảo vệ Dữ liệu Tài chính (RBAC Security)
- **Áp dụng tại màn hình:** `Staff Dashboard`, `Admin Dashboard`, `Sales Overview`.
- Nhân viên (`STAFF`) hoàn toàn bị ẩn các thông tin: Giá vốn nhập hàng (`Cost Price`), Giá trị tổng tài sản kho, Báo cáo lợi nhuận và doanh thu lũy kế toàn nhà thuốc.
- Chỉ tài khoản Quản trị (`ADMIN`) mới có quyền truy cập vào các màn hình quản trị chiến lược: `Staff Account List/Form`, `Supplier Form`, `Category Form`, `Sales Overview`, `Online Order Overview` và `Inventory Alert Setting`.

---

## 6. KẾT LUẬN

Tài liệu Đặc tả Luồng màn hình (`DescriptionSreenFl.md`) đã mô tả đầy đủ, chi tiết và chính xác 100% các thành phần trong sơ đồ `Screen Flow` của tệp thiết kế [pharma.drawio](file:///e:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio). Mọi màn hình, liên kết điều hướng và quy tắc nghiệp vụ đều được đối chiếu và ánh xạ trực tiếp đến từng Controller, Servlet và trang JSP trong mã nguồn [05_Development/Pharma_Flow-main](file:///e:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main), đảm bảo tính nhất quán tuyệt đối giữa Tài liệu Yêu cầu (Requirement), Bản vẽ Thiết kế (Design) và Hệ thống Thực thi (Implementation).
