# PHẠM VI DỰ ÁN PHARMAFLOW (02_PROJECT_SCOPE)
### XÁC ĐỊNH CÁC CHỨC NĂNG TRONG VÀ NGOÀI PHẠM VI DỰ ÁN
#### (In-Scope & Out-of-Scope Feature Analysis)

> **Mã tài liệu:** `01_Planning/02_PROJECT_SCOPE.md`  
> **Dự án:** PharmaFlow (ISP392 / IS2005 — Group 3)  
> **Phạm vi tài liệu:** Xác định rõ ràng những chức năng **ĐÃ TRIỂN KHAI** (In-Scope), những chức năng **CHƯA TRIỂN KHAI / NGOÀI PHẠM VI** (Out-of-Scope), và những chức năng **TRIỂN KHAI MỘT PHẦN** (Partially Implemented) trong dự án PharmaFlow.  
> **Tài liệu tham chiếu căn cứ:**  
> - `02_Requirement/PharmaFlow_Complete_Guide_FINAL.md`  
> - `02_Requirement/7mainflow/Description SWL 1.md` → `Description SWL 7.md`  
> - `02_Requirement/ISP392-IS2005-G3-REQ-UCS-v1.1.md` (UC01 → UC33)  
> - `07_Document - References/PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx`  
> - `07_Document - References/5.Business Rules _6.References & Regulatory Compliance (1).docx`  
> - `05_Development/Pharma_Flow-main/` (Mã nguồn thực tế)  
> **Ngày ban hành:** 26/10/2026 | **Phiên bản:** v1.0 — Baseline Release  

---

## MỤC LỤC

