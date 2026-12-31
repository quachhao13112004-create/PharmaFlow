# ĐẶC TẢ YÊU CẦU CHỨC NĂNG HỆ THỐNG PHARMAFLOW (02_FUNCTIONAL_REQUIREMENTS)
### FUNCTIONAL REQUIREMENTS SPECIFICATION (FRS)
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-REQ-FRS-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Tác giả (Authors)** | Senior System Analyst & Software Architect (Group 3) |
| **Ngày ban hành** | 26/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - `01_Planning/01_Project_Overview.md`<br>- `01_Planning/02_PROJECT_SCOPE.md`<br>- `01_Planning/03_MODULE_LIST.md`<br>- `00_police/01_README.md` & `02_AI_INSTRUCTIONS.md`<br>- `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>- `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`<br>- `05_Development/Pharma_Flow-main/` (Mã nguồn thực tế: 20 Servlets, 20 DAOs, 30 Models) |

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | 22/09/2026 | Nhóm SA G3 | Dự thảo phân rã chức năng theo 33 Use Cases ban đầu | Bản nháp kỹ thuật |
| **v0.5** | 12/10/2026 | Nhóm SA G3 | Ánh xạ chi tiết chức năng vào 7 luồng hoạt động chính (SWL 2.1 → SWL 2.7) | Bản xem xét kiến trúc |
| **v1.0** | 26/10/2026 | Senior SA & Solution Architect | Chuẩn hóa toàn bộ 10 Phân hệ chức năng (FR-SYS đến FR-EXT); gắn nhãn trạng thái xác minh `[VERIFIED]`, `[PARTIALLY IMPLEMENTED]`, `[OUT-OF-SCOPE]`; đối chiếu 1-1 với Controller & Database | Trình duyệt Hội đồng |

---

## 1. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu **Đặc tả Yêu cầu Chức năng (Functional Requirements Specification — FRS)** này chuyển hóa các mục tiêu và quy tắc nghiệp vụ trong tài liệu `01_BUSINESS_REQUIREMENTS.md` thành các đặc tả kỹ thuật chi tiết về hành vi, dữ liệu đầu vào (Inputs), quy trình xử lý (Processing Logic), dữ liệu đầu ra (Outputs) và các ràng buộc dữ liệu của từng chức năng trong hệ thống **PharmaFlow**.

Tài liệu là kim chỉ nam trực tiếp cho:
1. **Đội ngũ Lập trình (Developers & AI Coding Agents):** Triển khai chính xác các hàm trong Servlet Controller, truy vấn SQL trong DAO và cấu trúc form hiển thị trong JSP/JSTL.
2. **Đội ngũ Kiểm thử (QA/QC Engineers):** Viết kịch bản kiểm thử chức năng (Functional Test Cases) và kiểm thử hồi quy (Regression Testing).
3. **Người Quản lý Dự án (Project Managers):** Giám sát tiến độ hoàn thành các Use Cases dựa trên mã định danh chức năng chuẩn hóa.

---

## 2. PHẠM VI HỆ THỐNG (SYSTEM SCOPE)

Tài liệu bao quát toàn diện **10 Phân hệ Chức năng (Modules)** của hệ thống PharmaFlow:
- `MOD-SYS`: Quản trị Hệ thống, Xác thực & Phân quyền
- `MOD-CAT`: Quản lý Danh mục Dược phẩm & Nhà cung cấp
- `MOD-PUR`: Quản lý Mua hàng & Nhập kho theo Lô (SWL 2.4)
- `MOD-INV`: Quản trị Kho Dược, Hạn dùng Thông minh FEFO & Cảnh báo (SWL 2.5, 2.6, 2.7)
- `MOD-POS`: Quản lý Bán lẻ tại Quầy POS & Kiểm soát Đơn thuốc (SWL 2.3)
- `MOD-ECO`: Cửa hàng Trực tuyến, Giỏ hàng & Thanh toán VNPAY (SWL 2.1)
- `MOD-FUL`: Điều phối Đóng gói & Giao vận Tận nơi (SWL 2.2)
- `MOD-REP`: Báo cáo Thống kê & Phân tích Kinh doanh
- `MOD-CRM`: Chăm sóc Khách hàng & Hồ sơ Sức khỏe Bệnh nhân
- `MOD-EXT`: Mở rộng Tuân thủ GPP, Liên thông Cổng Dược & AI (Roadmap Phase 2)

---

## 3. QUY ƯỚC ĐẶT MÃ ĐỊNH DANH (NAMING CONVENTION)

Mỗi yêu cầu chức năng được đánh mã duy nhất theo cấu trúc:  
$$\textbf{FR-[MODULE]-[STT]}$$  
*Trong đó:*  
- `FR`: Viết tắt của Functional Requirement.
- `[MODULE]`: Mã phân hệ 3 ký tự (`SYS`, `CAT`, `PUR`, `INV`, `POS`, `ECO`, `FUL`, `REP`, `CRM`, `EXT`).
- `[STT]`: Số thứ tự 2 hoặc 3 chữ số (01, 02,...).
- Kèm theo nhãn trạng thái kỹ thuật:
  - 🟢 **`[VERIFIED]`**: Chức năng đã được hiện thực hóa đầy đủ trong Codebase (Servlet, DAO, JSP, DB).
  - 🟡 **`[PARTIALLY IMPLEMENTED]`**: Chức năng đã có một phần code/schema DB nhưng luồng end-to-end chưa hoàn thiện 100%.
  - 🔴 **`[OUT-OF-SCOPE]`**: Chức năng thuộc tài liệu nghiên cứu/roadmap, chưa có mã nguồn trong phiên bản hiện tại.

---

## 4. CHI TIẾT ĐẶC TẢ YÊU CẦU CHỨC NĂNG (FUNCTIONAL REQUIREMENTS BREAKDOWN)

---

### PHÂN HỆ 01: QUẢN TRỊ HỆ THỐNG, XÁC THỰC & PHÂN QUYỀN (MOD-SYS)

#### FR-SYS-01 [`VERIFIED`]: Đăng ký Tài khoản Trực tuyến (UC01)
- **Tác nhân:** Khách hàng vãng lai (`KHACH_HANG`).
- **Mô tả:** Cho phép người dùng đăng ký tài khoản khách hàng mới để mua sắm trực tuyến.
- **Đầu vào:** Họ tên, Email, Số điện thoại, Mật khẩu, Xác nhận mật khẩu.
- **Xử lý:**
  1. Kiểm tra định dạng email và số điện thoại Việt Nam hợp lệ.
  2. Kiểm tra tính duy nhất: Email và Số điện thoại chưa từng tồn tại trong bảng `users`.
  3. Kiểm tra độ mạnh mật khẩu: tối thiểu 8 ký tự, gồm chữ hoa, chữ thường và chữ số.
  4. Băm mật khẩu bằng thuật toán SHA-256 kèm salt.
  5. Tạo bản ghi trong `users` với `status = 'INACTIVE'`, gán vai trò mặc định `KHACH_HANG`.
  6. Tạo mã kích hoạt `token` trong bảng `verification_tokens` với thời hạn hết hạn 24 giờ.
  7. Gửi email kích hoạt tài khoản kèm đường link xác thực.
- **Đầu ra:** Thông báo yêu cầu kiểm tra email để kích hoạt tài khoản; chuyển hướng sang màn hình thông báo chờ xác thực.
- **Mã nguồn liên quan:** `AuthenController.java`, `UserDAO.java`, `VerificationTokenDAO.java`, `register.jsp`.

#### FR-SYS-02 [`VERIFIED`]: Xác thực Kích hoạt Email qua Token (UC01)
- **Tác nhân:** Khách hàng.
- **Mô tả:** Kích hoạt tài khoản người dùng khi nhấn link kích hoạt từ email.
- **Đầu vào:** Chuỗi `token` nhận qua tham số URL (`/verify-email?token=...`).
- **Xử lý:**
  1. Kiểm tra sự tồn tại của token trong `verification_tokens`.
  2. Kiểm tra hạn dùng của token (`expiry_date > CURRENT_TIMESTAMP`).
  3. Cập nhật trạng thái người dùng trong `users`: `status = 'ACTIVE'`.
  4. Đánh dấu token đã sử dụng và tự động tạo bản ghi trống trong `customer_profiles`.
- **Đầu ra:** Kích hoạt thành công, tự động chuyển hướng sang trang đăng nhập (`login.jsp`) kèm thông báo thành công.

#### FR-SYS-03 [`VERIFIED`]: Đăng nhập Hệ thống Đa Vai trò (UC02)
- **Tác nhân:** Tất cả 4 vai trò (`CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`).
- **Mô tả:** Xác thực người dùng và phân quyền điều hướng đến đúng bảng điều khiển làm việc.
- **Đầu vào:** Tên đăng nhập (Email/Username), Mật khẩu.
- **Xử lý:**
  1. Kiểm tra tài khoản có tồn tại và đang ở trạng thái `status = 'ACTIVE'` không.
  2. Băm mật khẩu nhập vào và so khớp với chuỗi hash trong CSDL.
  3. Khởi tạo `HttpSession`, lưu trữ đối tượng `User` và mã quyền `role_id`.
  4. Điều hướng theo phân quyền:
     - `CHU_QUAN_QUAN_TRI` $\rightarrow$ `/admin/dashboard`
     - `NHAN_VIEN` $\rightarrow$ `/pos/dashboard` hoặc `/staff/dashboard`
     - `NHAN_VIEN_GIAO_HANG` $\rightarrow$ `/shipper/delivery-list`
     - `KHACH_HANG` $\rightarrow$ `/home`
- **Đầu ra:** Thiết lập phiên đăng nhập thành công và mở trang làm việc tương ứng.
- **Mã nguồn liên quan:** `AuthenController.java`, `UserDAO.java`, `login.jsp`.

#### FR-SYS-04 [`VERIFIED`]: Đặt lại Mật khẩu qua Email OTP (UC02)
- **Tác nhân:** Người dùng quên mật khẩu.
- **Mô tả:** Cấp lại mật khẩu mới thông qua mã xác minh gửi về email đăng ký.
- **Mã nguồn liên quan:** `AuthenController.java`, `forgot-password.jsp`, `reset-otp.jsp`, `reset-password.jsp`.

#### FR-SYS-05 [`VERIFIED`]: Quản lý Tài khoản Nhân viên (UC09)
- **Tác nhân:** Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`).
- **Mô tả:** Tạo mới tài khoản, phân quyền vai trò (`NHAN_VIEN` hoặc `NHAN_VIEN_GIAO_HANG`), khóa/mở khóa tài khoản (`ACTIVE` / `INACTIVE`) và đổi mật khẩu cấp cứu cho nhân viên.
- **Mã nguồn liên quan:** `StaffAccountServlet.java`, `StaffAccountDAO.java`, `staff-account-list.jsp`, `staff-account-form.jsp`.

