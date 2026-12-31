# MA TRẬN PHÂN QUYỀN VAI TRÒ HỆ THỐNG PHARMAFLOW (04_ROLES_PERMISSIONS)
### ROLES & PERMISSIONS MATRIX (RPM)
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-REQ-RPM-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Tác giả (Authors)** | Senior System Analyst & Software Architect (Group 3) |
| **Ngày ban hành** | 26/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - `01_Planning/01_Project_Overview.md` (Mục 3: Đối tượng sử dụng)<br>- `01_Planning/02_PROJECT_SCOPE.md` (Mục 7: Ma trận chức năng)<br>- `01_Planning/03_MODULE_LIST.md` (Mục 4: Access Control Matrix)<br>- `00_police/01_README.md` & `02_AI_INSTRUCTIONS.md`<br>- `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>- `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`<br>- `05_Development/Pharma_Flow-main/db_vi_full.sql` (Bảng `roles`, `users`, `staff_profiles`) |

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | 26/09/2026 | Nhóm SA G3 | Dự thảo phân vai ban đầu theo 3 nhóm người dùng | Bản nháp kỹ thuật |
| **v0.5** | 16/10/2026 | Nhóm SA G3 | Bổ sung vai trò Nhân viên giao hàng (`NHAN_VIEN_GIAO_HANG`) và quy tắc bảo mật báo cáo tài chính | Bản xem xét kỹ thuật |
| **v1.0** | 26/10/2026 | Senior SA & Solution Architect | Chuẩn hóa toàn bộ ma trận phân quyền 4 vai trò trên 10 phân hệ nghiệp vụ; gắn nhãn `[VERIFIED]`, `[PROPOSED]`, `[PENDING CONFIRMATION]`; đối chiếu với Servlet Filter và mã nguồn thực tế | Trình duyệt Hội đồng |

---

## 1. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu **Ma trận Phân quyền Vai trò (Roles & Permissions Matrix — RPM)** này xác lập cấu trúc bảo mật phân quyền theo vai trò (Role-Based Access Control — RBAC) của hệ thống **PharmaFlow**.

Tài liệu là cơ sở pháp lý và kỹ thuật nhằm:
1. Đảm bảo nguyên tắc phân tách trách nhiệm (*Separation of Duties*), ngăn ngừa xung đột quyền lợi giữa khâu quản lý tài chính, khâu nhập hàng và khâu bán lẻ tại quầy.
2. Ngăn chặn tuyệt đối việc nhân viên bán hàng truy cập dữ liệu giá vốn và báo cáo lợi nhuận của chủ nhà thuốc.
3. Hướng dẫn lập trình viên cấu hình đúng quyền hạn tại tầng Servlet Controller / Filter và hiển thị menu điều hướng tương ứng trên giao diện JSP.
4. Cung cấp bảng đối soát quyền hạn phục vụ kiểm toán bảo mật và thanh tra chuẩn GPP.

---

## 2. PHẠM VI ÁP DỤNG (SCOPE)

Mô hình phân quyền này áp dụng trên toàn bộ 4 vai trò người dùng trong hệ thống PharmaFlow, bao quát 10 phân hệ chức năng từ giao diện người dùng (JSP Views), đường dẫn tác vụ (URL Patterns) đến các thao tác dữ liệu (CRUD Operations) trong cơ sở dữ liệu MySQL.

---

## 3. DANH MỤC VAI TRÒ NGƯỜI DÙNG (ROLES SPECIFICATION)

Hệ thống PharmaFlow được chuẩn hóa dựa trên **4 vai trò người dùng chính thức** (được lưu trữ tại bảng `roles` với khóa ngoại liên kết tới bảng `users`):

```
┌────────────────────────────────────────────────────────────────────────┐
│                   HỆ THỐNG 4 VAI TRÒ NGƯỜI DÙNG CHUẨN                  │
├─────────┬──────────────────────┬───────────────────────────────────────┤
│ Mã Role │ Tên Vai trò          │ Mô tả Vị trí & Quyền hạn Tổng quát    │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-01 │ CHU_QUAN_QUAN_TRI    │ Chủ nhà thuốc / Quản trị viên tối cao │
│         │ (Pharmacy Owner)     │ Toàn quyền quản trị nhân sự, phê duyệt│
│         │                      │ PO, xem báo cáo tài chính, kiểm kê.   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-02 │ NHAN_VIEN            │ Dược sĩ / Nhân viên bán lẻ tại quầy   │
│         │ (Pharmacy Staff)     │ Bán hàng quầy POS, tiếp nhận đóng gói │
│         │                      │ đơn online, kiểm tra tồn kho & HSD.   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-03 │ NHAN_VIEN_GIAO_HANG  │ Nhân viên giao hàng tận nơi (Shipper) │
│         │ (Delivery Shipper)   │ Nhận đơn giao, cập nhật tiến độ giao, │
│         │                      │ thu tiền COD, hoàn trả đơn thất bại.  │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-04 │ KHACH_HANG           │ Khách hàng / Bệnh nhân mua trực tuyến │
│         │ (Online Customer)    │ Xem sản phẩm, đặt hàng online, thanh  │
│         │                      │ toán VNPAY, theo dõi lịch sử mua hàng.│
└─────────┴──────────────────────┴───────────────────────────────────────┘
```

---

## 4. DANH MỤC QUYỀN TÁC NGHIỆP CHI TIẾT (PERMISSIONS CATALOG)

Mỗi quyền tác nghiệp được định danh bằng mã: $\textbf{PERM-[MODULE]-[STT]}$:

### Nhóm 1: Quản trị Hệ thống & Nhân sự (MOD-SYS)
- `PERM-SYS-01` [`VERIFIED`]: Xem danh sách và chi tiết tài khoản nhân viên.
- `PERM-SYS-02` [`VERIFIED`]: Tạo mới tài khoản nhân viên quầy và nhân viên giao hàng.
- `PERM-SYS-03` [`VERIFIED`]: Cập nhật thông tin, thay đổi vai trò nhân viên.
- `PERM-SYS-04` [`VERIFIED`]: Khóa (`INACTIVE`) hoặc Kích hoạt (`ACTIVE`) tài khoản nhân viên.
- `PERM-SYS-05` [`VERIFIED`]: Đặt lại mật khẩu tài khoản nhân viên.
- `PERM-SYS-06` [`VERIFIED`]: Cập nhật thông tin hồ sơ cá nhân và tự đổi mật khẩu.

### Nhóm 2: Danh mục Dược phẩm & Đối tác (MOD-CAT)
- `PERM-CAT-01` [`VERIFIED`]: Xem danh mục sản phẩm thuốc và nhà cung cấp.
- `PERM-CAT-02` [`VERIFIED`]: Thêm mới, chỉnh sửa thông tin sản phẩm dược phẩm (Tên, hoạt chất, giá bán, nhóm Rx).
- `PERM-CAT-03` [`VERIFIED`]: Ngừng kinh doanh sản phẩm (Soft-delete / chuyển `is_active = FALSE`).
- `PERM-CAT-04` [`VERIFIED`]: Thêm mới, chỉnh sửa thông tin nhà cung cấp dược phẩm.
- `PERM-CAT-05` [`VERIFIED`]: Quản lý danh mục nhóm sản phẩm (Categories).

### Nhóm 3: Mua hàng & Nhập kho theo Lô (MOD-PUR)
- `PERM-PUR-01` [`VERIFIED`]: Xem danh sách và chi tiết các đơn mua hàng (PO).
- `PERM-PUR-02` [`VERIFIED`]: Tạo đơn mua hàng dự trù (Draft PO).
- `PERM-PUR-03` [`VERIFIED`]: **Phê duyệt chính thức đơn mua hàng PO (Chỉ dành riêng cho Chủ nhà thuốc).**
- `PERM-PUR-04` [`VERIFIED`]: Tiếp nhận hàng nhập kho, tạo phiếu nhập kho (`Goods Receipt`).
- `PERM-PUR-05` [`VERIFIED`]: Khai báo thông tin Số lô (Batch) và Hạn dùng (Expiry Date) khi nhập kho.

### Nhóm 4: Quản trị Kho Dược & Cảnh báo FEFO (MOD-INV)
- `PERM-INV-01` [`VERIFIED`]: Xem số lượng tồn kho 3 tầng (On-hand, Reserved, Available) của sản phẩm.
- `PERM-INV-02` [`VERIFIED`]: Xem danh sách chi tiết các lô thuốc và trạng thái hạn dùng (`inventory_batches`).
- `PERM-INV-03` [`VERIFIED`]: Nhận và xem danh sách cảnh báo tồn kho tối thiểu và cảnh báo thuốc cận hạn.
- `PERM-INV-04` [`VERIFIED`]: Cấu hình ngưỡng cảnh báo tồn kho và cận hạn (`inventory_alert_settings`).
- `PERM-INV-05` [`VERIFIED`]: Lập phiếu điều chỉnh số lượng tồn kho do vỡ, ẩm mốc, hết hạn (`Adjustment`).
- `PERM-INV-06` [`VERIFIED`]: Khởi tạo đợt kiểm kê kho (`Stocktake`) và nhập số lượng đếm thực tế.
- `PERM-INV-07` [`VERIFIED`]: **Phê duyệt cân bằng tồn kho sau kiểm kê (Chỉ dành riêng cho Chủ nhà thuốc).**
- `PERM-INV-08` [`VERIFIED`]: Xem nhật ký kiểm toán biến động kho toàn hệ thống (`inventory_movements`).

### Nhóm 5: Bán lẻ tại Quầy POS & Kiểm soát Đơn thuốc (MOD-POS)
- `PERM-POS-01` [`VERIFIED`]: Truy cập giao diện bán hàng quầy POS.
- `PERM-POS-02` [`VERIFIED`]: Quét mã vạch, tra cứu thuốc và thêm vào đơn bán lẻ.
- `PERM-POS-03` [`PARTIALLY IMPLEMENTED`]: Nhập và lưu thông tin đơn thuốc bác sĩ đối với thuốc kê đơn (`Rx`).
- `PERM-POS-04` [`VERIFIED`]: Thực hiện thanh toán tiền mặt và chuyển khoản VietQR.
- `PERM-POS-05` [`PARTIALLY IMPLEMENTED`]: Xuất hóa đơn bán lẻ và in biên lai GPP cho khách hàng.
- `PERM-POS-06` [`VERIFIED`]: Xem lịch sử các giao dịch bán lẻ tại quầy.

### Nhóm 6: Cửa hàng Trực tuyến & Đặt hàng E-Commerce (MOD-ECO)
- `PERM-ECO-01` [`VERIFIED`]: Xem danh mục sản phẩm hiển thị công khai trên website.
- `PERM-ECO-02` [`VERIFIED`]: Thêm sản phẩm không kê đơn vào giỏ hàng online.
- `PERM-ECO-03` [`VERIFIED`]: Đặt hàng trực tuyến và kích hoạt cơ chế giữ tồn kho (`Reservation`).
- `PERM-ECO-04` [`VERIFIED`]: Thực hiện thanh toán trực tuyến qua cổng VNPAY Sandbox.
- `PERM-ECO-05` [`VERIFIED`]: Xem lịch sử và theo dõi trạng thái đơn hàng của chính mình.
- `PERM-ECO-06` [`VERIFIED`]: Hủy đơn hàng trực tuyến khi đơn chưa bước vào giai đoạn vận chuyển.

### Nhóm 7: Điều phối Đóng gói & Giao vận (MOD-FUL)
- `PERM-FUL-01` [`VERIFIED`]: Xem danh sách đơn hàng trực tuyến cần xử lý (`online-order-list`).
- `PERM-FUL-02` [`VERIFIED`]: Bấm xác nhận đơn và thực hiện đóng gói niêm phong thuốc tại quầy.
- `PERM-FUL-03` [`VERIFIED`]: Chuyển trạng thái đơn sang sẵn sàng giao (`READY_FOR_DELIVERY`).
- `PERM-FUL-04` [`VERIFIED`]: Shipper nhận đơn giao hàng từ hàng đợi (`PICKUP`).
- `PERM-FUL-05` [`VERIFIED`]: Shipper cập nhật trạng thái giao hàng thành công (`DELIVERED`) hoặc thất bại (`DELIVERY_FAILED`).
- `PERM-FUL-06` [`VERIFIED`]: Dược sĩ quầy xác nhận nhận lại thuốc và hoàn kho đối với đơn giao thất bại.

### Nhóm 8: Báo cáo Thống kê & Phân tích Kinh doanh (MOD-REP)
- `PERM-REP-01` [`VERIFIED`]: Xem bảng điều khiển tổng quan doanh thu hôm nay (Dashboard).
- `PERM-REP-02` [`VERIFIED`]: **Xem báo cáo doanh thu tài chính theo khoảng thời gian (Chỉ Chủ nhà thuốc).**
- `PERM-REP-03` [`VERIFIED`]: **Xem báo cáo giá vốn hàng bán (COGS) và lợi nhuận gộp (Chỉ Chủ nhà thuốc).**
- `PERM-REP-04` [`VERIFIED`]: Xem báo cáo cơ cấu doanh thu theo kênh bán lẻ (POS vs Online) và theo phương thức thanh toán.
- `PERM-REP-05` [`VERIFIED`]: Xem báo cáo tổng giá trị tồn kho và danh mục thuốc bán chạy / quay vòng chậm.

### Nhóm 9: Chăm sóc Khách hàng & Hồ sơ Bệnh nhân (MOD-CRM)
- `PERM-CRM-01` [`VERIFIED`]: Tra cứu thông tin khách hàng tại quầy qua số điện thoại để gắn vào hóa đơn.
- `PERM-CRM-02` [`PARTIALLY IMPLEMENTED`]: Áp dụng tích điểm và đổi điểm giảm giá cho khách hàng tại quầy.
- `PERM-CRM-03` [`PARTIALLY IMPLEMENTED`]: Xem và cập nhật thông tin tiền sử dị ứng thuốc và bệnh mãn tính của bệnh nhân.

---

## 5. MA TRẬN PHÂN QUYỀN MA TRẬN CHÉO (ROLE-PERMISSION MATRIX)

Ký hiệu:  
- **`[X]` — Có quyền thực hiện (Granted)**  
- **`[–]` — Không có quyền (Denied — Bị chặn từ tầng Servlet Controller/Filter)**

| Mã Quyền | Tên Hành động Tác nghiệp | Chủ Nhà thuốc (`ROLE-01`) | Dược sĩ Quầy (`ROLE-02`) | Shipper (`ROLE-03`) | Khách hàng (`ROLE-04`) |
|:---|:---|:---:|:---:|:---:|:---:|
| **MOD-SYS: Quản trị Hệ thống** | | | | | |
| `PERM-SYS-01` | Xem danh sách nhân viên | **[X]** | [–] | [–] | [–] |
| `PERM-SYS-02` | Tạo tài khoản nhân viên | **[X]** | [–] | [–] | [–] |
| `PERM-SYS-03` | Cập nhật vai trò nhân viên | **[X]** | [–] | [–] | [–] |
| `PERM-SYS-04` | Khóa / Kích hoạt tài khoản | **[X]** | [–] | [–] | [–] |
| `PERM-SYS-05` | Đặt lại mật khẩu nhân viên | **[X]** | [–] | [–] | [–] |
| `PERM-SYS-06` | Đổi mật khẩu cá nhân | **[X]** | **[X]** | **[X]** | **[X]** |
| **MOD-CAT: Danh mục & Đối tác** | | | | | |
| `PERM-CAT-01` | Xem thông tin danh mục thuốc | **[X]** | **[X]** | [–] | **[X]** (Cửa hàng) |
| `PERM-CAT-02` | Thêm, sửa sản phẩm thuốc | **[X]** | [–] | [–] | [–] |
| `PERM-CAT-03` | Ngừng kinh doanh sản phẩm | **[X]** | [–] | [–] | [–] |
| `PERM-CAT-04` | Quản lý nhà cung cấp | **[X]** | [–] | [–] | [–] |
| `PERM-CAT-05` | Quản lý nhóm sản phẩm | **[X]** | [–] | [–] | [–] |
| **MOD-PUR: Mua hàng & Nhập kho** | | | | | |
| `PERM-PUR-01` | Xem đơn mua hàng (PO) | **[X]** | **[X]** | [–] | [–] |
| `PERM-PUR-02` | Tạo đơn mua hàng dự trù | **[X]** | **[X]** | [–] | [–] |
| `PERM-PUR-03` | **Phê duyệt đơn mua hàng PO** | **[X]** | **[–] (Cấm)** | [–] | [–] |
| `PERM-PUR-04` | Tiếp nhận hàng nhập kho | **[X]** | **[X]** | [–] | [–] |
| `PERM-PUR-05` | Nhập Số lô và Hạn dùng | **[X]** | **[X]** | [–] | [–] |
| **MOD-INV: Kho Dược & Cảnh báo** | | | | | |
| `PERM-INV-01` | Xem tồn kho 3 tầng | **[X]** | **[X]** | [–] | [–] |
| `PERM-INV-02` | Xem danh sách lô thuốc | **[X]** | **[X]** | [–] | [–] |
| `PERM-INV-03` | Xem cảnh báo tồn & cận hạn | **[X]** | **[X]** | [–] | [–] |
| `PERM-INV-04` | Cấu hình ngưỡng cảnh báo | **[X]** | [–] | [–] | [–] |
| `PERM-INV-05` | Lập phiếu điều chỉnh kho | **[X]** | [–] | [–] | [–] |
| `PERM-INV-06` | Khởi tạo đợt kiểm kê kho | **[X]** | **[X]** (Nhập đếm) | [–] | [–] |
| `PERM-INV-07` | **Duyệt cân bằng kiểm kê** | **[X]** | **[–] (Cấm)** | [–] | [–] |
| `PERM-INV-08` | Xem nhật ký kiểm toán kho | **[X]** | [–] | [–] | [–] |
| **MOD-POS: Bán lẻ tại Quầy** | | | | | |
| `PERM-POS-01` | Truy cập màn hình bán POS | [–] (Giám sát) | **[X]** | [–] | [–] |
| `PERM-POS-02` | Quét mã vạch bán hàng | [–] | **[X]** | [–] | [–] |
| `PERM-POS-03` | Nhập đơn thuốc kê đơn Rx | [–] | **[X]** | [–] | [–] |
| `PERM-POS-04` | Thu tiền mặt & VietQR | [–] | **[X]** | [–] | [–] |
| `PERM-POS-05` | In biên lai bán lẻ GPP | [–] | **[X]** | [–] | [–] |
| `PERM-POS-06` | Xem lịch sử giao dịch POS | **[X]** | **[X]** (Trong ca) | [–] | [–] |
| **MOD-ECO: Cửa hàng Trực tuyến** | | | | | |
| `PERM-ECO-01` | Duyệt sản phẩm online | **[X]** | **[X]** | **[X]** | **[X]** |
| `PERM-ECO-02` | Thêm vào giỏ hàng online | [–] | [–] | [–] | **[X]** |
| `PERM-ECO-03` | Đặt hàng & Giữ kho online | [–] | [–] | [–] | **[X]** |
| `PERM-ECO-04` | Thanh toán online VNPAY | [–] | [–] | [–] | **[X]** |
| `PERM-ECO-05` | Theo dõi đơn hàng cá nhân | [–] | [–] | [–] | **[X]** |
| **MOD-FUL: Đóng gói & Giao vận** | | | | | |
| `PERM-FUL-01` | Xem danh sách đơn online | **[X]** | **[X]** | [–] | [–] |
| `PERM-FUL-02` | Xác nhận & Đóng gói đơn | [–] | **[X]** | [–] | [–] |
| `PERM-FUL-03` | Bàn giao đơn cho Shipper | [–] | **[X]** | [–] | [–] |
| `PERM-FUL-04` | Shipper nhận đơn đi giao | [–] | [–] | **[X]** | [–] |
| `PERM-FUL-05` | Cập nhật kết quả giao hàng | [–] | [–] | **[X]** | [–] |
| `PERM-FUL-06` | Xác nhận hoàn kho đơn lỗi | [–] | **[X]** | [–] | [–] |
| **MOD-REP: Báo cáo Thống kê** | | | | | |
| `PERM-REP-01` | Xem Dashboard tổng quan | **[X]** | [–] | [–] | [–] |
| `PERM-REP-02` | **Xem báo cáo doanh thu** | **[X]** | **[–] (Cấm)** | **[–] (Cấm)** | **[–] (Cấm)** |
| `PERM-REP-03` | **Xem lãi gộp & giá vốn** | **[X]** | **[–] (Cấm)** | **[–] (Cấm)** | **[–] (Cấm)** |
| `PERM-REP-04` | Phân tích kênh bán lẻ | **[X]** | [–] | [–] | [–] |
| `PERM-REP-05` | Báo cáo vốn tồn kho | **[X]** | [–] | [–] | [–] |
| **MOD-CRM: Chăm sóc Khách hàng** | | | | | |
| `PERM-CRM-01` | Tra cứu khách hàng quầy | [–] | **[X]** | [–] | [–] |
| `PERM-CRM-02` | Tích & đổi điểm giảm giá | [–] | **[X]** | [–] | [–] |
| `PERM-CRM-03` | Xem tiền sử dị ứng thuốc | [–] | **[X]** | [–] | **[X]** (Hồ sơ mình) |

---

## 6. CƠ CHẾ BẢO MẬT PHÂN QUYỀN TẦNG KỸ THUẬT (SECURITY ENFORCEMENT)

### 6.1. Nguyên tắc Kiểm soát Phân quyền tại Backend
- Hệ thống **KHÔNG DỰA VÀO VIỆC ẨN NÚT BẤM** trên giao diện để bảo vệ tính năng.
- Mỗi Controller (Servlet) **PHẢI** kiểm tra quyền người dùng ngay tại dòng lệnh đầu tiên của phương thức `doGet` và `doPost`:

```java
// Ví dụ kiểm soát quyền Chủ nhà thuốc trong ReportServlet.java:
HttpSession session = request.getSession(false);
User currentUser = (session != null) ? (User) session.getAttribute("user") : null;