1. [Tổng quan Phương pháp Đánh giá Phạm vi](#1-tổng-quan-phương-pháp-đánh-giá-phạm-vi)
2. [Ma trận Tổng hợp Phạm vi (Scope Matrix)](#2-ma-trận-tổng-hợp-phạm-vi-scope-matrix)
3. [Phần A — Chức năng TRONG Phạm vi (IN-SCOPE)](#3-phần-a--chức-năng-trong-phạm-vi-in-scope)
4. [Phần B — Chức năng NGOÀI Phạm vi (OUT-OF-SCOPE)](#4-phần-b--chức-năng-ngoài-phạm-vi-out-of-scope)
5. [Phần C — Chức năng Triển khai MỘT PHẦN (PARTIALLY IMPLEMENTED)](#5-phần-c--chức-năng-triển-khai-một-phần-partially-implemented)
6. [Ánh xạ Use Case ↔ Mã nguồn (Traceability Matrix)](#6-ánh-xạ-use-case--mã-nguồn-traceability-matrix)
7. [Phân loại Chức năng theo Module Nghiệp vụ](#7-phân-loại-chức-năng-theo-module-nghiệp-vụ)
8. [Tổng kết & Khuyến nghị](#8-tổng-kết--khuyến-nghị)

---

## 1. TỔNG QUAN PHƯƠNG PHÁP ĐÁNH GIÁ PHẠM VI

### 1.1. Cách thức Đánh giá

Việc xác định phạm vi được thực hiện bằng phương pháp **Đối chiếu ba nguồn (Three-Source Cross-Verification)**:

```
  ┌──────────────────────┐
  │  TÀI LIỆU YÊU CẦU   │   UC01 → UC33 (Use Case Specification v1.1)
  │  (Requirements Docs) │   + Complete Guide FINAL
  └───────────┬──────────┘
              │ ① Đối chiếu
              ▼
  ┌──────────────────────┐
  │   THIẾT KẾ HỆ THỐNG  │   pharma.drawio (7 trang SWL)
  │   (Design Artifacts) │   + Sơ đồ luồng 7mainflow
  └───────────┬──────────┘
              │ ② Đối chiếu
              ▼
  ┌──────────────────────┐
  │  MÃ NGUỒN THỰC TẾ    │   Servlet Controllers, DAOs, Models, JSP Views
  │  (Actual Codebase)   │   trong 05_Development/Pharma_Flow-main/
  └──────────────────────┘
```

### 1.2. Tiêu chí Phân loại

| Trạng thái | Ký hiệu | Định nghĩa |
|:---|:---:|:---|
| **IN-SCOPE (Trong phạm vi)** | ✅ | Chức năng đã được triển khai đầy đủ, có Controller + DAO + Model + JSP View hoạt động. |
| **PARTIALLY (Một phần)** | ⚠️ | Chức năng có mã nguồn nhưng chưa đầy đủ nghiệp vụ hoặc thiếu một số thành phần. |
| **OUT-OF-SCOPE (Ngoài phạm vi)** | ❌ | Chức năng được đề cập trong tài liệu yêu cầu nhưng KHÔNG có mã nguồn triển khai. |

---

## 2. MA TRẬN TỔNG HỢP PHẠM VI (SCOPE MATRIX)

### 2.1. Bảng Tổng hợp Toàn bộ 33 Use Cases

| UC ID | Tên Use Case | Trạng thái | Bằng chứng Mã nguồn (Codebase Evidence) |
|:---:|:---|:---:|:---|
| **UC01** | Đăng ký & Đăng nhập bảo mật | ✅ | `AuthenController.java`, `UserDAO.java`, `VerificationTokenDAO.java` |
| **UC02** | Quản lý thông tin Khách hàng | ✅ | `ProfileServlet.java`, `CustomerProfileDAO.java` |
| **UC03** | Tìm kiếm & Duyệt sản phẩm | ✅ | `ProductServlet.java`, `HomeServlet.java`, `ProductDAO.java` |
| **UC04** | Quản lý Giỏ hàng | ✅ | `CartServlet.java`, `CartDAO.java`, `Cart.java`, `CartItem.java` |
| **UC05** | Đặt hàng trực tuyến | ✅ | `OnlineOrderServlet.java`, `OnlineOrderDAO.java`, `OnlineOrder.java` |
| **UC06** | Xem lịch sử Đơn hàng | ✅ | `OnlineOrderServlet.java` (action: `history`) |
| **UC07** | Theo dõi Đơn hàng trực tuyến | ✅ | `OnlineOrderServlet.java` (action: `detail/track`) |
| **UC08** | Đăng ký Nhà thuốc & Tạo Admin | ❌ | Không có Servlet/DAO cho Pharmacy Registration |
| **UC09** | Quản lý Tài khoản & Phân quyền Nhân viên | ✅ | `StaffAccountServlet.java`, `StaffAccountDAO.java`, `StaffProfile.java` |
| **UC10** | Quản lý Danh mục Thuốc | ✅ | `AdminServlet.java` (product CRUD), `ProductDAO.java`, `CategoryDAO.java` |
| **UC11** | Quản lý Nhà cung cấp | ✅ | `AdminServlet.java` (supplier module), `SupplierDAO.java`, `Supplier.java` |
| **UC12** | Nhận hàng Nhập kho theo Lô | ✅ | `GoodsReceiptServlet.java`, `GoodsReceiptDAO.java`, `GoodsReceipt.java` |
| **UC13** | Tạo, Duyệt & Gửi Đơn mua hàng (PO) | ✅ | `PurchaseOrderServlet.java`, `PurchaseOrderDAO.java`, `PurchaseOrder.java` |
| **UC14** | Theo dõi Đơn mua hàng | ✅ | `PurchaseOrderServlet.java` (action: `detail/status`) |
| **UC15** | Xem Dashboard Quản trị | ✅ | `ReportServlet.java`, `ReportDAO.java` |
| **UC16** | Xem Báo cáo Kinh doanh | ✅ | `ReportServlet.java`, `ReportDAO.java` |
| **UC17** | Xem dự báo Bán hàng bằng AI | ❌ | Không có tích hợp Gemini API cho forecasting |
| **UC18** | Quản lý Hồ sơ Bệnh nhân | ❌ | Không có Patient Profile management module |
| **UC19** | Trả hàng cho Nhà cung cấp | ❌ | Không có Supplier Return module |
| **UC20** | Cấu hình Khuyến mãi & Loyalty | ❌ | Không có Promotion/Loyalty module |
| **UC21** | Bán hàng tại Quầy POS | ✅ | `PosServlet.java`, `PosDAO.java`, `PosCartItem.java` |
| **UC22** | Thanh toán & Ghi nhận Giao dịch POS | ✅ | `PosServlet.java` (action: `checkout`), `SaleTransaction.java` |
| **UC23** | Xuất Hóa đơn / Biên lai Bán hàng | ⚠️ | Logic tích hợp trong POS; chưa có module in biên lai GPP độc lập |
| **UC24** | Trừ tồn kho theo FEFO | ✅ | `PosDAO.java`, `InventoryDAO.java` — logic FEFO tích hợp |
| **UC25** | Nhận Cảnh báo Tồn kho thấp | ✅ | `InventoryAlertServlet.java`, `InventoryAlertDAO.java` |
| **UC26** | Nhận Cảnh báo Thuốc sắp hết hạn | ✅ | `InventoryAlertServlet.java`, `InventoryAlertDAO.java` (NEAR_EXPIRY) |
| **UC27** | Quy đổi Đơn vị bán hàng | ⚠️ | Logic quy đổi trong `PosDAO.java`; thiếu UI cấu hình riêng |
| **UC28** | Ghi nhận Thông tin Đơn thuốc (Rx) | ⚠️ | Model `Prescription.java` tồn tại; luồng UI chưa hoàn thiện |
| **UC29** | Xử lý Đổi/Trả hàng Khách hàng | ❌ | Không có Customer Return/Refund module |
| **UC30** | Quản lý Ca làm việc & Giao ca | ❌ | Không có Shift Management module |
| **UC31** | Kiểm tra Tương tác Thuốc (DDI) | ❌ | Không có Drug Interaction checking module |
| **UC32** | Đồng bộ Dữ liệu với DAV quốc gia | ❌ | Không có tích hợp DAV |
| **UC33** | Quản lý Giấy phép & Tuân thủ Pháp lý | ❌ | Không có License/Compliance management |

### 2.2. Thống kê Tóm tắt

```
╔═══════════════════════════════════════════════════════════════╗
║              THỐNG KÊ PHẠM VI DỰ ÁN PHARMAFLOW               ║
╠═══════════════════════════════════════════════════════════════╣
║  ✅ IN-SCOPE (Đã triển khai đầy đủ):     21 / 33 = 63.6%    ║
║  ⚠️ PARTIALLY (Triển khai một phần):       3 / 33 =  9.1%    ║
║  ❌ OUT-OF-SCOPE (Chưa triển khai):        9 / 33 = 27.3%    ║
╠═══════════════════════════════════════════════════════════════╣
║  TỔNG CHỨC NĂNG CÓ THỂ HOẠT ĐỘNG:       24 / 33 = 72.7%    ║
╚═══════════════════════════════════════════════════════════════╝
```

---

## 3. PHẦN A — CHỨC NĂNG TRONG PHẠM VI (IN-SCOPE)

### 3.1. Module Xác thực & Quản lý Người dùng

#### ✅ UC01 — Đăng ký & Đăng nhập Bảo mật (Secure Registration & Login)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Đăng ký tài khoản mới với email + mật khẩu, xác thực email qua token, đăng nhập phân quyền RBAC 4 vai trò (`CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`). |
| **Controller** | `AuthenController.java` (24,080 bytes) |
| **DAO** | `UserDAO.java` (9,429 bytes), `VerificationTokenDAO.java` (6,627 bytes) |
| **Model** | `User.java` (2,015 bytes) |
| **JSP Views** | `views/auth/` — login, register, verify, forgot-password |
| **Business Rules** | BR-05 (RBAC), BR-06 (bảo vệ dữ liệu cá nhân) |

#### ✅ UC02 — Quản lý Thông tin Khách hàng (Manage Customer Information)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Khách hàng tự quản lý hồ sơ cá nhân: tên, số điện thoại, địa chỉ giao hàng mặc định. |
| **Controller** | `ProfileServlet.java` (7,529 bytes) |
| **DAO** | `CustomerProfileDAO.java` (4,098 bytes) |
| **Model** | `CustomerProfile.java` (1,289 bytes) |

#### ✅ UC09 — Quản lý Tài khoản & Phân quyền Nhân viên (Staff Account Management)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Chủ nhà thuốc (Admin) tạo, sửa, khóa/mở khóa tài khoản nhân viên; gán vai trò `NHAN_VIEN` hoặc `NHAN_VIEN_GIAO_HANG`; không cho phép nhân viên truy cập giá vốn, COGS hay quản lý user. |
| **Controller** | `StaffAccountServlet.java` (19,662 bytes) |
| **DAO** | `StaffAccountDAO.java` (26,720 bytes) |
| **Model** | `StaffProfile.java` (1,219 bytes) |

---

### 3.2. Module Thương mại Điện tử Khách hàng (Customer E-Commerce)

#### ✅ UC03 — Tìm kiếm & Duyệt Sản phẩm (Search & Browse Products)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Khách hàng tìm kiếm thuốc theo tên/mã, lọc theo danh mục, xem chi tiết sản phẩm với thông tin hạn sử dụng, phân biệt thuốc Rx/OTC. |
| **Controller** | `ProductServlet.java` (3,860 bytes), `HomeServlet.java` (2,554 bytes) |
| **DAO** | `ProductDAO.java` (22,279 bytes), `CategoryDAO.java` (8,087 bytes) |
| **Model** | `Product.java` (6,205 bytes), `Category.java` (897 bytes), `ProductType.java` (532 bytes) |

#### ✅ UC04 — Quản lý Giỏ hàng (Manage Shopping Cart)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Thêm/xóa/cập nhật số lượng sản phẩm trong giỏ hàng; kiểm tra tính khả dụng tồn kho; cảnh báo thuốc kê đơn (Rx); tính tổng tiền theo đơn vị tính. |
| **Controller** | `CartServlet.java` (11,439 bytes) |
| **DAO** | `CartDAO.java` (16,650 bytes) |
| **Model** | `Cart.java` (1,302 bytes), `CartItem.java` (3,227 bytes) |

#### ✅ UC05 — Đặt hàng Trực tuyến (Place Online Order)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Xác nhận đơn hàng, nhập thông tin giao hàng, chọn phương thức thanh toán (COD / VietQR / VNPAY), hệ thống giữ chỗ tồn kho (Inventory Reservation), tạo đơn trạng thái `PENDING`. |
| **Controller** | `OnlineOrderServlet.java` (16,507 bytes), `VnpayPaymentServlet.java` (6,097 bytes) |
| **DAO** | `OnlineOrderDAO.java` (43,111 bytes), `VnpayPaymentDAO.java` (24,200 bytes) |
| **Model** | `OnlineOrder.java` (7,136 bytes), `OnlineOrderItem.java` (2,229 bytes), `OnlinePayment.java` (2,012 bytes), `InventoryReservation.java` (3,476 bytes) |
| **Luồng SWL** | **SWL 2.1** — Online Shopping & Checkout |

#### ✅ UC06 — Xem Lịch sử Đơn hàng (View Order History)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Khách hàng xem danh sách đơn hàng đã đặt, lọc theo trạng thái, xem chi tiết từng đơn. |
| **Controller** | `OnlineOrderServlet.java` (tích hợp) |

#### ✅ UC07 — Theo dõi Đơn hàng Trực tuyến (Track Online Order)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Theo dõi trạng thái đơn hàng (PENDING → CONFIRMED → PREPARING → SHIPPING → DELIVERED), xem thông tin shipper. |
| **Controller** | `OnlineOrderServlet.java`, `DeliveryServlet.java` (9,477 bytes) |
| **DAO** | `DeliveryDAO.java` (31,340 bytes) |

---

### 3.3. Module Bán hàng Tại quầy POS (Point of Sale)

#### ✅ UC21 — Bán hàng tại Quầy POS (Sell at Pharmacy POS)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Nhân viên tìm kiếm sản phẩm, quét barcode, thêm vào giỏ POS, chọn số lượng và đơn vị; áp dụng FEFO tự động; cảnh báo thuốc cận date; kiểm tra tồn kho khả dụng real-time. |
| **Controller** | `PosServlet.java` (18,375 bytes) |
| **DAO** | `PosDAO.java` (43,352 bytes) |
| **Model** | `PosCartItem.java` (2,721 bytes), `SaleTransaction.java` (3,643 bytes), `SaleItem.java` (2,477 bytes), `SaleItemBatchAllocation.java` (1,749 bytes) |
| **JSP Views** | `views/pos/` — dashboard, pos-detail, pos-history |
| **Luồng SWL** | **SWL 2.3** — POS Selling & Payment |

#### ✅ UC22 — Thanh toán & Ghi nhận Giao dịch POS (Checkout & Record Payment)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Tính tổng tiền, áp dụng phương thức thanh toán (Tiền mặt, QR Code), ghi nhận giao dịch bán hàng atomic, trừ tồn kho theo FEFO, ghi nhận inventory_movements. |
| **Controller** | `PosServlet.java` (tích hợp checkout) |
| **Giao dịch DB** | Atomic JDBC Transaction với `SELECT ... FOR UPDATE` chống race condition |

#### ✅ UC24 — Trừ Tồn kho theo FEFO (Deduct Inventory Using FEFO)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Logic tự động phân bổ số lượng bán theo thứ tự **Lô hết hạn sớm nhất trước (First-Expired, First-Out)**; loại trừ lô đã hết hạn hoặc bị khóa (`BI_KHOA`); ghi nhận `SaleItemBatchAllocation` cho từng lô bị trừ. |
| **Tích hợp** | Logic FEFO được triển khai trực tiếp trong `PosDAO.java` và `OnlineFulfillmentDAO.java` |
| **Quy tắc** | `b.status IN ('CO_SAN','SAP_HET_HAN') AND b.expiry_date > CURDATE()` |

---

### 3.4. Module Quản lý Kho & Chuỗi cung ứng (Inventory & Supply Chain)

#### ✅ UC10 — Quản lý Danh mục Thuốc (Maintain Medication Catalog)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | CRUD sản phẩm thuốc: tên, hoạt chất, SKU, barcode, phân loại Rx/OTC, đơn vị tính cơ sở, giá bán, giá vốn, quy cách đóng gói; chuyển trạng thái active/inactive. |
| **Controller** | `AdminServlet.java` (27,964 bytes) |
| **DAO** | `ProductDAO.java`, `CategoryDAO.java` |

#### ✅ UC11 — Quản lý Nhà cung cấp (Manage Suppliers)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Thêm/sửa/xóa nhà cung cấp; lưu thông tin liên hệ, email, danh sách sản phẩm cung cấp; phục vụ cho luồng tạo PO và nhận hàng. |
| **Controller** | `AdminServlet.java` (tích hợp supplier module) |
| **DAO** | `SupplierDAO.java` (6,700 bytes) |
| **Model** | `Supplier.java` (1,678 bytes) |

#### ✅ UC12 — Nhận hàng Nhập kho theo Lô (Receive Stock by Batch)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Nhận hàng từ PO, nhập số lô (Batch Number), hạn sử dụng (Expiry Date), số lượng thực nhận; tạo `InventoryBatch` mới hoặc cập nhật batch hiện có; ghi `InventoryMovement` loại `NHAP_KHO`; cập nhật trạng thái PO. |
| **Controller** | `GoodsReceiptServlet.java` (26,390 bytes) |
| **DAO** | `GoodsReceiptDAO.java` (39,867 bytes) |
| **Model** | `GoodsReceipt.java` (5,149 bytes), `GoodsReceiptItem.java` (5,287 bytes), `InventoryBatch.java` (3,893 bytes), `InventoryMovement.java` (6,336 bytes) |
| **Luồng SWL** | **SWL 2.4** — Goods Receipt & Stock Receiving |

#### ✅ UC13 — Tạo, Duyệt & Gửi Đơn mua hàng PO (Create & Approve Purchase Order)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Tạo PO với nhà cung cấp + danh sách sản phẩm + số lượng đặt; duyệt/từ chối PO; chuyển trạng thái (Draft → Approved → Ordered → Received); PO không làm thay đổi tồn kho. |
| **Controller** | `PurchaseOrderServlet.java` (23,437 bytes) |
| **DAO** | `PurchaseOrderDAO.java` (21,863 bytes) |
| **Model** | `PurchaseOrder.java` (5,100 bytes), `PurchaseOrderItem.java` (2,599 bytes) |

#### ✅ UC14 — Theo dõi Đơn mua hàng (Track Purchase Orders)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Xem danh sách PO, lọc theo trạng thái/nhà cung cấp, xem chi tiết với thông tin ordered/received/remaining. |
| **Controller** | `PurchaseOrderServlet.java` (tích hợp) |

#### ✅ UC25 — Cảnh báo Tồn kho Thấp (Low-Stock Alerts)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Phát hiện sản phẩm có tồn kho dưới ngưỡng an toàn; tạo cảnh báo `LOW_STOCK` / `OUT_OF_STOCK`; Admin cấu hình ngưỡng theo sản phẩm/danh mục. |
| **Controller** | `InventoryAlertServlet.java` (8,766 bytes) |
| **DAO** | `InventoryAlertDAO.java` (17,506 bytes) |
| **Model** | `InventoryAlert.java` (4,711 bytes), `InventoryAlertSetting.java` (1,614 bytes) |

#### ✅ UC26 — Cảnh báo Thuốc sắp Hết hạn (Near-Expiry Alerts)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Đánh giá ngày hết hạn của từng lô theo ngưỡng cấu hình; phát cảnh báo `NEAR_EXPIRY` / `EXPIRED`; ưu tiên xả hàng hoặc khóa lô tự động. |
| **Controller** | `InventoryAlertServlet.java` (tích hợp) |
| **Quy tắc** | `expiry_date <= CURDATE() + warning_days` |

---

### 3.5. Module Quản lý Lô & Kiểm kê (Batch Management & Stocktake)

#### ✅ Quản lý Trạng thái Lô hàng (Batch Status Management)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Xem danh sách lô hàng theo sản phẩm; theo dõi trạng thái (`CO_SAN`, `SAP_HET_HAN`, `HET_HAN`, `HET_HANG`, `BI_KHOA`); khóa/mở khóa lô khẩn cấp; lịch sử biến động `inventory_movements`. |
| **Controller** | `InventoryServlet.java` (13,329 bytes) |
| **DAO** | `InventoryDAO.java` (35,165 bytes) |
| **Model** | `InventoryBatch.java`, `InventoryMovement.java` |
| **Luồng SWL** | **SWL 2.5** — Manage Batch Status |

#### ✅ Điều chỉnh Tồn kho (Inventory Adjustment)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Admin điều chỉnh số lượng `on_hand_quantity` của một lô với lý do bắt buộc; ghi nhận `InventoryMovement` loại `DIEU_CHINH`; kiểm tra ràng buộc `new_on_hand >= reserved_quantity`. |
| **Controller** | `InventoryAdjustmentServlet.java` (8,840 bytes) |
| **DAO** | `InventoryAdjustmentDAO.java` (18,985 bytes) |
| **Model** | `InventoryAdjustment.java` (4,147 bytes) |
| **Luồng SWL** | **SWL 2.6** — Inventory Adjustment |

#### ✅ Kiểm kê & Đối soát Kho (Stocktake & Reconciliation)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Tạo phiên kiểm kê, so sánh số lượng đếm thực tế với hệ thống, phát hiện chênh lệch, hoàn tất kiểm kê để cập nhật tồn kho; ghi `InventoryMovement` loại `DIEU_CHINH_KIEM_KE`. |
| **Controller** | `StocktakeServlet.java` (13,827 bytes) |
| **DAO** | `StocktakeDAO.java` (34,468 bytes) |
| **Model** | `Stocktake.java` (3,517 bytes), `StocktakeItem.java` (3,590 bytes) |
| **Luồng SWL** | **SWL 2.7** — Stocktake & Reconciliation |

---

### 3.6. Module Xử lý Đơn hàng Online & Giao hàng

#### ✅ Xử lý Fulfillment Đơn hàng Online (Online Fulfillment)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Nhân viên xác nhận đơn, chuẩn bị hàng, đóng gói; chuyển đơn cho Shipper; quản lý trạng thái fulfillment. |
| **Controller** | `OnlineFulfillmentServlet.java` (9,157 bytes) |
| **DAO** | `OnlineFulfillmentDAO.java` (29,951 bytes) |
| **Luồng SWL** | **SWL 2.2** — Online Order Processing & Fulfillment |

#### ✅ Quản lý Giao hàng (Delivery Management)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Shipper nhận đơn, cập nhật trạng thái giao hàng, xác nhận giao thành công/thất bại. |
| **Controller** | `DeliveryServlet.java` (9,477 bytes) |
| **DAO** | `DeliveryDAO.java` (31,340 bytes) |

---

### 3.7. Module Báo cáo & Dashboard

#### ✅ UC15 — Dashboard Quản trị (Management Dashboard)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Tổng hợp doanh thu ngày, số đơn hàng, sản phẩm bán chạy, cảnh báo tồn kho/cận date. |
| **Controller** | `ReportServlet.java` (5,618 bytes) |
| **DAO** | `ReportDAO.java` (24,583 bytes) |

#### ✅ UC16 — Báo cáo Kinh doanh (Business Reports)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Báo cáo doanh thu theo ngày/tuần/tháng, báo cáo tồn kho, báo cáo sản phẩm bán chạy, tổng hợp giá vốn (chỉ Admin). |
| **Controller** | `ReportServlet.java` (tích hợp) |

---

### 3.8. Module Thanh toán Trực tuyến

#### ✅ Tích hợp VNPAY Sandbox (Online Payment Gateway)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả** | Thanh toán trực tuyến qua cổng VNPAY Sandbox; tạo URL thanh toán với chữ ký HMAC-SHA512; xử lý callback xác thực; hỗ trợ `VNPAY` và `VIETQR`. |
| **Controller** | `VnpayPaymentServlet.java` (6,097 bytes) |
| **DAO** | `VnpayPaymentDAO.java` (24,200 bytes) |
| **Model** | `OnlinePayment.java` (2,012 bytes) |

---

## 4. PHẦN B — CHỨC NĂNG NGOÀI PHẠM VI (OUT-OF-SCOPE)

### 4.1. ❌ UC08 — Đăng ký Nhà thuốc & Tạo Admin (Register Pharmacy & Create Admin)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Owner đăng ký nhà thuốc với thông tin kinh doanh, tạo tài khoản Admin đầu tiên, thiết lập tenant isolation. |
| **Lý do không triển khai** | Dự án giả định hệ thống đã có sẵn nhà thuốc và tài khoản Admin được tạo trực tiếp trong CSDL (`db_vi_full.sql`). Mô hình multi-tenant không nằm trong phạm vi v1.0. |
| **Ảnh hưởng** | Không ảnh hưởng đến luồng nghiệp vụ chính; Admin được tạo thủ công. |

### 4.2. ❌ UC17 — Dự báo Bán hàng bằng AI (AI Sales Forecast)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Tích hợp Gemini API phân tích dữ liệu bán hàng lịch sử, dự báo nhu cầu theo mùa vụ. |
| **Lý do không triển khai** | Tính năng AI/ML đòi hỏi tích hợp API bên ngoài, training data đủ lớn và chi phí vận hành; nằm ngoài phạm vi kỹ thuật của nhóm. |
| **Ảnh hưởng** | Admin vẫn lập PO thủ công dựa trên kinh nghiệm và báo cáo tồn kho. |

### 4.3. ❌ UC18 — Quản lý Hồ sơ Bệnh nhân (Manage Patient Profiles)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Lưu trữ hồ sơ y tế, tiền sử dị ứng, bệnh mãn tính; nhắc nhở uống thuốc; liên kết lịch sử mua. |
| **Lý do không triển khai** | Liên quan đến dữ liệu y tế nhạy cảm (PHI), yêu cầu tuân thủ quy định bảo mật y tế nghiêm ngặt. |
| **Ảnh hưởng** | Hệ thống hoạt động bình thường; thông tin bệnh nhân quản lý ngoài hệ thống. |

### 4.4. ❌ UC19 — Trả hàng cho Nhà cung cấp (Return Goods to Supplier)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Ghi nhận lô thuốc trả lại NCC do cận date, hỏng, lỗi; cập nhật tồn kho giảm; tạo chứng từ trả hàng. |
| **Lý do không triển khai** | Nghiệp vụ phức tạp liên quan đến hợp đồng thương mại; tần suất sử dụng thấp ở nhà thuốc nhỏ. |
| **Workaround** | Admin sử dụng **Điều chỉnh Tồn kho** để giảm `on_hand_quantity` với lý do "Trả hàng NCC". |

### 4.5. ❌ UC20 — Cấu hình Khuyến mãi & Loyalty (Configure Promotions & Loyalty)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Tạo chương trình khuyến mãi, tích lũy điểm loyalty, áp dụng voucher; ràng buộc không khuyến mãi thuốc Rx (BR30). |
| **Lý do không triển khai** | Tính năng marketing nâng cao, không ảnh hưởng đến luồng nghiệp vụ cốt lõi. |
| **Ảnh hưởng** | Giá bán áp dụng là giá niêm yết trực tiếp từ danh mục sản phẩm. |

### 4.6. ❌ UC29 — Xử lý Đổi/Trả hàng Khách hàng (Customer Return/Refund)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Nhận hàng trả, kiểm tra điều kiện đổi trả, hoàn tiền, tái nhập kho hoặc cách ly lô. |
| **Lý do không triển khai** | Nghiệp vụ phức tạp đòi hỏi xử lý refund qua cổng thanh toán, kiểm định chất lượng dược phẩm. |
| **Workaround** | Xử lý thủ công ngoài hệ thống; điều chỉnh tồn kho qua Inventory Adjustment nếu cần tái nhập. |

### 4.7. ❌ UC30 — Quản lý Ca làm việc & Giao ca (Manage Shifts & Handover)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Mở/đóng ca; ghi nhận tiền mặt đầu ca/cuối ca; đối soát doanh thu ca; bàn giao ca. |
| **Lý do không triển khai** | Tính năng quản lý nhân sự/vận hành, không ảnh hưởng trực tiếp đến luồng bán hàng và kho. |
| **Ảnh hưởng** | POS vẫn hoạt động; doanh thu được tổng hợp theo ngày/tuần/tháng. |

### 4.8. ❌ UC31 — Kiểm tra Tương tác Thuốc DDI (Check Drug Interactions)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Kiểm tra tương tác nguy hiểm giữa các hoạt chất khi thêm thuốc vào giỏ POS; cảnh báo nhân viên. |
| **Lý do không triển khai** | Yêu cầu cơ sở dữ liệu tương tác thuốc hoặc tích hợp API AI; cần xác thực lâm sàng và pháp lý. |
| **Ảnh hưởng** | Nhân viên tự đánh giá tương tác thuốc dựa trên kiến thức chuyên môn dược. |

### 4.9. ❌ UC32 — Đồng bộ Dữ liệu với DAV (Sync with National Drug Database)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Tự động đồng bộ giao dịch bán hàng, nhập kho, đơn thuốc với Cơ sở Dữ liệu Dược Quốc gia (DAV). |
| **Lý do không triển khai** | Tích hợp API DAV yêu cầu credential thực, xác thực từ cơ quan quản lý dược. Không khả thi trong môi trường học thuật. |

### 4.10. ❌ UC33 — Quản lý Giấy phép & Tuân thủ Pháp lý (Maintain Licenses & Compliance)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Mô tả trong UCS** | Lưu trữ giấy phép kinh doanh, chứng chỉ GPP, giấy phép hành nghề; cảnh báo hết hạn. |
| **Lý do không triển khai** | Use case phái sinh (derived) từ tài liệu quy định pháp lý; yêu cầu xác nhận stakeholder. |

---

## 5. PHẦN C — CHỨC NĂNG TRIỂN KHAI MỘT PHẦN (PARTIALLY IMPLEMENTED)

### 5.1. ⚠️ UC23 — Xuất Hóa đơn / Biên lai Bán hàng (Issue Sales Receipt)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Trạng thái** | Logic tạo hóa đơn tích hợp trong luồng POS checkout. |
| **Đã có** | Ghi nhận `SaleTransaction` + `SaleItem` + `SaleItemBatchAllocation` đầy đủ dữ liệu. |
| **Thiếu** | Giao diện in biên lai chuẩn GPP (BR15); chức năng tái in hóa đơn; gửi hóa đơn điện tử. |

### 5.2. ⚠️ UC27 — Quy đổi Đơn vị Bán hàng (Convert Sales Units)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Trạng thái** | Logic quy đổi base-unit đã tích hợp trong `PosDAO.java` (BR23). |
| **Đã có** | Trường `conversion_factor` và `base_unit` trong schema; POS xử lý đúng đơn vị. |
| **Thiếu** | UI cho Admin cấu hình multi-level unit conversion (Viên → Vỉ → Hộp → Thùng). |

### 5.3. ⚠️ UC28 — Ghi nhận Thông tin Đơn thuốc Rx (Record Prescription)

| Thuộc tính | Chi tiết |
|:---|:---|
| **Trạng thái** | Model `Prescription.java` và `PrescriptionItem.java` tồn tại; cảnh báo Rx hiển thị trên POS/Storefront. |
| **Đã có** | Model classes, cảnh báo Rx_Flag, phân biệt `KE_DON` / `KHONG_KE_DON` / `HAN_CHE`. |
| **Thiếu** | Luồng upload ảnh đơn thuốc; form nhập mã bác sĩ/cơ sở khám; ràng buộc chặn checkout khi chưa có đơn thuốc. |

---

## 6. ÁNH XẠ USE CASE ↔ MÃ NGUỒN (TRACEABILITY MATRIX)

### 6.1. Ánh xạ theo Tầng Kiến trúc

| Tầng | Thành phần | Số lượng File | Tổng Dung lượng |
|:---|:---|:---:|:---:|
| **Controller (Servlet)** | `src/java/controller/` | 20 files | ~256 KB |
| **Data Access (DAO)** | `src/java/dao/` | 20 files | ~470 KB |
| **Model (Entity)** | `src/java/model/` | 30 files | ~97 KB |
| **View (JSP)** | `web/WEB-INF/views/` | ~40+ files | ~200 KB |

### 6.2. Ánh xạ Use Case → Luồng SWL → Code

| Luồng SWL | Use Cases liên quan | Controller chính | DAO chính |
|:---|:---|:---|:---|
| **SWL 2.1** — Online Shopping & Checkout | UC03, UC04, UC05 | `CartServlet`, `OnlineOrderServlet`, `VnpayPaymentServlet` | `CartDAO`, `OnlineOrderDAO`, `VnpayPaymentDAO` |
| **SWL 2.2** — Online Order Fulfillment | UC06, UC07 | `OnlineFulfillmentServlet`, `DeliveryServlet` | `OnlineFulfillmentDAO`, `DeliveryDAO` |
| **SWL 2.3** — POS Selling & Payment | UC21, UC22, UC24 | `PosServlet` | `PosDAO` |
| **SWL 2.4** — Goods Receipt | UC12, UC13, UC14 | `GoodsReceiptServlet`, `PurchaseOrderServlet` | `GoodsReceiptDAO`, `PurchaseOrderDAO` |
| **SWL 2.5** — Manage Batch Status | UC25, UC26 | `InventoryServlet`, `InventoryAlertServlet` | `InventoryDAO`, `InventoryAlertDAO` |
| **SWL 2.6** — Inventory Adjustment | (Bổ sung ngoài UC) | `InventoryAdjustmentServlet` | `InventoryAdjustmentDAO` |
| **SWL 2.7** — Stocktake & Reconciliation | (Bổ sung ngoài UC) | `StocktakeServlet` | `StocktakeDAO` |

---

## 7. PHÂN LOẠI CHỨC NĂNG THEO MODULE NGHIỆP VỤ

### 7.1. Ma trận Chức năng × Vai trò

| Chức năng | Admin | Nhân viên | Shipper | Khách hàng |
|:---|:---:|:---:|:---:|:---:|
| Đăng ký / Đăng nhập | ✅ | ✅ | ✅ | ✅ |
| Quản lý Nhân viên | ✅ | ❌ | ❌ | ❌ |
| Quản lý Sản phẩm | ✅ | ❌ | ❌ | ❌ |
| Quản lý Nhà cung cấp | ✅ | ❌ | ❌ | ❌ |
| Tạo / Duyệt PO | ✅ | ❌ | ❌ | ❌ |
| Nhận hàng Nhập kho | ✅ | ❌ | ❌ | ❌ |
| Duyệt sản phẩm Online | ❌ | ❌ | ❌ | ✅ |
| Giỏ hàng & Đặt hàng | ❌ | ❌ | ❌ | ✅ |
| Thanh toán VNPAY | ❌ | ❌ | ❌ | ✅ |
| Theo dõi Đơn hàng | ❌ | ❌ | ❌ | ✅ |
| Xử lý Fulfillment | ❌ | ✅ | ❌ | ❌ |
| Giao hàng | ❌ | ❌ | ✅ | ❌ |
| Bán hàng POS | ❌ | ✅ | ❌ | ❌ |
| Cảnh báo Tồn kho | ✅ | ✅ | ❌ | ❌ |
| Điều chỉnh Tồn kho | ✅ | ❌ | ❌ | ❌ |
| Kiểm kê Đối soát | ✅ | ❌ | ❌ | ❌ |
| Dashboard / Báo cáo | ✅ | ❌ | ❌ | ❌ |
| Hồ sơ Cá nhân | ❌ | ❌ | ❌ | ✅ |

---

## 8. TỔNG KẾT & KHUYẾN NGHỊ

### 8.1. Nhận xét Tổng thể

PharmaFlow v1.0 đã triển khai thành công **24/33 chức năng** (72.7%), bao phủ toàn bộ **7 luồng nghiệp vụ cốt lõi (SWL 2.1 → SWL 2.7)** và đáp ứng đầy đủ các yêu cầu core về:

- ✅ **Quản lý vòng đời sản phẩm dược:** Từ nhập kho → quản lý lô → bán hàng → kiểm kê
- ✅ **Bán hàng đa kênh (Omnichannel):** POS tại quầy + E-Commerce trực tuyến
- ✅ **Kiểm soát tồn kho nghiêm ngặt:** FEFO, Reservation, Batch-level tracking, Audit Trail
- ✅ **Thanh toán trực tuyến:** Tích hợp VNPAY Sandbox
- ✅ **Phân quyền RBAC:** 4 vai trò với quyền hạn phân tách rõ ràng

### 8.2. Các Chức năng Cần Ưu tiên Bổ sung (Recommended Next Phase)

| Ưu tiên | Use Case | Lý do |
|:---:|:---|:---|
| P1 (Cao) | UC28 — Hoàn thiện Ghi nhận Đơn thuốc Rx | Yêu cầu pháp lý bắt buộc; model đã có, chỉ cần hoàn thiện UI flow |
| P1 (Cao) | UC23 — Hoàn thiện In biên lai GPP | Yêu cầu GPP bắt buộc; dữ liệu đã đầy đủ, cần thêm template in |
| P2 (TB) | UC27 — UI Quy đổi Đơn vị | Nâng cao trải nghiệm; logic back-end đã sẵn |
| P2 (TB) | UC29 — Đổi/Trả hàng Khách hàng | Nghiệp vụ phổ biến tại nhà thuốc thực tế |
| P2 (TB) | UC19 — Trả hàng Nhà cung cấp | Quản lý chặt chẽ hơn tài sản kho |
| P3 (Thấp) | UC30 — Quản lý Ca | Phục vụ vận hành nhiều nhân viên |
| P3 (Thấp) | UC20 — Khuyến mãi & Loyalty | Tính năng marketing nâng cao |
| P4 (Tương lai) | UC17, UC31 — AI & DDI | Yêu cầu tích hợp bên ngoài |
| P4 (Tương lai) | UC32, UC33 — DAV & Compliance | Yêu cầu credential thực và xác thực pháp lý |
| P4 (Tương lai) | UC08 — Đăng ký Nhà thuốc | Chỉ cần cho mô hình multi-tenant / SaaS |

### 8.3. Sơ đồ Tổng quan Phạm vi

```
╔══════════════════════════════════════════════════════════════════════╗
║                    PHARMAFLOW v1.0 SCOPE MAP                        ║
╠══════════════════════════════════════════════════════════════════════╣
║                                                                      ║
║  ┌─── IN-SCOPE (Core) ────────────────────────────────────────────┐ ║
║  │                                                                 │ ║
║  │  AUTH     UC01   UC02   UC09                                    │ ║
║  │  ECOM     UC03   UC04   UC05   UC06   UC07                     │ ║
║  │  POS      UC21   UC22   UC24                                    │ ║
║  │  INV      UC10   UC11   UC12   UC13   UC14                     │ ║
║  │           UC25   UC26   + Adjustment   + Stocktake              │ ║
║  │  REPORT   UC15   UC16                                           │ ║
║  │  PAY      VNPAY                                                 │ ║
║  │                                                                 │ ║
║  └─────────────────────────────────────────────────────────────────┘ ║
║                                                                      ║
║  ┌─── PARTIAL ─────────┐  ┌─── OUT-OF-SCOPE ────────────────────┐  ║
║  │ UC23  Receipt       │  │ UC08   UC17   UC18                   │  ║
║  │ UC27  Unit Conv.    │  │ UC19   UC20   UC29                   │  ║
║  │ UC28  Rx Record     │  │ UC30   UC31   UC32   UC33            │  ║
║  └──────────────────────┘  └─────────────────────────────────────┘  ║
║                                                                      ║
╚══════════════════════════════════════════════════════════════════════╝
```

---

> **Ghi chú cuối:**  
> Tài liệu này được biên soạn dựa trên đối chiếu thực tế giữa tài liệu yêu cầu (UCS v1.1, Complete Guide FINAL, 7 SWL Descriptions) và mã nguồn trong `05_Development/Pharma_Flow-main/`. Mọi nhận định về trạng thái triển khai đều có bằng chứng từ sự tồn tại (hoặc vắng mặt) của các file Controller, DAO, Model và JSP View tương ứng trong codebase.