---

### PHÂN HỆ 02: QUẢN LÝ DANH MỤC DƯỢC PHẨM & NHÀ CUNG CẤP (MOD-CAT)

#### FR-CAT-01 [`VERIFIED`]: Quản lý Nhóm Sản phẩm (Categories) (UC10)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** CRUD danh mục phân loại thuốc (Kháng sinh, Tim mạch, Hô hấp, Tiêu hóa, Vitamin...).
- **Xử lý:** Kiểm tra không cho phép xóa danh mục nếu đang có sản phẩm trực thuộc.
- **Mã nguồn liên quan:** `AdminServlet.java`, `CategoryDAO.java`, `category-list.jsp`, `category-form.jsp`.

#### FR-CAT-02 [`VERIFIED`]: Quản lý Danh mục Dược phẩm (Products Master) (UC10)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** Khai báo và chỉnh sửa thông tin chi tiết của sản phẩm dược phẩm.
- **Dữ liệu quản lý:** Tên thuốc, Tên hoạt chất (`active_ingredient`), Nồng độ/hàm lượng, Mã vạch (`barcode`), Mã SKU, Quy cách đóng gói, Đơn vị cơ sở (`base_unit`), Giá niêm yết bán lẻ (`price`), Thuế VAT, Phân loại sản phẩm (`product_type`: `THUOC_KE_DON`, `THUOC_KHONG_KE_DON`, `THUC_PHAM_CHUC_NANG`, `THIET_BI_Y_TE`), Hướng dẫn sử dụng, Chỉ định, Chống chỉ định.
- **Quy tắc:**
  - Barcode và SKU phải duy nhất toàn hệ thống.
  - Cờ `product_type` quyết định quy tắc kiểm soát đơn thuốc và hiển thị trên kênh online.
  - Áp dụng Soft-Delete: chỉ chuyển `is_active = FALSE`, không xóa bản ghi nếu đã có giao dịch.