if (currentUser == null) {
    response.sendRedirect(request.getContextPath() + "/login");
    return;
}

if (!"CHU_QUAN_QUAN_TRI".equals(currentUser.getRoleCode())) {
    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập báo cáo tài chính.");
    return;
}
```

### 6.2. Phân vùng URL Theo Vai trò (URL Route Separation)
Cấu trúc định tuyến URL được phân định rạch ròi theo thư mục và vai trò:
- `/admin/*`: Dành riêng cho `CHU_QUAN_QUAN_TRI`.
- `/staff/*`: Dành cho `NHAN_VIEN` thực hiện đóng gói đơn hàng.
- `/pos/*`: Dành riêng cho `NHAN_VIEN` bán lẻ tại quầy.
- `/shipper/*`: Dành riêng cho `NHAN_VIEN_GIAO_HANG` nhận và giao đơn.
- `/customer/*` và `/cart`, `/checkout`: Dành cho `KHACH_HANG`.
- `/home`, `/products`, `/product-detail`: Công khai cho mọi đối tượng.

---

## 7. TÀI LIỆU LIÊN QUAN (RELATED DOCUMENTS)

- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) — Quy tắc nghiệp vụ nền tảng.
- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) — Đặc tả yêu cầu chức năng.
- [`02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md) — Tiêu chuẩn phi chức năng và bảo mật.
- [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) & [`02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md) — Quy chuẩn điều hành dự án.

---

## 8. CÁC VẤN ĐỀ CẦN XÁC NHẬN (OPEN QUESTIONS & DECISION POINTS)

| Mã Điểm | Vấn đề Phân quyền Cần Quyết định | Hiện trạng Triển khai | Đề xuất của Nhóm Phân tích (SA Proposal) | Trạng thái |
| :---: | :--- | :--- | :--- | :---: |
| **OQ-RPM-01** | **Chủ nhà thuốc có trực tiếp đứng bán quầy POS hay không?** Trong thực tế nhà thuốc tư nhân nhỏ, chủ nhà thuốc thường kiêm nhiệm luôn việc đứng quầy bán thuốc. | Màn hình POS hiện phân quyền cho `NHAN_VIEN`. Nếu chủ tiệm đăng nhập thì được điều hướng vào `/admin/dashboard`. | Đề xuất: Cho phép tài khoản `CHU_QUAN_QUAN_TRI` có thêm liên kết mở giao diện `/pos/dashboard` khi cần trực tiếp đứng quầy. | `PENDING CONFIRMATION` |
| **OQ-RPM-02** | **Quyền Hủy Đơn Hàng Online:** Nhân viên quầy có được quyền tự hủy đơn online của khách khi thấy thông tin đáng ngờ không, hay phải xin duyệt của Chủ tiệm? | Servlet hiện tại cho phép Dược sĩ quầy đổi trạng thái đơn sang `CANCELLED` nếu có lý do hợp lệ. | Đề xuất: Cho phép Dược sĩ quầy hủy đơn kèm lý do bắt buộc (ví dụ: khách hủy qua điện thoại, số điện thoại ảo) để nhả tồn kho kịp thời. | `PENDING CONFIRMATION` |
| **OQ-RPM-03** | **Phân quyền Xem Lịch sử Giao dịch POS:** Dược sĩ quầy có được xem lại các hóa đơn do Dược sĩ khác lập trong ca làm việc khác hay chỉ xem trong ca của mình? | Hiện tại servlet `PosServlet` hỗ trợ lọc theo ngày, cho phép nhân viên xem danh sách các hóa đơn đã xuất trong ngày. | Đề xuất: Cho phép nhân viên xem danh sách hóa đơn trong ngày để hỗ trợ khách quay lại kiểm tra biên lai; nhưng cấm xem báo cáo tổng hợp doanh thu/lợi nhuận ngày. | `PENDING CONFIRMATION` |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu `04_ROLES_PERMISSIONS.md` là căn cứ tối cao để cấu hình bộ lọc phân quyền (Authentication & Authorization Filters). Bất kỳ sự nới lỏng hay thay đổi quyền hạn nào đều phải có sự phê duyệt bằng văn bản của Chủ nhiệm dự án.