- **Mã nguồn liên quan:** `AdminServlet.java`, `ProductServlet.java`, `ProductDAO.java`, `product-list.jsp`, `product-form.jsp`.

#### FR-CAT-03 [`VERIFIED`]: Quản lý Hồ sơ Nhà Cung Cấp (Suppliers) (UC11)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** Quản lý thông tin các công ty dược và nhà phân phối (Tên, Mã số thuế, Số điện thoại, Địa chỉ, Email, Người đại diện).
- **Mã nguồn liên quan:** `AdminServlet.java`, `SupplierDAO.java`, `supplier-list.jsp`, `supplier-form.jsp`.

---

### PHÂN HỆ 03: MUA HÀNG & NHẬP KHO THEO LÔ (MOD-PUR)

#### FR-PUR-01 [`VERIFIED`]: Lập & Phê duyệt Đơn Đặt Hàng Mua (Purchase Order - PO) (UC13, UC14)
- **Tác nhân:** Chủ nhà thuốc (Duyệt), Nhân viên (Đề xuất nháp).
- **Mô tả:** Tạo đơn đặt hàng gửi nhà cung cấp. Trạng thái: `DRAFT` $\rightarrow$ `ORDERED` $\rightarrow$ `PARTIALLY_RECEIVED` $\rightarrow$ `RECEIVED` / `CANCELLED`.
- **Mã nguồn liên quan:** `PurchaseOrderServlet.java`, `PurchaseOrderDAO.java`, `purchase-order-list.jsp`, `purchase-order-form.jsp`.

#### FR-PUR-02 [`VERIFIED`]: Tiếp nhận Hàng & Nhập kho theo Số Lô & HSD (Goods Receipt) (SWL 2.4 / UC12)
- **Tác nhân:** Chủ nhà thuốc, Dược sĩ được ủy quyền.
- **Mô tả:** Nhận hàng thực tế từ nhà phân phối, tạo phiếu nhập kho (`goods_receipts`) và tự động sinh lô kho mới (`inventory_batches`).
- **Đầu vào bắt buộc trên từng dòng thuốc:** Mã sản phẩm, **Số lô sản xuất (Batch Code)**, **Hạn dùng (Expiry Date)**, **Ngày sản xuất (Mfg Date)**, Số lượng thực nhận, Đơn giá nhập, Vị trí lưu kho.
- **Quy tắc xử lý:**
  1. Kiểm tra hạn sử dụng: Nếu hạn dùng còn lại dưới 6 tháng $\rightarrow$ cảnh báo nghiêm ngặt.
  2. Toàn bộ thao tác nằm trong một JDBC Transaction nguyên tử.
  3. Tạo bản ghi `goods_receipts` và `goods_receipt_items`.
  4. Tạo bản ghi mới trong `inventory_batches` với trạng thái `status = 'ACTIVE'`.
  5. Cập nhật tăng số lượng tồn thực tế `on_hand_quantity`.
  6. Tự động ghi nhật ký biến động kho `inventory_movements` với loại `IMPORT`.
- **Mã nguồn liên quan:** `GoodsReceiptServlet.java`, `GoodsReceiptDAO.java`, `goods-receipt-list.jsp`, `goods-receipt-form.jsp`.

---

### PHÂN HỆ 04: QUẢN TRỊ KHO DƯỢC & HẠN DÙNG THÔNG MINH FEFO (MOD-INV)

#### FR-INV-01 [`VERIFIED`]: Quản lý Tồn kho 3 Tầng Thời gian thực (SWL 2.5)
- **Tác nhân:** Toàn hệ thống (POS, Online, Kho).
- **Mô tả:** Tính toán và cập nhật liên tục 3 chỉ số số lượng trên từng sản phẩm và từng lô:
  $$\text{Available (Khả dụng)} = \text{On-Hand (Thực tế)} - \text{Reserved (Đang giữ chỗ Online)}$$
- **Quy tắc:** Bán tại quầy POS trừ trực tiếp `On-Hand`; Đặt hàng Online tăng `Reserved`; Shipper mang hàng đi trừ `On-Hand` và giảm `Reserved`.
- **Mã nguồn liên quan:** `InventoryServlet.java`, `InventoryDAO.java`, `inventory-list.jsp`.

#### FR-INV-02 [`VERIFIED`]: Quản lý Vòng đời & Trạng thái Lô kho (SWL 2.5 / UC25, UC26)
- **Tác nhân:** Hệ thống tự động & Quản trị viên.
- **Mô tả:** Quản lý chi tiết từng lô thuốc trong `inventory_batches` theo các trạng thái:
  - `ACTIVE`: Lô còn hạn, hoạt động bình thường.
  - `NEAR_EXPIRY`: Lô sắp hết hạn trong 30, 60, 90 ngày.
  - `EXPIRED`: Lô đã quá hạn sử dụng, **tự động khóa cấm bán**.
  - `LOCKED`: Lô bị khóa thủ công do nghi ngờ lỗi bao bì/thu hồi.
  - `DEPLETED`: Lô đã bán hết tồn kho (`quantity = 0`).
- **Mã nguồn liên quan:** `InventoryServlet.java`, `InventoryDAO.java`, `inventory-batch.jsp`.

#### FR-INV-03 [`VERIFIED`]: Hệ thống Cảnh báo Tồn kho Thông minh (UC25, UC26)
- **Tác nhân:** Chủ nhà thuốc, Dược sĩ quầy.
- **Mô tả:** Tự động lọc và hiển thị cảnh báo đỏ/vàng trên bảng điều khiển:
  - Cảnh báo tồn dưới định mức an toàn tối thiểu (`min_stock_alert`).
  - Cảnh báo lô thuốc cận hạn sử dụng (`near_expiry_alert`).
  - Cho phép cấu hình ngưỡng cảnh báo linh hoạt trong `inventory_alert_settings`.
- **Mã nguồn liên quan:** `InventoryAlertServlet.java`, `InventoryAlertDAO.java`, `inventory-alerts.jsp`, `inventory-alert-settings.jsp`.

#### FR-INV-04 [`VERIFIED`]: Điều chỉnh Tồn kho có Kiểm toán (Inventory Adjustment) (SWL 2.6)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** Xử lý tăng/giảm kho do vỡ, ẩm mốc, hết hạn tiêu hủy hoặc điều chỉnh sai số. Bắt buộc ghi nhận lý do và lưu vết vào `inventory_adjustments` và `inventory_movements`.
- **Mã nguồn liên quan:** `InventoryAdjustmentServlet.java`, `InventoryAdjustmentDAO.java`, `inventory-adjustments.jsp`, `inventory-adjustment-form.jsp`.

#### FR-INV-05 [`VERIFIED`]: Kiểm kê Kho & Đối soát Định kỳ (Stocktake) (SWL 2.7)
- **Tác nhân:** Chủ nhà thuốc, Nhân viên kiểm đếm.
- **Mô tả:** Tạo đợt kiểm kê, nhập số lượng đếm thực tế, tính chênh lệch so với số liệu phần mềm, duyệt biên bản kiểm kê để tự động cân bằng kho.
- **Mã nguồn liên quan:** `StocktakeServlet.java`, `StocktakeDAO.java`, `stocktake-list.jsp`, `stocktake-detail.jsp`.

---

### PHÂN HỆ 05: BÁN LẺ TẠI QUẦY POS & KIỂM SOÁT ĐƠN THUỐC (MOD-POS)

#### FR-POS-01 [`VERIFIED`]: Giao diện Bán lẻ Tốc độ cao & Quét Barcode (SWL 2.3 / UC21)
- **Tác nhân:** Dược sĩ quầy (`NHAN_VIEN`).
- **Mô tả:** Tra cứu thuốc cực nhanh theo tên thương mại, hoạt chất hoặc quét mã vạch bằng máy quét quang học. Thêm sản phẩm vào giỏ POS trong 1 thao tác.
- **Mã nguồn liên quan:** `PosServlet.java`, `PosDAO.java`, `pos/dashboard.jsp`.

#### FR-POS-02 [`VERIFIED`]: Thuật toán Tự động Nhặt Lô theo FEFO (UC24)
- **Tác nhân:** Hệ thống tự động khi tạo đơn POS.
- **Mô tả:** Khi nhân viên nhập số lượng bán, hệ thống tự động quét các lô còn hạn của thuốc đó và phân bổ theo thứ tự hạn dùng gần nhất trước (`sale_item_batch_allocations`).
- **Ràng buộc:** Khóa dòng bằng `SELECT ... FOR UPDATE` trong JDBC Transaction; chặn giao dịch nếu tổng tồn khả dụng không đủ.

#### FR-POS-03 [`PARTIALLY IMPLEMENTED`]: Kiểm soát Đơn thuốc Kê đơn Rx (UC28)
- **Tác nhân:** Dược sĩ quầy.
- **Mô tả:** Khi giỏ hàng có thuốc thuộc nhóm `THUOC_KE_DON`, hệ thống hiển thị cảnh báo đỏ và mở popup bắt buộc nhập thông tin đơn thuốc: Họ tên Bác sĩ, Cơ sở khám bệnh/Bệnh viện, Họ tên Bệnh nhân, Chẩn đoán. Thông tin lưu vào bảng `prescriptions`.
- **Hiện trạng:** Đã có form nhập và bảng CSDL; chưa có chức năng chụp ảnh đơn thuốc bằng camera hoặc quét OCR.
- **Mã nguồn liên quan:** `PosServlet.java`, `PosDAO.java`, `pos/dashboard.jsp`.

#### FR-POS-04 [`VERIFIED`]: Thanh toán Quầy & Ghi nhận Doanh thu (UC22)
- **Tác nhân:** Dược sĩ quầy.
- **Mô tả:** Hỗ trợ thanh toán Tiền mặt (tự động tính tiền thừa trả khách) và Chuyển khoản VietQR tĩnh. Lưu giao dịch vào `sale_transactions` và `sale_items`.

#### FR-POS-05 [`PARTIALLY IMPLEMENTED`]: Xuất Hóa đơn Bán lẻ & In Biên lai GPP (UC23)
- **Tác nhân:** Dược sĩ quầy.
- **Mô tả:** Tạo bản ghi `receipts` và hỗ trợ in biên lai chứa thông tin nhà thuốc, dược sĩ, danh mục thuốc, số lô, hạn dùng, liều dùng.
- **Hiện trạng:** Đang dùng lệnh in trình duyệt `window.print()`; chưa tích hợp máy in nhiệt chuyên dụng khổ K80 qua cổng USB/LAN.
- **Mã nguồn liên quan:** `pos/pos-detail.jsp`.

---

### PHÂN HỆ 06: CỬA HÀNG TRỰC TUYẾN & ĐẶT HÀNG E-COMMERCE (MOD-ECO)

#### FR-ECO-01 [`VERIFIED`]: Tra cứu Sản phẩm & Chặn Bán Online Thuốc Rx (SWL 2.1 / UC03)
- **Tác nhân:** Khách hàng.
- **Mô tả:** Tìm kiếm thuốc theo danh mục, mức giá; xem công dụng, thành phần, giá niêm yết.
- **Ràng buộc pháp lý:** Đối với thuốc có `product_type = 'THUOC_KE_DON'`, hệ thống vô hiệu hóa nút "Thêm vào giỏ", hiển thị thông báo "Thuốc kê đơn - Vui lòng mua trực tiếp tại quầy thuốc theo đơn bác sĩ".
- **Mã nguồn liên quan:** `HomeServlet.java`, `ProductServlet.java`, `home.jsp`, `product-detail.jsp`.

#### FR-ECO-02 [`VERIFIED`]: Quản lý Giỏ hàng Mua sắm (UC04)
- **Tác nhân:** Khách hàng đã đăng nhập.
- **Mô tả:** Thêm thuốc vào giỏ, cập nhật số lượng, xóa khỏi giỏ. Kiểm tra thời gian thực với `available_quantity`.
- **Mã nguồn liên quan:** `CartServlet.java`, `CartDAO.java`, `cart.jsp`.

#### FR-ECO-03 [`VERIFIED`]: Đặt hàng & Cơ chế Giữ kho Tự động (Reservation) (SWL 2.1)
- **Tác nhân:** Khách hàng.
- **Mô tả:** Nhập địa chỉ nhận hàng, chọn phương thức thanh toán (`COD` hoặc `VNPAY`). Ngay khi đặt hàng thành công:
  - Tạo đơn hàng `online_orders` với trạng thái `PENDING_CONFIRMATION` hoặc `AWAITING_PAYMENT`.
  - Tự động tạo bản ghi trong `inventory_reservations` và tăng `reserved_quantity` để giữ hàng.
- **Mã nguồn liên quan:** `OnlineOrderServlet.java`, `OnlineOrderDAO.java`, `checkout.jsp`.

#### FR-ECO-04 [`VERIFIED`]: Tích hợp Thanh toán Trực tuyến VNPAY Sandbox (UC05)
- **Tác nhân:** Khách hàng.
- **Mô tả:** Chuyển hướng sang cổng VNPAY với chữ ký bảo mật `HMAC-SHA512`. Xử lý kết quả callback:
  - Nếu thành công (`vnp_ResponseCode == "00"`): Cập nhật đơn thành `PAID` / `PROCESSING`, lưu giao dịch vào `online_payments`.
  - Nếu thất bại / hủy bỏ: Cập nhật `PAYMENT_FAILED`, tự động giải phóng bản ghi trong `inventory_reservations` (nhả kho).
- **Mã nguồn liên quan:** `VnpayPaymentServlet.java`, `VnpayPaymentDAO.java`.

---

### PHÂN HỆ 07: ĐIỀU PHỐI ĐÓNG GÓI & GIAO VẬN (MOD-FUL)

#### FR-FUL-01 [`VERIFIED`]: Tiếp nhận & Đóng gói Đơn Online tại Quầy (SWL 2.2 / UC06)
- **Tác nhân:** Dược sĩ quầy (`NHAN_VIEN`).
- **Mô tả:** Xem danh sách đơn online mới, bấm xác nhận đơn (`CONFIRM`), nhặt thuốc theo đúng đơn, đóng gói niêm phong và chuyển trạng thái đơn sang `READY_FOR_DELIVERY`.
- **Mã nguồn liên quan:** `OnlineFulfillmentServlet.java`, `OnlineFulfillmentDAO.java`, `staff/online-order-list.jsp`, `staff/online-order-detail.jsp`.

#### FR-FUL-02 [`VERIFIED`]: Hàng đợi Giao hàng & Điều phối Shipper (SWL 2.2 / UC07)
- **Tác nhân:** Nhân viên giao hàng (`NHAN_VIEN_GIAO_HANG`).
- **Mô tả:** Shipper xem danh sách đơn sẵn sàng giao trong `delivery-list`, chọn đơn và bấm "Nhận đơn đi giao" (`PICKUP`).
- **Quy tắc trừ kho vật lý:** Khi đơn chuyển sang `SHIPPING`, hệ thống chính thức trừ tồn kho vật lý `on_hand_quantity` và giải phóng `inventory_reservations`. Ghi log `SHIP_ONLINE` vào `inventory_movements`.
- **Mã nguồn liên quan:** `DeliveryServlet.java`, `DeliveryDAO.java`, `shipper/delivery-list.jsp`, `shipper/delivery-detail.jsp`.

#### FR-FUL-03 [`VERIFIED`]: Cập nhật Kết quả Giao hàng & Hoàn kho (SWL 2.2)
- **Tác nhân:** Shipper, Dược sĩ quầy.
- **Mô tả:**
  - Nếu giao thành công: Chuyển trạng thái đơn sang `DELIVERED`, xác nhận thu tiền mặt COD (nếu có).
  - Nếu giao thất bại: Shipper chọn lý do (Không liên lạc được, Khách từ chối nhận). Thuốc mang về quầy được Dược sĩ kiểm tra và bấm hoàn kho: cộng lại số lượng vào đúng số lô ban đầu.

---

### PHÂN HỆ 08: BÁO CÁO THỐNG KÊ & PHÂN TÍCH KINH DOANH (MOD-REP)

#### FR-REP-01 [`VERIFIED`]: Bảng Điều khiển Quản trị (Executive Dashboard) (UC15)
- **Tác nhân:** Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`).
- **Mô tả:** Hiển thị tổng quan doanh thu hôm nay, số hóa đơn xuất, số đơn online chờ xử lý, widget cảnh báo thuốc sắp hết hạn và thuốc dưới định mức tồn.
- **Mã nguồn liên quan:** `AdminServlet.java`, `admin/dashboard.jsp`.

#### FR-REP-02 [`VERIFIED`]: Báo cáo Doanh thu & Lợi nhuận Thuần (UC16)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** Lọc doanh thu theo khoảng thời gian tùy chọn; phân tích doanh thu theo kênh bán (POS vs Online) và theo phương thức thanh toán (Tiền mặt, VNPAY, Chuyển khoản); tính toán lãi gộp dựa trên giá vốn thực tế của các lô đã xuất bán.
- **Mã nguồn liên quan:** `ReportServlet.java`, `ReportDAO.java`, `admin/reports.jsp`.

#### FR-REP-03 [`VERIFIED`]: Báo cáo Giá trị Tồn kho & Sản phẩm Bán chạy (UC16)
- **Tác nhân:** Chủ nhà thuốc.
- **Mô tả:** Thống kê tổng vốn tồn kho, top 10 sản phẩm bán chạy nhất, danh sách mặt hàng chậm luân chuyển (Slow-moving).

---

### PHÂN HỆ 09: CHĂM SÓC KHÁCH HÀNG & HỒ SƠ SỨC KHỎE (MOD-CRM)

#### FR-CRM-01 [`VERIFIED`]: Quản lý Hồ sơ Khách hàng (Customer Profiles) (UC18)
- **Tác nhân:** Khách hàng, Dược sĩ quầy.
- **Mô tả:** Quản lý thông tin họ tên, số điện thoại, ngày sinh, địa chỉ, lịch sử đơn hàng. Tra cứu nhanh khách hàng tại quầy POS qua số điện thoại.
- **Mã nguồn liên quan:** `ProfileServlet.java`, `CustomerProfileDAO.java`, `customer/profile.jsp`.

#### FR-CRM-02 [`PARTIALLY IMPLEMENTED`]: Tích điểm Khách hàng Thân thiết (UC20)
- **Tác nhân:** Khách hàng, Dược sĩ quầy.
- **Mô tả:** Tích điểm tự động theo tỷ lệ giá trị hóa đơn; sử dụng điểm đổi voucher chiết khấu.
- **Hiện trạng:** Bảng CSDL đã có trường điểm tích lũy; logic đổi điểm giảm giá trên màn hình POS chưa được kích hoạt hoàn thiện.

#### FR-CRM-03 [`PARTIALLY IMPLEMENTED`]: Hồ sơ Tiền sử Dị ứng & Bệnh án Bệnh nhân (UC18)
- **Tác nhân:** Dược sĩ quầy có thẩm quyền chuyên môn.
- **Mô tả:** Ghi nhận tiền sử dị ứng thuốc và bệnh lý nền khi khách đồng ý để cảnh báo tương tác khi mua thuốc.
- **Hiện trạng:** Đã thiết kế schema; giao diện cảnh báo tương tác trực tiếp trên POS chưa hoàn thiện.

---

### PHÂN HỆ 10: MỞ RỘNG TUÂN THỦ GPP, LIÊN THÔNG DƯỢC & AI (MOD-EXT)

#### FR-EXT-01 [`OUT-OF-SCOPE`]: Cảnh báo Tương tác Thuốc bằng Gemini AI (DDI) (UC31)
- **Mô tả:** Gửi danh sách hoạt chất lên Gemini API để phân tích mức độ tương tác và đưa ra khuyến cáo chuyên môn cho Dược sĩ.
- **Trạng thái:** Thuộc Roadmap Phase 2; chưa có code tích hợp API trong codebase hiện tại.

#### FR-EXT-02 [`OUT-OF-SCOPE`]: Dự báo Nhu cầu Nhập hàng bằng AI (UC17)
- **Mô tả:** Phân tích dữ liệu lịch sử bán hàng theo mùa để gợi ý số lượng đặt mua PO.
- **Trạng thái:** Thuộc Roadmap Phase 2.

#### FR-EXT-03 [`OUT-OF-SCOPE`]: Đồng bộ Cổng Dược Quốc gia (DAV API) (UC32)
- **Mô tả:** Tự động gửi hóa đơn bán lẻ và phiếu nhập kho lên CSDL Dược Quốc gia của Bộ Y Tế.
- **Trạng thái:** Thuộc Roadmap Phase 2.

#### FR-EXT-04 [`OUT-OF-SCOPE`]: Quản lý Ca Bán hàng & Bàn giao Két tiền (UC30)
- **Mô tả:** Mở ca, chốt doanh thu tiền mặt cuối ca, đối soát và bàn giao ca làm việc giữa các dược sĩ.
- **Trạng thái:** Thuộc Roadmap Phase 2.

#### FR-EXT-05 [`OUT-OF-SCOPE`]: Đổi trả Hàng & Hoàn tiền theo Chuẩn GPP (UC29)
- **Mô tả:** Tiếp nhận thuốc đổi trả từ khách hàng, kiểm định điều kiện bảo quản và hoàn tiền.
- **Trạng thái:** Thuộc Roadmap Phase 2.

---

## 5. MA TRẬN TRUY XUẤT YÊU CẦU CHỨC NĂNG (REQUIREMENTS TRACEABILITY MATRIX - RTM)

Bảng dưới đây ánh xạ 33 Use Cases sang các Yêu cầu Chức năng (FR) và thành phần mã nguồn thực tế:

| Use Case ID | Tên Use Case | Mã Yêu cầu Chức năng (FR) | Trạng thái Triển khai | Controller / Servlet | JSP View |
|:---:|:---|:---|:---:|:---|:---|
| **UC01** | Đăng ký tài khoản | `FR-SYS-01`, `FR-SYS-02` | 🟢 `VERIFIED` | `AuthenController` | `register.jsp`, `verify-email.jsp` |
| **UC02** | Đăng nhập hệ thống | `FR-SYS-03`, `FR-SYS-04` | 🟢 `VERIFIED` | `AuthenController` | `login.jsp`, `forgot-password.jsp` |
| **UC03** | Duyệt & tìm kiếm thuốc | `FR-ECO-01` | 🟢 `VERIFIED` | `HomeServlet`, `ProductServlet` | `home.jsp`, `products.jsp` |
| **UC04** | Quản lý giỏ hàng online | `FR-ECO-02` | 🟢 `VERIFIED` | `CartServlet` | `customer/cart.jsp` |
| **UC05** | Đặt hàng & Thanh toán VNPAY | `FR-ECO-03`, `FR-ECO-04` | 🟢 `VERIFIED` | `OnlineOrderServlet`, `VnpayPaymentServlet` | `checkout.jsp`, `order-list.jsp` |
| **UC06** | Xử lý đóng gói đơn online | `FR-FUL-01` | 🟢 `VERIFIED` | `OnlineFulfillmentServlet` | `staff/online-order-list.jsp` |
| **UC07** | Giao hàng tận nơi (Shipper) | `FR-FUL-02`, `FR-FUL-03` | 🟢 `VERIFIED` | `DeliveryServlet` | `shipper/delivery-list.jsp` |
| **UC08** | Đăng ký chuỗi nhà thuốc | `FR-SYS-06` | 🔴 `OUT-OF-SCOPE` | N/A (Mô hình Single Tenant) | N/A |
| **UC09** | Quản lý nhân viên | `FR-SYS-05` | 🟢 `VERIFIED` | `StaffAccountServlet` | `admin/staff-account-list.jsp` |
| **UC10** | Quản lý danh mục thuốc | `FR-CAT-01`, `FR-CAT-02` | 🟢 `VERIFIED` | `AdminServlet`, `ProductServlet` | `admin/product-list.jsp` |
| **UC11** | Quản lý nhà cung cấp | `FR-CAT-03` | 🟢 `VERIFIED` | `AdminServlet` | `admin/supplier-list.jsp` |
| **UC12** | Nhập kho theo Lô & HSD | `FR-PUR-02`, `FR-INV-02` | 🟢 `VERIFIED` | `GoodsReceiptServlet` | `admin/goods-receipt-form.jsp` |
| **UC13** | Tạo & Duyệt đơn mua PO | `FR-PUR-01` | 🟢 `VERIFIED` | `PurchaseOrderServlet` | `admin/purchase-order-form.jsp` |
| **UC14** | Theo dõi đơn mua hàng PO | `FR-PUR-01` | 🟢 `VERIFIED` | `PurchaseOrderServlet` | `admin/purchase-order-list.jsp` |
| **UC15** | Bảng điều khiển Dashboard | `FR-REP-01` | 🟢 `VERIFIED` | `AdminServlet` | `admin/dashboard.jsp` |
| **UC16** | Báo cáo doanh thu & tồn kho | `FR-REP-02`, `FR-REP-03` | 🟢 `VERIFIED` | `ReportServlet` | `admin/reports.jsp` |
| **UC17** | Dự báo mua hàng bằng AI | `FR-EXT-02` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC18** | Quản lý hồ sơ bệnh nhân | `FR-CRM-01`, `FR-CRM-03` | 🟡 `PARTIAL` | `ProfileServlet` | `customer/profile.jsp` |
| **UC19** | Trả hàng cho nhà cung cấp | `FR-PUR-03` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC20** | Khuyến mãi & Tích điểm | `FR-CRM-02` | 🟡 `PARTIAL` | `PosServlet` (Schema ready) | N/A |
| **UC21** | Bán hàng quầy POS & Quét mã | `FR-POS-01` | 🟢 `VERIFIED` | `PosServlet` | `pos/dashboard.jsp` |
| **UC22** | Thanh toán quầy Tiền mặt/QR | `FR-POS-04` | 🟢 `VERIFIED` | `PosServlet` | `pos/dashboard.jsp` |
| **UC23** | In hóa đơn biên lai GPP | `FR-POS-05` | 🟡 `PARTIAL` | `PosServlet` (Web Print) | `pos/pos-detail.jsp` |
| **UC24** | Trừ kho tự động theo FEFO | `FR-POS-02`, `FR-INV-01` | 🟢 `VERIFIED` | `PosServlet` (PosDAO) | `pos/dashboard.jsp` |
| **UC25** | Cảnh báo tồn kho tối thiểu | `FR-INV-03` | 🟢 `VERIFIED` | `InventoryAlertServlet` | `admin/inventory-alerts.jsp` |
| **UC26** | Cảnh báo cận hạn sử dụng | `FR-INV-03` | 🟢 `VERIFIED` | `InventoryAlertServlet` | `admin/inventory-alerts.jsp` |
| **UC27** | Quy đổi đơn vị bán lẻ | `FR-CAT-04` | 🟡 `PARTIAL` | Đã có schema DB | Chưa có UI POS |
| **UC28** | Lưu thông tin đơn thuốc Rx | `FR-POS-03` | 🟡 `PARTIAL` | `PosServlet` (Form sẵn) | `pos/dashboard.jsp` |
| **UC29** | Đổi trả thuốc từ khách hàng | `FR-EXT-05` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC30** | Quản lý ca & Giao két tiền | `FR-EXT-04` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC31** | AI kiểm tra tương tác thuốc | `FR-EXT-01` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC32** | Đồng bộ Cổng Dược QG (DAV) | `FR-EXT-03` | 🔴 `OUT-OF-SCOPE` | N/A (Roadmap Phase 2) | N/A |
| **UC33** | Nhật ký kiểm toán kho | `FR-INV-06` | 🟢 `VERIFIED` | `InventoryServlet` | `admin/inventory-history.jsp` |

---

## 6. TÀI LIỆU LIÊN QUAN (RELATED DOCUMENTS)

- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) — Tài liệu yêu cầu nghiệp vụ nền tảng.
- [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) — Ma trận ranh giới phạm vi chi tiết.
- [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md) — Danh mục 10 phân hệ chức năng.
- [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) & [`02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md) — Quy chuẩn điều hành dự án và AI.
- [`05_Development/Pharma_Flow-main/db_vi_full.sql`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/db_vi_full.sql) — CSDL thực tế 30 bảng.

---

## 7. CÁC VẤN ĐỀ CẦN XÁC NHẬN (OPEN QUESTIONS & DECISION POINTS)

| Mã Điểm | Vấn đề Kỹ thuật Cần Quyết định | Hiện trạng Triển khai | Đề xuất của Nhóm Phân tích (SA Proposal) | Trạng thái |
| :---: | :--- | :--- | :--- | :---: |
| **OQ-FR-01** | **Xác thực Đơn thuốc khi Bán POS (`FR-POS-03`):** Có bắt buộc người bán phải chụp ảnh đơn thuốc bằng webcam/điện thoại hay chỉ cần nhập thông tin dạng text (Tên bác sĩ, viện, mã đơn)? | Hiện tại form POS chỉ hỗ trợ nhập text fields và lưu vào bảng `prescriptions`. | Đề xuất: Trong v1.0 giữ nguyên form nhập text bắt buộc để giảm độ phức tạp; bổ sung upload ảnh đơn thuốc trong Phase 2. | `PENDING CONFIRMATION` |
| **OQ-FR-02** | **Cơ chế In Hóa đơn POS (`FR-POS-05`):** Có cần tích hợp thư viện điều khiển máy in nhiệt ESC/POS chuyên dụng (khổ giấy 80mm) qua Web-Serial API hay giữ lệnh `window.print()`? | Đang dùng CSS `@media print` và lệnh JavaScript `window.print()`. | Đề xuất: Giữ `window.print()` chuẩn Web Print cho đồ án môn học, đảm bảo chạy độc lập trên mọi trình duyệt mà không cần cài driver máy in đặc thù. | `PENDING CONFIRMATION` |
| **OQ-FR-03** | **Cơ chế Xử lý Thuốc Cận hạn khi Bán POS (`FR-INV-02`):** Lô thuốc được đánh dấu `NEAR_EXPIRY` (ví dụ còn 15 ngày hết hạn) có được phép bán tại quầy kèm cảnh báo hay phải chặn hoàn toàn? | Hệ thống hiện chỉ chặn tuyệt đối khi thuốc đã quá hạn (`EXPIRED`). Thuốc cận hạn vẫn xuất theo FEFO kèm cảnh báo màu vàng. | Đề xuất: Cho phép bán kèm thông báo xác nhận Dược sĩ đã tư vấn kỹ cho bệnh nhân về liệu trình sử dụng thuốc trước ngày hết hạn. | `PENDING CONFIRMATION` |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu `02_FUNCTIONAL_REQUIREMENTS.md` là căn cứ kỹ thuật chính thức để nghiệm thu tính năng phần mềm. Mọi sự thay đổi về hành vi hoặc logic chức năng phải được cập nhật đồng bộ vào tài liệu này và mã nguồn tương ứng.
