# ĐẶC TẢ CHI TIẾT 7 LUỒNG NGHIỆP VỤ CHÍNH (7 MAIN FLOWS SPECIFICATION)
## DỰ ÁN: PHARMAFLOW — HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (A Smart Inventory & Sales Management System for Private Pharmacies)

---

| **MÃ TÀI LIỆU** | **ISP392-IS2005-G3-REQ-SPEC-7MF-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 — Dự án Phát triển Hệ thống Thông tin (Information Systems Project) |
| **LỚP / HỌC KỲ** | IS2005 — Học kỳ Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 19/10/2026 |
| **PHIÊN BẢN (VERSION)** | v1.0 (Official Release) |
| **TRẠNG THÁI** | Đã hoàn thiện & Phê duyệt (Approved) |
| **TỆP THIẾT KẾ GỐC** | [pharma.drawio](file:///e:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio) (Trang: `swl 2.1`, `Swl 2.2`, `2.3`, `2.4`, `2.5`, `2.6`, `2.7`, `Screen Flow`, `uc staff`, `uc admin`) |
| **TÀI LIỆU THAM CHIẾU** | 1. `02_Requirement/7mainflow/Description SWL 1.md` đến `Description SWL 7.md`<br/>2. `02_Requirement/PharmaFlow_Complete_Guide_FINAL.md`<br/>3. `02_Requirement/Description-ScreenFL/DescriptionSreenFl.md`<br/>4. `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`<br/>5. `02_Requirement/ISP392-IS2005-G3-REQ-UCS-v1.1.md`<br/>6. Cơ sở dữ liệu: `db_vi_full.sql` |
| **MÃ NGUỒN THỰC THI** | [05_Development/Pharma_Flow-main](file:///e:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main) |

---

### BẢNG THEO DÕI LỊCH SỬ THAY ĐỔI (REVISION HISTORY)

| Phiên bản | Ngày | Tác giả | Nội dung thay đổi | Ghi chú |
| :---: | :---: | :--- | :--- | :--- |
| **v0.1** | 13/10/2026 | BA Team (G3) | Khởi thảo tài liệu phân rã từng luồng riêng lẻ trong thư mục `02_Requirement/7mainflow`. | Bản nháp kỹ thuật ban đầu |
| **v0.5** | 14/10/2026 | System Architect (G3) | Chuẩn hóa ánh xạ màn hình Screen Flow từ `pharma.drawio` sang tệp `DescriptionSreenFl.md`. | Khớp mã định danh giao diện |
| **v1.0** | 19/10/2026 | Senior Solution Architect & BA (G3) | Hợp nhất, chuẩn hóa toàn diện và phát hành bản đặc tả chính thức cho **7 Main Flows** (`SWL 2.1` $\rightarrow$ `SWL 2.7` / `BF-01` $\rightarrow$ `BF-07`). Bổ sung ma trận chống xung đột kho (Concurrency Control), cơ chế FEFO, kiểm soát thuốc kê đơn (Rx) theo chuẩn GPP, và ma trận truy vết (RTM). | Bản chính thức phục vụ nghiệm thu |

---

## MỤC LỤC TỔNG QUAN

1. [TỔNG QUAN HỆ THỐNG & KIẾN TRÚC 7 MAIN FLOWS](#1-tổng-quan-hệ-thống--kiến-trúc-7-main-flows)
   - 1.1. Bối cảnh, Mục tiêu & Hành lang Pháp lý Dược học (GPP)
   - 1.2. Phân loại Tác nhân & Quyền truy cập (RBAC Matrix)
   - 1.3. Vị trí & Vai trò Chiến lược của 7 Main Flows
   - 1.4. Sơ đồ Tương tác Tổng thể Giữa 7 Luồng Nghiệp vụ (End-to-End Architectural Flow)
   - 1.5. Các Trụ cột Nghiệp vụ Cốt lõi (Foundational Architectural Pillars)
2. [ĐẶC TẢ CHI TIẾT 7 MAIN FLOWS (SWL 2.1 ĐẾN SWL 2.7)](#2-đặc-tả-chi-tiết-7-main-flows)
   - [SWL 2.1: Đặt Hàng Trực Tuyến & Thanh Toán (Online Shopping & Checkout Workflow — BF-01)](#21-swl-21-đặt-hàng-trực-tuyến--thanh-toán-bf-01)
   - [SWL 2.2: Xử Lý Đơn Hàng Trực Tuyến, Xuất Kho FEFO & Giao Hàng (Process & Dispatch Online Orders — BF-02)](#22-swl-22-xử-lý-đơn-hàng-trực-tuyến-xuất-kho-fefo--giao-hàng-bf-02)
   - [SWL 2.3: Bán Hàng Tại Quầy POS & Kiểm Soát Đơn Thuốc Rx (POS Sales & Prescription Verification — BF-03)](#23-swl-23-bán-hàng-tại-quầy-pos--kiểm-soát-đơn-thuốc-rx-bf-03)
   - [SWL 2.4: Tiếp Nhận Hàng & Nhập Kho Theo Lô (Stock Receiving & Batch Inwarding — BF-04)](#24-swl-24-tiếp-nhận-hàng--nhập-kho-theo-lô-bf-04)
   - [SWL 2.5: Quản Lý Trạng Thái Lô Thuốc — Khóa / Mở Khóa Lô (Manage Batch Status: Block / Unblock — BF-05)](#25-swl-25-quản-lý-trạng-thái-lô-thuốc--khóa--mở-khóa-lô-bf-05)
   - [SWL 2.6: Điều Chỉnh Tồn Kho Đột Xuất (Inventory Adjustment Workflow — BF-06)](#26-swl-26-điều-chỉnh-tồn-kho-đột-xuất-bf-06)
   - [SWL 2.7: Kiểm Kê Định Kỳ & Cân Đối Kho (Stocktake & Reconciliation Workflow — BF-07)](#27-swl-27-kiểm-kê-định-kỳ--cân-đối-kho-bf-07)
3. [MA TRẬN ĐIỀU PHỐI TỒN KHO & KIỂM SOÁT ĐỒNG THỜI (CONCURRENCY CONTROL)](#3-ma-trận-điều-phối-tồn-kho--kiểm-soát-đồng-thời)
   - 3.1. Cơ chế Khóa Dòng Dữ liệu & Chống Race Condition giữa POS và Đơn Online
   - 3.2. Bảng Biến động Tồn kho Toàn diện Qua 7 Luồng (Inventory Movement Master Table)
   - 3.3. Sơ đồ Máy trạng thái (State Machine Diagrams) cho Đơn hàng, Lô thuốc và Kiểm kê
4. [MA TRẬN TRUY VẾT YÊU CẦU TOÀN DIỆN (REQUIREMENTS TRACEABILITY MATRIX - RTM)](#4-ma-trận-truy-vết-yêu-cầu-toàn-diện)
   - 4.1. Ma trận Ánh xạ: 7 Main Flows $\leftrightarrow$ Use Cases (UC01–UC33) $\leftrightarrow$ Business Rules (BR01–BR30)
   - 4.2. Ma trận Ánh xạ: 7 Main Flows $\leftrightarrow$ Màn hình Screen Flow $\leftrightarrow$ Controller & Database Tables
5. [KẾT LUẬN & HƯỚNG DẪN KIỂM THỬ (UAT GUIDELINES)](#5-kết-luận--hướng-dẫn-kiểm-thử)

---

# 1. TỔNG QUAN HỆ THỐNG & KIẾN TRÚC 7 MAIN FLOWS

### 1.1. Bối cảnh, Mục tiêu & Hành lang Pháp lý Dược học (GPP)

**PharmaFlow** là giải pháp phần mềm quản lý kho và bán hàng thông minh được thiết kế chuyên biệt cho các **nhà thuốc tư nhân** và **chuỗi nhà thuốc bán lẻ** tại Việt Nam. Không giống các hệ thống bán lẻ thông thường (Retail ERP), ngành kinh doanh dược phẩm đặt ra những yêu cầu đặc biệt khắt khe về an toàn người bệnh, nguồn gốc xuất xứ, kiểm soát hoạt chất và tuân thủ pháp luật.

Hệ thống được xây dựng nhằm đáp ứng toàn diện các tiêu chuẩn và văn bản pháp lý hiện hành:
1. **Luật Dược số 105/2016/QH13:** Kiểm soát việc phân phối thuốc theo đơn và không kê đơn; nghiêm cấm bán thuốc không rõ nguồn gốc, hết hạn sử dụng hoặc thuốc bị cơ quan nhà nước thu hồi.
2. **Thông tư số 02/2018/TT-BYT của Bộ Y tế về Thực hành tốt cơ sở bán lẻ thuốc (GPP):**
   - Bắt buộc kiểm soát thuốc theo từng **Số lô sản xuất (Batch Number)** và **Hạn dùng (Expiry Date)**.
   - Bắt buộc lưu trữ lịch sử xuất - nhập - tồn ít nhất 1 năm sau khi thuốc hết hạn.
   - Thực hiện kiểm kê định kỳ đối soát thực tế với sổ sách.
   - Kiểm soát điều kiện bảo quản và hạn dùng còn lại tối thiểu khi nhập kho ($\ge 180$ ngày).
3. **Thông tư số 52/2017/TT-BYT & Thông tư số 18/2018/TT-BYT:** Quy định về đơn thuốc và kê đơn thuốc hóa dược, sinh phẩm trong điều trị ngoại trú; bắt buộc thu thập thông tin Bác sĩ kê đơn và Cơ sở khám chữa bệnh đối với thuốc kê đơn (`Rx`).
4. **Nghị định 13/2023/NĐ-CP:** Bảo vệ dữ liệu cá nhân của người bệnh và khách hàng trong các giao dịch trực tuyến.

---

### 1.2. Phân loại Tác nhân & Quyền truy cập (RBAC Matrix)

Hệ thống PharmaFlow phân chia người dùng thành 4 vai trò chính thông qua cơ chế Role-Based Access Control (RBAC):

| Mã Vai Trò (Database Role) | Tên Vai Trò Hiển Thị | Phân Quyền Truy Cập & Trách Nhiệm Nghiệp Vụ | Mã Màu Giao Diện (Screen Flow) |
| :--- | :--- | :--- | :---: |
| `CHU_QUAN_QUAN_TRI` | **Chủ nhà thuốc / Quản trị viên (Admin / Owner)** | Toàn quyền kiểm soát hệ thống: Cấu hình tham số kho, quản lý danh mục thuốc, quản lý tài khoản nhân viên, thiết lập ngưỡng cảnh báo kho, phê duyệt đơn điều chỉnh/kiểm kê lớn, tra cứu báo cáo doanh thu và tài chính. | Cam nhạt (`#ffe6cc`) |
| `NHAN_VIEN` | **Dược sĩ / Nhân viên quầy (Pharmacy Staff / Pharmacist)** | Vận hành quầy thuốc: Bán hàng tại quầy (POS), kiểm tra đơn thuốc Rx, thẩm định và chuẩn bị đơn hàng trực tuyến, xuất kho theo FEFO, nhập kho hàng hóa từ NCC, khóa/mở khóa lô nghi ngờ, đếm kiểm kê thực tế. | Xanh dương nhạt (`#dae8fc`) |
| `NHAN_VIEN_GIAO_HANG` | **Nhân viên Giao hàng (Delivery / Shipper)** | Tiếp nhận kiện hàng đã đóng gói, cập nhật trạng thái lộ trình vận chuyển, xác nhận giao hàng thành công hoặc báo cáo thất bại, thu tiền COD. | Xanh dương nhạt (`#dae8fc`) |
| `KHACH_HANG` | **Khách hàng trực tuyến (Customer)** | Đăng ký, đăng nhập cổng portal khách hàng, tra cứu thông tin dược phẩm, quản lý giỏ hàng, đặt hàng trực tuyến, chọn hình thức thanh toán (COD / VietQR / VNPAY), theo dõi trạng thái đơn hàng. | Xanh lá nhạt (`#d5e8d4`) |
| *(Public / All roles)* | **Người dùng chưa xác thực (Guest)** | Duyệt xem danh mục thuốc không kê đơn, truy cập màn hình Đăng ký, Đăng nhập. | Hồng nhạt (`#f8cecc`) |

---

### 1.3. Vị trí & Vai trò Chiến lược của 7 Main Flows

Trong mô hình kiến trúc nghiệp vụ tổng thể, **7 Main Flows** (được ký hiệu kỹ thuật từ `SWL 2.1` đến `SWL 2.7`, tương ứng các mã luồng nghiệp vụ `BF-01` đến `BF-07` trong tệp thiết kế `pharma.drawio`) cấu thành **cỗ máy vận hành kho và luân chuyển hàng hóa trung tâm**:

```
+---------------------------------------------------------------------------------------------------+
|                                      PHARMAFLOW ECOSYSTEM                                         |
+---------------------------------------------------------------------------------------------------+
|  KÊNH BÁN HÀNG & PHÂN PHỐI (OMNICHANNEL SALES)                                                     |
|   - SWL 2.1 (BF-01): Đặt hàng Trực tuyến & Thanh toán (Online Shopping & Checkout)               |
|   - SWL 2.2 (BF-02): Xử lý Đơn Online, Phân bổ FEFO & Giao hàng (Online Fulfillment & Dispatch)   |
|   - SWL 2.3 (BF-03): Bán hàng Tại Quầy POS & Kiểm soát Đơn thuốc Rx (POS Sales & Rx Verification) |
+---------------------------------------------------------------------------------------------------+
|  NGUỒN CUNG ỨNG & QUẢN TRỊ CHẤT LƯỢNG LÔ (INVENTORY PROCUREMENT & QC)                             |
|   - SWL 2.4 (BF-04): Tiếp nhận Hàng & Nhập kho theo Lô (Stock Receiving & Batch Inwarding)        |
|   - SWL 2.5 (BF-05): Quản lý Trạng thái Lô: Khóa / Mở khóa Lô (Manage Batch Status: Block/Unblock)|
+---------------------------------------------------------------------------------------------------+
|  CÂN ĐỐI TỒN KHO & KIỂM TOÁN TÀI CHÍNH (INVENTORY AUDITING & RECONCILIATION)                      |
|   - SWL 2.6 (BF-06): Điều chỉnh Tồn kho Đột xuất do Hao hụt (Inventory Adjustment)                |
|   - SWL 2.7 (BF-07): Kiểm kê Định kỳ & Cân đối Kho Toàn diện (Stocktake & Reconciliation)         |
+---------------------------------------------------------------------------------------------------+
```

---

### 1.4. Sơ đồ Tương tác Tổng thể Giữa 7 Luồng Nghiệp vụ (End-to-End Architectural Flow)

Sơ đồ Mermaid dưới đây mô tả sự tương tác khép kín giữa 7 luồng nghiệp vụ xoay quanh kho dữ liệu tập trung (`Central Inventory Pool`):

```mermaid
flowchart TD
    subgraph Sourcing["1. Chuỗi Cung Ứng & Nhập Hàng"]
        Supplier([Nhà Cung Cấp Dược phẩm]) -->|Giao hàng & Hóa đơn| SWL24["SWL 2.4: Nhập Kho Theo Lô (Stock Receiving)<br/><i>BR10: HSD >= 180 ngày | BR23: Base Unit</i>"]
    end

    subgraph InventoryCore["2. Kho Dược Trung Tâm (Batch & FEFO Engine)"]
        SWL24 -->|Tăng on_hand_quantity & Thêm Batch| StockPool[(Kho Lô Thuốc Tập Trung<br/>inventory_batches)]
        SWL25["SWL 2.5: Khóa/Mở Khóa Lô (Block Batch)<br/><i>BR18: Loại trừ khỏi bán | GPP Recall</i>"] <-->|Đổi trạng thái ACTIVE <-> BLOCKED| StockPool
        SWL26["SWL 2.6: Điều Chỉnh Tồn Kho (Adjustment)<br/><i>BR16: Không âm | Lý do hao hụt</i>"] <-->|Cập nhật sai lệch đột xuất| StockPool
        SWL27["SWL 2.7: Kiểm Kê Định Kỳ (Stocktake)<br/><i>Snapshot bất biến | Cân đối tự động</i>"] <-->|Đối soát định kỳ hàng tháng| StockPool
    end

    subgraph SalesChannels["3. Kênh Tiêu Thụ Dược Phẩm (Omnichannel)"]
        Customer([Khách hàng Trực tuyến]) -->|Duyệt thuốc & Đặt hàng| SWL21["SWL 2.1: Đặt Hàng Online & Thanh Toán<br/><i>Tăng reserved_quantity | Status: PENDING</i>"]
        SWL21 -->|Đơn hàng chờ xử lý| SWL22["SWL 2.2: Xử Lý Đơn, Xuất FEFO & Giao Hàng<br/><i>Giảm on_hand & Giảm reserved</i>"]
        SWL22 -->|Đóng gói & Bàn giao| Delivery([Nhân viên Giao hàng / Shipper])
        
        WalkInCust([Khách Mua Tại Quầy]) -->|Quét mã & Mua thuốc| SWL23["SWL 2.3: Bán Hàng Tại Quầy POS<br/><i>BR13: Thẩm định đơn Rx | Giảm on_hand FEFO</i>"]
    end

    StockPool -.->|Cung cấp tồn khả dụng available_quantity| SWL21
    StockPool -.->|Gợi ý Lô FEFO hạn gần nhất| SWL22
    StockPool -.->|Trừ tồn tức thì lô FEFO hạn gần nhất| SWL23
    SWL22 -.->|Trừ tồn thực tế khi Dispatch| StockPool

    classDef proc fill:#e1f5fe,stroke:#0288d1,stroke-width:2px;
    classDef inv fill:#fff8e1,stroke:#f57f17,stroke-width:2px;
    classDef actor fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px;

    class SWL21,SWL22,SWL23,SWL24,SWL25,SWL26,SWL27 proc;
    class StockPool inv;
    class Supplier,Customer,Delivery,WalkInCust actor;
```

---

### 1.5. Các Trụ cột Nghiệp vụ Cốt lõi (Foundational Architectural Pillars)

Bất kỳ luồng nghiệp vụ nào trong 7 Main Flows cũng đều phải tuân thủ nghiêm ngặt 6 nguyên tắc kiến trúc nền tảng sau:

#### Trụ cột 1: Mô hình Quản lý 3 Con số Tồn kho (3-Figure Inventory Model)
Để giải quyết bài toán xung đột tài nguyên giữa khách mua trực tiếp tại quầy POS và khách đặt hàng online qua Web, hệ thống phân định độc lập 3 giá trị tồn kho:
1. **Tồn kho Thực tế vật lý (`actual_quantity` / `on_hand_quantity`):** Tổng số lượng thuốc thực sự đang nằm trên giá kệ của nhà thuốc.
2. **Tồn kho Đang Giữ chỗ (`reserved_quantity`):** Số lượng thuốc đã được khách hàng đặt online thành công nhưng đơn hàng chưa được xuất kho giao cho shipper.
3. **Tồn kho Khả dụng để bán (`available_quantity`):** Số lượng thuốc tối đa còn lại mà nhân viên thu ngân tại quầy được phép bán cho khách vãng lai hoặc cho khách online tiếp theo.

$$\text{available\_quantity} = \text{actual\_quantity} - \text{reserved\_quantity}$$

*Quy tắc bất di bất dịch:*
- Đặt hàng online thành công $\rightarrow$ Chỉ tăng `reserved_quantity`, **chưa** trừ `actual_quantity`.
- Bán hàng tại quầy POS $\rightarrow$ Trừ trực tiếp `actual_quantity`, kiểm tra theo `available_quantity`.
- Xuất kho đơn online (Dispatch) $\rightarrow$ Trừ `actual_quantity` đồng thời giải phóng `reserved_quantity`.
- Hủy đơn online $\rightarrow$ Giải phóng `reserved_quantity`, không biến động `actual_quantity`.

#### Trụ cột 2: Nguyên tắc Xuất kho FEFO (First Expired, First Out — BR11)
- Toàn bộ các luồng xuất hàng (bán POS tại **SWL 2.3** và đóng gói đơn online tại **SWL 2.2**) đều bắt buộc phân bổ tự động các lô thuốc có **Hạn sử dụng sớm nhất (Earliest Expiry Date)** trước.
- Hệ thống chỉ lọc các lô thuốc có trạng thái `status = 'ACTIVE'` và `expiry_date > CURRENT_DATE`.
- Tuyệt đối loại bỏ nguy cơ lưu cữu thuốc cận date tại đáy tủ thuốc.

#### Trụ cột 3: Kiểm soát Đơn thuốc Kê đơn (Rx Verification — BR07, BR13, BR24)
- Thuốc trong hệ thống được định danh qua cờ `rx_flag` (`TRUE` đối với thuốc kê đơn, `FALSE` đối với thuốc không kê đơn OTC).
- Khi bán tại quầy POS (**SWL 2.3**), nếu giỏ hàng chứa thuốc Rx, hệ thống **khóa nút xác nhận thanh toán** cho đến khi Dược sĩ hoàn tất nhập thông tin Bác sĩ kê đơn, Bệnh viện/Phòng khám và tải lên hình ảnh chụp đơn thuốc gốc.
- Đối với kênh online (**SWL 2.1**), hệ thống cảnh báo rõ ràng trên giao diện giỏ hàng và Dược sĩ thẩm định bắt buộc tại **SWL 2.2** trước khi đóng gói.
- **Nghiêm cấm áp dụng phiếu giảm giá/voucher** đối với thuốc kê đơn (BR30).

#### Trụ cột 4: Cơ chế Quy đổi Đơn vị Tính Cơ sở (Base Unit Conversion — BR23)
- Thuốc có thể được nhập kho theo Thùng hoặc Hộp, nhưng có thể được bán lẻ tại quầy theo Hộp, Vỉ hoặc Viên.
- Để loại bỏ triệt để sai số làm tròn khi tính toán tồn kho, **mọi số lượng tồn kho trong cơ sở dữ liệu đều được lưu trữ theo Đơn vị Cơ sở nhỏ nhất (Base Unit — ví dụ: Viên, Gói, Chai, Ống)**.
- Mọi thao tác nhập/xuất theo đơn vị lớn đều nhân với hệ số quy đổi (`conversion_factor`) trước khi cập nhật bảng `inventory_batches`.

#### Trụ cột 5: Quản lý Chất lượng & Thu hồi Thuốc theo Lô (Batch Traceability & Recall — BR10, BR18)
- Không có bất kỳ viên thuốc nào tồn tại trong hệ thống mà thiếu `batch_number` và `expiry_date`.
- Khi nhập kho (**SWL 2.4**), thuốc phải có hạn dùng còn lại $\ge 180$ ngày.
- Khi có thông báo khẩn cấp từ Cục Quản lý Dược về việc đình chỉ lưu hành một lô thuốc không đạt tiêu chuẩn, luồng **SWL 2.5** cho phép khóa lập tức số lô đó trên toàn hệ thống trong $< 1$ giây.

#### Trụ cột 6: Giao dịch Nguyên tử & Khóa Dòng Dữ liệu (Atomic JDBC Transactions & Concurrency Control)
- Tất cả các thao tác ghi dữ liệu nhiều bước (Multi-write operations) đều được bao đóng trong một JDBC Transaction duy nhất với `connection.setAutoCommit(false)`.
- Áp dụng lệnh khóa dòng dữ liệu `SELECT ... FOR UPDATE` khi kiểm tra và phân bổ lô thuốc tại thời điểm chốt đơn để ngăn chặn triệt để tình trạng hai nhân viên hoặc khách hàng tranh chấp cùng một số lượng tồn kho cuối cùng.

---

# 2. ĐẶC TẢ CHI TIẾT 7 MAIN FLOWS

---

## 2.1. SWL 2.1: ĐẶT HÀNG TRỰC TUYẾN & THANH TOÁN (BF-01)
### (Online Shopping & Checkout Workflow)

> **Mã luồng:** `SWL-2.1` | **Mã tiến trình Draw.io:** `swl 2.1` | **Mã nghiệp vụ:** `BF-01`  
> **Phân hệ:** Cổng Mua sắm Khách hàng (Customer Web Portal) & Cổng Dịch vụ Thanh toán  
> **Tác nhân tham gia:** Khách hàng (Customer), Hệ thống PharmaFlow (System), Cổng thanh toán trực tuyến (VNPAY Sandbox / VietQR Gateway).

### 2.1.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Quản lý toàn bộ hành trình trải nghiệm của khách hàng từ khi tìm kiếm thông tin thuốc, thêm vào giỏ hàng, xác thực điều kiện thuốc kê đơn Rx/OTC, kiểm tra tồn kho khả dụng, nhập địa chỉ nhận hàng, thực hiện **giữ chỗ tồn kho tạm thời (Inventory Reservation)** để ngăn xung đột với quầy POS, và chọn phương thức thanh toán tiền mặt (COD) hoặc thanh toán điện tử (VNPAY/VietQR).

### 2.1.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR07 & BR13 (Cảnh báo Thuốc kê đơn):** Hiển thị rõ nhãn nhận diện và cảnh báo y tế bắt buộc phải chuẩn bị đơn thuốc của bác sĩ đối với các sản phẩm có `rx_flag = TRUE`.
* **BR14 (Phương thức thanh toán hợp lệ):** Khách hàng bắt buộc phải lựa chọn một phương thức thanh toán được hỗ trợ: `COD`, `VNPAY`, hoặc `VIETQR`.
* **BR16 (Cấm tồn kho âm):** Hệ thống chỉ chấp nhận checkout khi `available_quantity >= requested_quantity`.
* **BR23 (Đơn vị tính cơ sở):** Quy đổi số lượng đặt hàng từ đơn vị bán (Hộp/Vỉ) ra đơn vị cơ sở (Viên) để tính toán giữ chỗ kho.
* **BR30 (Cấm khuyến mãi thuốc kê đơn):** Nghiêm cấm áp dụng mã giảm giá (voucher), chiết khấu đối với sản phẩm thuộc danh mục thuốc kê đơn.
* **Nghị định 13/2023/NĐ-CP:** Bảo mật tuyệt đối thông tin cá nhân, số điện thoại và địa chỉ giao hàng của người bệnh.

### 2.1.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `swl 2.1` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Khách hàng truy cập Web Portal]) --> Step1[Mở Cửa hàng Trực tuyến: Danh mục Thuốc]
    Step1 --> Step2[Xem chi tiết Thông tin Sản phẩm, Hoạt chất & HSD]
    Step2 --> Step3[Chọn Quy cách & Thêm Sản phẩm vào Giỏ hàng]
    Step3 --> Step4[Cập nhật Số lượng trong Giỏ hàng]
    Step4 --> Step5[Nhấn Tiến hành Đặt hàng - Checkout]

    Step5 --> Sys1{Hệ thống Kiểm tra Điều kiện Bán & Tồn kho Khả dụng?}
    Sys1 -- "Không đủ tồn kho / Thuốc ngừng bán" --> SysErr1[Hiển thị Thông báo Lỗi Kiểm tra Đặt hàng]
    SysErr1 --> ReviewCart[Khách hàng Rà soát & Cập nhật Giỏ hàng] --> EndFail([Kết thúc phiên đặt lỗi])

    Sys1 -- "Hợp lệ" --> Step6[Khách hàng Nhập Thông tin Giao hàng & Người nhận]
    Step6 --> Step7[Chọn Phương thức Thanh toán: COD / VietQR / VNPAY]

    Step7 --> Sys2[Hệ thống Kiểm tra & Xác thực Dữ liệu Form Người nhận]
    Sys2 --> SysValid{Dữ liệu Hợp lệ?}
    SysValid -- "Không hợp lệ" --> SysErr1
    SysValid -- "Hợp lệ" --> Sys3["Giữ chỗ Tồn kho Tạm thời (Reserve Inventory)"]
    Sys3 --> Sys4["Tạo Đơn hàng Trực tuyến với Trạng thái PENDING"]

    Sys4 --> SysPayChoice{Khách chọn Thanh toán Trực tuyến?}
    SysPayChoice -- "Không (Chọn COD)" --> SysHoldPay[Lưu phương thức COD & Ghi nhận Đơn chờ duyệt]
    SysHoldPay --> ShowSuccess[Hiển thị Màn hình Đặt hàng Thành công]

    SysPayChoice -- "Có (Chọn VNPAY / VietQR)" --> SysOnlinePay[Điều phối Sang Cổng Thanh toán Điện tử]
    SysOnlinePay --> SysPayCheck{Thanh toán Trực tuyến Thành công?}
    
    SysPayCheck -- "Thành công" --> SysMarkPaid[Cập nhật payment_status = PAID] --> ShowSuccess
    SysPayCheck -- "Thất bại / Hết hạn" --> SysPayFail[Đánh dấu Giao dịch Thanh toán Thất bại]
    SysPayFail --> SysReleaseStock["Giải phóng Tồn kho đã Giữ chỗ (Release Reservation)"]
    SysReleaseStock --> SysUpdateFailStatus[Cập nhật Trạng thái Đơn hàng: FAILED / CANCELLED]
    SysUpdateFailStatus --> ShowFail[Hiển thị Thông báo Lỗi Thanh toán & Hướng dẫn Thử lại] --> EndFail2([Kết thúc giao dịch thất bại])

    ShowSuccess --> ViewOrderRef[Xem Mã Vận đơn & Chi tiết Đơn hàng Vừa tạo]
    ViewOrderRef --> EndSuccess([Hoàn tất Đặt hàng Trực tuyến])
```

### 2.1.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Khách hàng | Mở trang `products.jsp`, duyệt danh mục, nhập từ khóa tìm kiếm | `ProductServlet` (GET): Nạp danh sách sản phẩm `status = 'HOAT_DONG'` có phân trang, lọc theo danh mục, tính tổng tồn khả dụng | BR07 | Hiển thị danh mục thuốc kèm giá bán, phân loại Rx/OTC |
| **2** | Khách hàng | Click vào thuốc $\rightarrow$ Xem `product-detail.jsp` | Kiểm tra cờ `rx_flag`. Nếu là thuốc kê đơn, render badge đỏ kèm cảnh báo *"Cần có đơn thuốc bác sĩ khi nhận hàng"* | BR07, BR13 | Khách nắm rõ hoạt chất, chỉ định, quy cách và cảnh báo Rx |
| **3** | Khách hàng | Chọn đơn vị bán (Hộp/Vỉ/Viên), nhập số lượng và nhấn **"Thêm vào giỏ"** | `CartServlet` (POST `action=add`): Tính `base_quantity = qty * conversion_factor`, kiểm tra sơ bộ tồn kho khả dụng và lưu giỏ vào Session | BR16, BR23 | Icon giỏ hàng tăng số đếm; popup thông báo thêm thành công |
| **4** | Khách hàng | Mở giỏ hàng `customer/cart.jsp`, tăng giảm số lượng | `CartServlet` (POST `action=update`): Kiểm tra lại `available_quantity` của sản phẩm | BR16 | Tự động tính lại tổng tiền dòng hàng và tổng tiền đơn hàng |
| **5** | Khách hàng | Nhấn nút **"Tiến hành Đặt hàng"** | Điều hướng sang `customer/checkout.jsp`. Nạp thông tin tài khoản nếu đã đăng nhập | — | Chuyển sang màn hình điền thông tin giao hàng |
| **6** | Hệ thống | Tái kiểm tra điều kiện bán toàn bộ giỏ (Re-run Eligibility Check) | Quét bảng `products` & `inventory_batches`: đảm bảo không có sản phẩm nào bị khóa bán, hết hạn toàn bộ hoặc thiếu tồn khả dụng | BR16, BR18 | Nếu lỗi: Chặn checkout, hiển thị thông báo chi tiết mặt hàng bị lỗi |
| **7** | Khách hàng | Nhập Tên người nhận, SĐT (10 chữ số), Địa chỉ chi tiết, Ghi chú giao hàng | Frontend Validate: Kiểm tra định dạng Regex SĐT Việt Nam, địa chỉ không để trống | NĐ 13/2023 | Form giao hàng hợp lệ |
| **8** | Khách hàng | Chọn Phương thức thanh toán: `COD` hoặc `VNPAY` | Cập nhật lựa chọn phương thức thanh toán | BR14 | Nút "Xác nhận Đặt hàng" sẵn sàng click |
| **9** | Khách hàng | Nhấn nút **"Xác nhận Đặt hàng"** | `CartServlet` / `OnlineOrderServlet` (POST): Bắt đầu JDBC Transaction nguyên tử (`conn.setAutoCommit(false)`) | — | Bắt đầu xử lý chốt đơn |
| **10** | Hệ thống | **Thực hiện Giữ chỗ Tồn kho (Reserve Inventory)** | Chạy vòng lặp qua các mặt hàng trong giỏ:<br/>`SELECT ... FOR UPDATE`<br/>Cập nhật tăng `reserved_quantity` trên bảng `products` | BR16, BR23 | Tồn khả dụng `available_quantity` giảm ngay lập tức, chặn POS bán đè |
| **11** | Hệ thống | Tạo bản ghi đơn hàng với trạng thái `PENDING` | Insert bảng `orders` (`order_type = 'ONLINE'`, `status = 'PENDING'`, `payment_status = 'UNPAID'`). Tạo các bản ghi con trong `order_items` | BR14 | Đơn hàng được tạo thành công với mã `order_id` duy nhất |
| **12a** | Hệ thống | *(Nếu chọn COD)*: Hoàn tất đơn hàng chờ duyệt | Commit transaction; xóa sạch session giỏ hàng; chuyển hướng sang `views/customer/order-success.jsp` | — | Khách nhận thông báo đặt thành công, mã đơn chuyển sang **SWL 2.2** |
| **12b** | Hệ thống | *(Nếu chọn VNPAY)*: Chuyển hướng sang cổng VNPAY Sandbox | Commit đơn tạm thời; tạo URL thanh toán VNPAY kèm chữ ký bảo mật SHA256; redirect khách hàng sang cổng VNPAY | — | Khách hàng thực hiện thanh toán trên cổng VNPAY |
| **13** | Hệ thống | Xử lý phản hồi từ cổng thanh toán (IPN / Return URL) | `PaymentReturnServlet`: Xác thực chữ ký checksum hash:<br/>- **Thành công:** Cập nhật `orders.payment_status = 'PAID'` $\rightarrow$ chuyển sang `order-success.jsp`.<br/>- **Thất bại/Hủy:** Gọi Transaction hoàn trả giữ chỗ (giảm `reserved_quantity`), cập nhật `orders.status = 'CANCELLED'`. | BR16 | Đảm bảo tính toàn vẹn tài chính và kho hàng |

### 2.1.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_CUST_CATALOG` (`views/products.jsp` — `#d5e8d4`):** Danh mục tìm kiếm thuốc, bộ lọc nhóm điều trị, phân loại Rx/OTC.
* **`SCR_CUST_PROD_DETAIL` (`views/product-detail.jsp` — `#d5e8d4`):** Thông tin hoạt chất, quy cách đóng gói, giá theo đơn vị, nút thêm giỏ.
* **`SCR_CUST_CART` (`views/customer/cart.jsp` — `#d5e8d4`):** Danh sách mặt hàng, số lượng, xóa sản phẩm, tổng tiền tạm tính.
* **`SCR_CUST_CHECKOUT` (`views/customer/checkout.jsp` — `#d5e8d4`):** Form thông tin giao hàng, radio button chọn `COD`/`VNPAY`, tóm tắt chi phí.
* **`SCR_CUST_ORDER_OK` (`views/customer/order-success.jsp` — `#d5e8d4`):** Xác nhận đơn hàng thành công, hiển thị mã đơn, trạng thái thanh toán và nút xem chi tiết.
* **`SCR_CUST_ORDER_DETAIL` (`views/customer/order-detail.jsp` — `#d5e8d4`):** Theo dõi lộ trình đơn hàng thời gian thực.

### 2.1.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.CartServlet`, `controller.OnlineOrderServlet`, `controller.PaymentController`.
* **DAO liên quan:** `dao.ProductDAO`, `dao.OrderDAO`, `dao.OrderItemDAO`.
* **Cơ chế Transaction & SQL 핵심:**
  ```sql
  -- Giữ chỗ tồn kho an toàn chống Race Condition
  UPDATE products 
  SET reserved_quantity = reserved_quantity + ? 
  WHERE id = ? AND (actual_quantity - reserved_quantity) >= ?;
  
  -- Tạo đơn hàng online
  INSERT INTO orders (order_code, customer_id, total_amount, shipping_address, recipient_name, recipient_phone, status, payment_method, payment_status, created_at)
  VALUES (?, ?, ?, ?, ?, ?, 'PENDING', ?, 'UNPAID', NOW());
  ```

### 2.1.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.1.1` (Tồn kho vừa bị quầy POS bán hết):** Trong lúc khách đang điền form, quầy POS đã bán hết thuốc. Tại bước giữ chỗ, câu lệnh `UPDATE products ... WHERE (actual_quantity - reserved_quantity) >= ?` trả về 0 dòng bị ảnh hưởng $\rightarrow$ Rollback transaction, thông báo: *"Sản phẩm [Tên thuốc] vừa hết hàng khả dụng, vui lòng cập nhật lại giỏ hàng"*.
* **`EX-2.1.2` (Thanh toán VNPAY bị timeout hoặc khách bấm hủy):** Webhook trả về mã lỗi giao dịch $\rightarrow$ Gọi procedure hủy đơn, tự động chạy lệnh `UPDATE products SET reserved_quantity = reserved_quantity - ?` để giải phóng giữ chỗ ngay lập tức.

### 2.1.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Đặt hàng online thành công làm tăng `reserved_quantity` của sản phẩm tương ứng, không trừ `actual_quantity`.
- [x] Không thể checkout nếu số lượng yêu cầu vượt quá `available_quantity`.
- [x] Đơn hàng sau khi tạo có trạng thái `PENDING` và hiển thị ngay trên danh sách chờ xử lý của nhân viên tại **SWL 2.2**.
- [x] Thanh toán VNPAY thất bại giải phóng 100% số lượng đã giữ chỗ.

---

## 2.2. SWL 2.2: XỬ LÝ ĐƠN HÀNG TRỰC TUYẾN, XUẤT KHO FEFO & GIAO HÀNG (BF-02)
### (Process & Dispatch Online Orders Workflow)

> **Mã luồng:** `SWL-2.2` | **Mã tiến trình Draw.io:** `Swl 2.2` | **Mã nghiệp vụ:** `BF-02`  
> **Phân hệ:** Vận hành Nhà thuốc & Hoàn tất Đơn hàng (Staff Fulfillment Console)  
> **Tác nhân tham gia:** Dược sĩ / Nhân viên quầy (Pharmacy Staff), Nhân viên Giao hàng (Delivery / Shipper), Hệ thống PharmaFlow (System), Khách hàng (Customer).

### 2.2.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Mô tả quy trình Dược sĩ tiếp nhận các đơn hàng trực tuyến ở trạng thái `PENDING` từ **SWL 2.1**: thẩm định tính hợp lệ của đơn hàng (kiểm tra đơn thuốc nếu có thuốc Rx), chấp nhận hoặc từ chối đơn hàng, tự động phân bổ lô thuốc theo nguyên tắc **FEFO (Hạn dùng gần nhất xuất trước)**, thực hiện nhặt hàng, đóng gói, bàn giao cho nhân viên giao hàng (Dispatch), chính thức **trừ tồn kho thực tế (`actual_quantity`)**, **giải phóng giữ chỗ (`reserved_quantity`)**, ghi nhận nhật ký biến động kho và thông báo trạng thái cho khách hàng.

### 2.2.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR11 (Xuất kho FEFO):** Bắt buộc phân bổ các lô thuốc có hạn sử dụng gần nhất còn hiệu lực (`expiry_date ASC`) để đóng gói cho đơn hàng.
* **BR13 (Thẩm định Thuốc kê đơn Rx):** Dược sĩ chịu trách nhiệm pháp lý kiểm tra đơn thuốc bác sĩ của khách hàng trước khi bấm chấp nhận đơn. Nếu không có đơn thuốc hợp lệ, bắt buộc phải từ chối đơn.
* **BR16 (Cấm tồn kho âm):** Kiểm tra lại tồn kho vật lý của từng lô trước thời điểm bấm xuất kho (Dispatch).
* **BR18 (Cấm xuất thuốc hết hạn):** Tuyệt đối loại trừ các lô có `expiry_date <= CURRENT_DATE` hoặc đang ở trạng thái `BLOCKED`.
* **BR23 (Quản lý Base Unit):** Trừ số lượng tồn kho của lô theo đơn vị cơ sở nhỏ nhất.

### 2.2.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `Swl 2.2` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Nhân viên bắt đầu ca trực xử lý đơn]) --> Step1[Nhân viên Mở Danh sách Đơn hàng Trực tuyến]
    Step1 --> Step2[Xem Chi tiết Thông tin Đơn hàng, Địa chỉ & Thuốc đặt]
    
    Step2 --> DecAccept{Dược sĩ Đồng ý Tiếp nhận Đơn? - Accept Order?}
    
    %% Nhánh Từ chối Đơn (Reject)
    DecAccept -- "Không (Từ chối đơn)" --> StepInputReason[Nhập Lý do Từ chối: Đơn Rx không hợp lệ / Hết hàng / Sai SĐT]
    StepInputReason --> SysReleaseRes1["Hệ thống Giải phóng Tồn kho Đã Giữ chỗ (Giảm reserved_quantity)"]
    SysReleaseRes1 --> SysRejectStatus[Cập nhật Trạng thái Đơn hàng: REJECTED / CANCELLED]
    SysRejectStatus --> SysNotifyReject[Gửi Email / SMS Thông báo Từ chối tới Khách hàng]
    SysNotifyReject --> CustReceiveReject[Khách hàng Nhận Thông báo Hủy & Lý do] --> EndReject([Kết thúc đơn hủy])

    %% Nhánh Chấp nhận Đơn (Accept)
    DecAccept -- "Có (Chấp nhận)" --> StepConfirm[Bấm Xác nhận Tiếp nhận Đơn - Confirm Order]
    StepConfirm --> SysUpdateConfirmed[Cập nhật Trạng thái Đơn: CONFIRMED]
    SysUpdateConfirmed --> StepPrepare[Bắt đầu Chuẩn bị Đơn hàng - Prepare Order]
    StepPrepare --> StepPickFEFO["Hệ thống Gợi ý & Nhặt Thuốc theo Lô FEFO (Pick Batches by FEFO)"]

    StepPickFEFO --> SysValidateBatch[Hệ thống Kiểm tra Tính Hợp lệ của Lô & Hạn dùng]
    SysValidateBatch --> DecBatchValid{Lô Đủ Tồn & Hợp lệ?}
    
    DecBatchValid -- "Không hợp lệ / Lô vừa bị khóa" --> StepRepick[Dược sĩ Chọn Lại Lô Hợp lệ Khác theo FEFO]
    StepRepick --> SysRevalidate[Hệ thống Tái Kiểm tra Lô Mới]
    SysRevalidate --> DecBatchValid

    DecBatchValid -- "Hợp lệ" --> StepPack[Đóng gói Kiện hàng & In Phiếu Giao Hàng - Pack Order]
    StepPack --> StepDispatch[Bàn giao Đơn vị Vận chuyển - Dispatch Order]

    StepDispatch --> SysDeduct["Trừ Tồn kho Thực tế Vật lý: Giảm actual_quantity các lô FEFO"]
    SysDeduct --> SysReleaseRes2["Giải phóng Tồn kho Giữ chỗ: Giảm reserved_quantity trên sản phẩm"]
    SysReleaseRes2 --> SysCreateMove["Tạo Bản ghi Nhật ký Biến động Kho: Movement OUT_ONLINE"]
    SysCreateMove --> SysCompleteOrder[Cập nhật Trạng thái Đơn hàng: DISPATCHED / SHIPPING]
    SysCompleteOrder --> SysNotifyCust[Gửi Thông báo Đang Giao hàng kèm Mã Vận đơn tới Khách]
    SysNotifyCust --> CustReceiveStatus[Khách hàng Nhận Thông báo Trạng thái Lộ trình] --> EndSuccess([Hoàn tất Xử lý & Xuất kho Đơn Online])
```

### 2.2.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Nhân viên | Mở `staff/online-order-list.jsp`, chọn tab "Chờ duyệt" (`PENDING`) | `OnlineFulfillmentServlet` (GET): Truy vấn bảng `orders` có `status = 'PENDING'`, sắp xếp ưu tiên thời gian đặt | — | Bảng danh sách đơn chờ duyệt kèm badge cảnh báo đơn có thuốc Rx |
| **2** | Nhân viên | Nhấn vào một đơn hàng để mở `staff/online-order-detail.jsp` | Nạp thông tin khách hàng, danh sách thuốc, cờ Rx, số lượng đặt, phương thức thanh toán | BR07 | Hiển thị toàn bộ dữ liệu đối chiếu |
| **3** | Nhân viên | Thẩm định đơn hàng: kiểm tra đơn thuốc bác sĩ (nếu có thuốc Rx) hoặc kiểm tra thông tin địa chỉ | Đánh giá tính hợp lệ nghiệp vụ | BR13 | Ra quyết định Chấp nhận hoặc Từ chối |
| **4a** | Nhân viên | *(Nếu không đạt)*: Nhấn **"Từ chối đơn"**, nhập lý do từ chối vào popup | `OnlineFulfillmentServlet` (POST `action=reject`): Mở Transaction:<br/>- Giảm `reserved_quantity` trên các SKU tương ứng.<br/>- Đổi `orders.status = 'CANCELLED'`.<br/>- Ghi nhật ký hủy đơn. | BR16 | Giữ chỗ được giải phóng; khách nhận email thông báo lý do hủy |
| **4b** | Nhân viên | *(Nếu đạt chuẩn)*: Nhấn nút **"Xác nhận đơn"** (Confirm Order) | `OnlineFulfillmentServlet` (POST `action=confirm`): Cập nhật `orders.status = 'CONFIRMED'` | — | Đơn hàng chuyển sang trạng thái sẵn sàng nhặt hàng |
| **5** | Nhân viên | Nhấn nút **"Chuẩn bị hàng / Nhặt hàng"** | Hệ thống chạy thuật toán FEFO: Quét bảng `inventory_batches` theo `product_id`, `status = 'ACTIVE'`, `expiry_date > CURRENT_DATE`, sắp xếp `ORDER BY expiry_date ASC` | BR11, BR18 | Hiển thị bảng gợi ý phân bổ lô: Vị trí tủ thuốc, Mã lô cần lấy, HSD, Số lượng |
| **6** | Nhân viên | Đi đến kệ thuốc, lấy đúng số lô và quét barcode hoặc tick xác nhận đã lấy | So khớp mã lô thực tế với mã lô hệ thống đề xuất | BR11 | Đảm bảo tính chính xác vật lý |
| **7** | Nhân viên | Đóng gói đơn hàng, dán tem vận chuyển có in mã đơn | Cập nhật trạng thái đóng gói hoàn tất (`status = 'PACKED'`) | — | Kiện hàng sẵn sàng bàn giao |
| **8** | Nhân viên | Bàn giao cho shipper và nhấn nút **"Xuất kho & Giao hàng"** (Dispatch) | `OnlineFulfillmentServlet` (POST `action=dispatch`): Bắt đầu JDBC Transaction xuất kho nguyên tử | — | Bắt đầu cập nhật trừ kho |
| **9** | Hệ thống | **Trừ tồn kho thực tế và giải phóng giữ chỗ** | Trong cùng Transaction:<br/>1. `UPDATE inventory_batches SET on_hand_quantity = on_hand_quantity - ? WHERE id = ?`<br/>2. `UPDATE products SET reserved_quantity = reserved_quantity - ? WHERE id = ?` | BR11, BR16, BR23 | Tồn kho thực tế vật lý giảm; tồn giữ chỗ được xóa bỏ tương ứng |
| **10** | Hệ thống | Ghi nhận biến động kho (`inventory_movements`) | Insert bảng `inventory_movements`:<br/>`movement_type = 'SALE_ONLINE'`, số lượng xuất, `batch_id`, `reference_id = order_id`, `created_by = staff_id` | Audit Trail | Lưu vết kiểm toán GPP phục vụ thanh tra |
| **11** | Hệ thống | Cập nhật trạng thái đơn sang `SHIPPING` và gửi thông báo | Cập nhật `orders.status = 'SHIPPING'`. Gửi thông báo lộ trình cho khách qua email/portal | — | Hoàn tất xuất kho đơn online |

### 2.2.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_STAFF_ORDER_LIST` (`views/staff/online-order-list.jsp` — `#dae8fc`):** Danh sách các đơn online phân loại theo trạng thái (`Chờ duyệt`, `Đã duyệt`, `Đang giao`, `Hoàn tất`).
* **`SCR_STAFF_ORDER_PROC` (`views/staff/online-order-detail.jsp` — `#dae8fc`):** Màn hình làm việc chi tiết, nút Xác nhận, nút Từ chối, bảng phân bổ lô FEFO.
* **`MODAL_PICK_FEFO` (`views/staff/pick-modal.jsp` — `#dae8fc`):** Modal hiển thị danh sách các lô thuốc cần nhặt từ kệ kho theo thứ tự date gần nhất.
* **`MODAL_DISPATCH_CONF` (`views/staff/dispatch-modal.jsp` — `#dae8fc`):** Hộp thoại xác nhận bàn giao cho shipper và trừ tồn kho thực tế.

### 2.2.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.OnlineFulfillmentServlet`.
* **DAO liên quan:** `dao.OrderDAO`, `dao.OrderItemDAO`, `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      // 1. Trừ tồn kho thực tế của từng lô FEFO
      for (AllocatedBatch batch : allocatedBatches) {
          batchDAO.deductQuantity(conn, batch.getBatchId(), batch.getQuantity());
          movementDAO.recordMovement(conn, batch.getBatchId(), "SALE_ONLINE", batch.getQuantity(), orderId, staffId);
      }
      // 2. Giải phóng số lượng giữ chỗ trên sản phẩm
      for (OrderItem item : orderItems) {
          productDAO.decreaseReservedStock(conn, item.getProductId(), item.getBaseQuantity());
      }
      // 3. Cập nhật trạng thái đơn hàng sang SHIPPING
      orderDAO.updateStatus(conn, orderId, "SHIPPING", staffId);
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.2.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.2.1` (Lô thuốc dự kiến nhặt vừa bị hỏng hoặc bị khóa tại SWL 2.5):** Khi Dược sĩ quét mã kiểm tra, hệ thống báo lô đã bị khóa (`BLOCKED`). Thuật toán FEFO lập tức chạy lại để đề xuất lô kế tiếp có hạn dùng sớm tiếp theo còn `ACTIVE`.
* **`EX-2.2.2` (Đơn thuốc Rx gửi kèm là giả mạo hoặc không rõ ràng):** Dược sĩ bấm "Từ chối đơn", chọn lý do "Đơn thuốc không hợp lệ/không đạt chuẩn Bộ Y tế" $\rightarrow$ Hệ thống tự động giải phóng giữ chỗ và hủy đơn.

### 2.2.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Lô thuốc được hệ thống tự động gợi ý nhặt hàng bám sát 100% nguyên tắc FEFO (hạn dùng gần nhất xuất trước).
- [x] Khi bấm Dispatch (Xuất kho), tồn kho thực tế `actual_quantity` của lô giảm và tồn giữ chỗ `reserved_quantity` của sản phẩm giảm tương ứng.
- [x] Bản ghi `inventory_movements` được tạo với `movement_type = 'SALE_ONLINE'`.
- [x] Từ chối đơn hàng giải phóng hoàn toàn tồn kho đã giữ chỗ và chuyển trạng thái đơn sang `CANCELLED`.

---

## 2.3. SWL 2.3: BÁN HÀNG TẠI QUẦY POS & KIỂM SOÁT ĐƠN THUỐC RX (BF-03)
### (POS Sales & Prescription Verification Workflow)

> **Mã luồng:** `SWL-2.3` | **Mã tiến trình Draw.io:** `2.3` | **Mã nghiệp vụ:** `BF-03 POS Sales`  
> **Phân hệ:** Quầy Bán Lẻ POS & Kiểm Soát An Toàn Dược Học (Point-of-Sale Terminal)  
> **Tác nhân tham gia:** Dược sĩ / Nhân viên quầy (Pharmacy Staff), Khách mua hàng tại quầy (Walk-in Customer), Hệ thống PharmaFlow (System).

### 2.3.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Là luồng nghiệp vụ tạo ra doanh thu trực tiếp và thường xuyên nhất tại nhà thuốc vật lý. Quy trình đảm bảo:
- Tìm kiếm hoặc quét mã vạch (Barcode Scanner) siêu tốc trong $< 200\text{ms}$.
- Chặn bán thuốc không đủ điều kiện (hết hàng, hết hạn, đang bị khóa).
- Thực thi nghiêm ngặt quy định Bộ Y tế về **Thuốc kê đơn (Rx)**: bắt buộc thẩm định và nhập thông tin đơn thuốc của bác sĩ trước khi cho phép xác nhận thanh toán.
- Bán lẻ linh hoạt theo nhiều đơn vị quy đổi (Hộp / Vỉ / Viên).
- **Khóa trường sửa giá đối với nhân viên thu ngân** (BR12) nhằm chống gian lận thương mại.
- Phân bổ lô theo nguyên tắc FEFO tự động và in hóa đơn bán lẻ chuẩn GPP chứa đầy đủ Số lô & Hạn dùng.

### 2.3.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR11 (Xuất kho FEFO):** Tự động phân bổ và trừ tồn ở lô có hạn sử dụng gần nhất trước.
* **BR12 (Khóa sửa giá):** Nhân viên bán hàng (`Staff`) không được phép tự ý thay đổi đơn giá bán lẻ đã niêm yết trên giao diện POS.
* **BR13 & BR24 (Bắt buộc Đơn thuốc khi bán thuốc Rx):** Nếu giỏ hàng có sản phẩm có cờ `rx_flag = TRUE`, hệ thống khóa nút thanh toán cho đến khi thông tin Bác sĩ kê đơn, Bệnh viện/Phòng khám và ảnh chụp đơn thuốc được lưu trữ hợp lệ.
* **BR14 (Phương thức thanh toán):** Bắt buộc lựa chọn phương thức thanh toán: `Tiền mặt (CASH)`, `VietQR` (Chuyển khoản động), hoặc `Thẻ (CARD)`.
* **BR15 (Thông tin lô trên Hóa đơn GPP):** Biên lai bán lẻ in ra bắt buộc phải thể hiện rõ: Tên thuốc, Hoạt chất, Đơn vị tính, Số lô (`Batch No`), Hạn dùng (`Exp Date`), Số GPP của nhà thuốc.
* **BR16 (Cấm tồn kho âm):** Kiểm tra `available_quantity >= requested_base_qty` tại thời điểm thêm vào giỏ và khóa dòng dữ liệu tại thời điểm commit hóa đơn.
* **BR23 (Quản lý Base Unit):** Bán theo Vỉ/Hộp đều quy đổi về Viên để trừ tồn kho lô.

### 2.3.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `2.3` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Dược sĩ vào quầy POS]) --> StepOpen[Dược sĩ Mở Giao diện Bán hàng POS - Open POS]
    StepOpen --> StepSearch[Tìm kiếm Thuốc hoặc Dùng Máy Quét Barcode - Search / Scan Product]
    
    StepSearch --> SysEligible[Hệ thống Kiểm tra Điều kiện Bán - Run Sale Eligibility Check]
    SysEligible --> DecSaleable{Thuốc Đủ Điều kiện Bán? - Saleable?}
    
    DecSaleable -- "Không (Hết tồn / Khóa / Quá hạn)" --> SysBlock[Chặn Bán & Hiển thị Cảnh báo Lỗi - Block Sale] --> EndBlocked([Kết thúc - Không thể bán])
    
    DecSaleable -- "Đủ điều kiện" --> SysDrugType[Xác định Phân loại Dược phẩm - Determine Drug Type]
    SysDrugType --> DecRx{Có phải Thuốc kê đơn? - Rx Flag = TRUE?}
    
    %% Nhánh Thuốc Kê đơn Rx
    DecRx -- "Có (Thuốc Rx)" --> StepRxInput["Mở Hộp thoại Nhập & Thẩm định Đơn thuốc Bác sĩ (Prescription Validation)"]
    StepRxInput --> SysValidateRx[Hệ thống Kiểm tra Tính Hợp lệ & Đầy đủ của Đơn thuốc]
    SysValidateRx --> DecRxValid{Đơn thuốc Hợp lệ?}
    DecRxValid -- "Không hợp lệ / Thiếu thông tin" --> SysBlock
    DecRxValid -- "Hợp lệ" --> StepAddToCart[Thêm Thuốc vào Giỏ hàng POS - Add to POS Cart]

    %% Nhánh Thuốc OTC
    DecRx -- "Không (Thuốc OTC / TPCN)" --> StepAddToCart

    StepAddToCart --> StepUnit[Chọn Đơn vị Bán & Số lượng: Hộp / Vỉ / Viên - Set Quantity / Sale Unit]
    StepUnit --> SysRecheckStock[Hệ thống Tái kiểm tra Tồn kho Khả dụng - Recheck Available Stock]
    SysRecheckStock --> DecEnoughStock{Đủ Tồn kho Khả dụng?}
    
    DecEnoughStock -- "Không đủ tồn" --> SysBlock
    DecEnoughStock -- "Đủ tồn" --> SysAllocFEFO["Hệ thống Tự động Gán Lô FEFO Hạn dùng Gần nhất (Allocate Valid Batches)"]
    
    SysAllocFEFO --> StepPayMethod[Chọn Phương thức Thanh toán: Tiền mặt / VietQR / Thẻ]
    StepPayMethod --> StepConfirmSale[Dược sĩ Bấm Xác nhận Bán hàng - Confirm Sale]
    
    StepConfirmSale --> SysFinalLock["Thực thi Atomic Transaction:<br/>1. SELECT ... FOR UPDATE (Khóa dòng dữ liệu)<br/>2. Tạo Đơn bán lẻ sales & sale_items<br/>3. Trừ tồn kho lô FEFO on_hand_quantity<br/>4. Ghi biến động kho SALE_POS<br/>5. Commit Transaction & Gửi lệnh in Biên lai GPP"]
    SysFinalLock --> EndSuccess([Hoàn tất Giao dịch Bán hàng POS & In Hóa đơn])
```

### 2.3.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Dược sĩ | Mở màn hình POS (`pos/dashboard.jsp`), kiểm tra ca bán hàng | `PosServlet` (GET): Nạp thông tin nhân viên, kiểm tra ca bán hàng đang mở (`shift_id`) | BR27 | Giao diện POS sẵn sàng nhận lệnh quét mã |
| **2** | Dược sĩ | Cầm máy quét barcode bắn mã trên vỏ hộp thuốc (hoặc gõ tên hoạt chất) | AJAX tra cứu chỉ mục barcode trong bảng `products` trong $< 200\text{ms}$ | — | Hiển thị thông tin thuốc, hàm lượng, các đơn vị bán có sẵn |
| **3** | Hệ thống | Kiểm tra điều kiện bán (Sale eligibility check) | Kiểm tra cờ `status = 'HOAT_DONG'`, còn ít nhất 1 lô có `expiry_date > CURRENT_DATE` và `status = 'ACTIVE'` | BR16, BR18 | Nếu không đạt: Báo "Thuốc tạm khóa bán hoặc hết hàng" |
| **4** | Hệ thống | Kiểm tra phân loại dược phẩm `rx_flag` | Nếu `rx_flag = TRUE` $\rightarrow$ Kích hoạt quy trình kiểm soát đơn thuốc; nếu `FALSE` (OTC) $\rightarrow$ Chuyển thẳng sang bước thêm giỏ | BR07 | Điều hướng rẽ nhánh luồng nghiệp vụ |
| **5** | Dược sĩ | *(Nếu là thuốc Rx)* Mở modal `prescription-modal.jsp` | Dược sĩ nhập: Tên Bác sĩ kê đơn, Bệnh viện/Phòng khám, Ngày kê, Tải ảnh đơn thuốc gốc từ máy quét/camera | BR13, BR24 | Lưu tạm thông tin đơn thuốc gắn với dòng hàng |
| **6** | Hệ thống | Thẩm định tính đầy đủ của đơn thuốc | Bắt buộc phải có đủ: Tên Bác sĩ, Tên Cơ sở khám chữa bệnh, và File ảnh đơn thuốc | BR13, BR24 | Nếu thiếu bất kỳ trường nào $\rightarrow$ Khóa không cho thêm vào giỏ |
| **7** | Dược sĩ | Chọn đơn vị bán (Hộp/Vỉ/Viên), nhập số lượng khách mua | Nhân viên **không thể sửa ô đơn giá** (trường `readonly`). Tính toán `base_quantity = qty * conversion_factor` | BR12, BR23 | Cập nhật tổng tiền dòng hàng vào giỏ POS |
| **8** | Hệ thống | Tự động phân bổ lô theo thuật toán FEFO | Truy vấn `inventory_batches` theo `expiry_date ASC`. Lấy từ lô có hạn gần nhất đến khi đủ số lượng bán | BR11, BR16 | Xác định danh sách `batch_id` sẽ xuất bán |
| **9** | Dược sĩ | Chọn Phương thức thanh toán: Tiền mặt, VietQR hoặc Thẻ | - Tiền mặt: Nhập tiền khách đưa $\rightarrow$ Hệ thống tính tiền thừa.<br/>- VietQR: Sinh mã QR động kèm số tiền chính xác để khách quét. | BR14 | Sẵn sàng xác nhận thanh toán |
| **10** | Dược sĩ | Nhấn nút **"Thanh toán & In hóa đơn"** (Confirm Sale) | `PosServlet` (POST): Bắt đầu JDBC Transaction nguyên tử (`conn.setAutoCommit(false)`) | — | Khởi động chuỗi xử lý nguyên tử |
| **11** | Hệ thống | Khóa dòng dữ liệu chống Race Condition | Chạy `SELECT on_hand_quantity FROM inventory_batches WHERE id = ? FOR UPDATE` | BR16 | Ngăn ngừa đơn online xuất kho đồng thời |
| **12** | Hệ thống | Trừ kho, tạo đơn bán và ghi nhận lịch sử biến động | 1. Insert bảng `sales` và `sale_items`<br/>2. Insert bảng `prescriptions` (nếu có thuốc Rx)<br/>3. `UPDATE inventory_batches SET on_hand_quantity = on_hand_quantity - ?`<br/>4. Insert `inventory_movements` (`movement_type = 'SALE_POS'`) | BR11, BR15, Audit | Cập nhật tồn kho vật lý và doanh thu |
| **13** | Hệ thống | Commit Transaction & Gửi lệnh in hóa đơn GPP | Gửi lệnh in hóa đơn nhiệt khổ 80mm: Thể hiện rõ Tên thuốc, Hoạt chất, Số lô (`Batch No`), Hạn dùng (`Exp Date`), Số GPP nhà thuốc | BR15, GPP | In hóa đơn bàn giao cho khách; giao diện POS reset về giỏ mới |

### 2.3.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_POS_MAIN` (`views/pos/dashboard.jsp` — `#dae8fc`):** Giao diện bán hàng chính: Ô tìm kiếm barcode (luôn autofocus), danh sách giỏ hàng, bảng tính tiền.
* **`MODAL_POS_RX_VALIDATE` (`views/pos/prescription-modal.jsp` — `#dae8fc`):** Popup bắt buộc nhập thông tin đơn thuốc bác sĩ cho dòng hàng Rx.
* **`MODAL_POS_FEFO_SELECT` (`views/pos/batch-modal.jsp` — `#dae8fc`):** Modal cho phép Dược sĩ xem chi tiết các lô FEFO được hệ thống tự động gán.
* **`MODAL_POS_CONFIRM` (`views/pos/confirm-modal.jsp` — `#dae8fc`):** Modal xác nhận phương thức thanh toán và hiển thị mã VietQR động.
* **`SCR_POS_RECEIPT` (`views/pos/pos-receipt.jsp` — `#dae8fc`):** Bản in hóa đơn bán lẻ chuẩn GPP.

### 2.3.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.PosServlet`.
* **DAO liên quan:** `dao.SaleDAO`, `dao.SaleItemDAO`, `dao.PrescriptionDAO`, `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      // 1. Tạo bản ghi hóa đơn bán lẻ
      int saleId = saleDAO.createSale(conn, staffId, totalAmount, paymentMethod);
      
      // 2. Lưu đơn thuốc bác sĩ nếu giỏ có thuốc kê đơn
      if (hasPrescriptionDrug) {
          prescriptionDAO.savePrescription(conn, saleId, doctorName, clinicName, imageUrl);
      }
      
      // 3. Phân bổ và trừ lô FEFO
      for (CartItem item : cartItems) {
          int neededQty = item.getBaseQuantity();
          List<InventoryBatch> fefoBatches = batchDAO.getActiveBatchesFEFO(conn, item.getProductId());
          for (InventoryBatch batch : fefoBatches) {
              if (neededQty <= 0) break;
              int deductQty = Math.min(batch.getOnHandQuantity(), neededQty);
              
              // Trừ tồn kho lô vật lý
              batchDAO.deductQuantity(conn, batch.getId(), deductQty);
              // Ghi biến động kho
              movementDAO.recordMovement(conn, batch.getId(), "SALE_POS", deductQty, saleId, staffId);
              // Lưu chi tiết hóa đơn
              saleItemDAO.createSaleItem(conn, saleId, item.getProductId(), batch.getId(), deductQty, item.getPrice());
              
              neededQty -= deductQty;
          }
          if (neededQty > 0) throw new InsufficientStockException("Không đủ tồn kho để bán lẻ");
      }
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.3.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.3.1` (Khách mua thuốc Rx nhưng không có đơn thuốc bác sĩ):** Dược sĩ giải thích quy định pháp luật (Luật Dược 2016). Hệ thống **kiên quyết không kích hoạt nút thanh toán**; Dược sĩ chỉ có thể hủy bỏ dòng hàng Rx đó khỏi giỏ.
* **`EX-2.3.2` (Xung đột với đơn online tại thời điểm commit):** Một đơn online vừa dispatch cùng số lô. Câu lệnh khóa `SELECT ... FOR UPDATE` phát hiện `on_hand_quantity < deductQty` $\rightarrow$ Rollback transaction, thông báo Dược sĩ: *"Tồn kho vừa thay đổi, hệ thống đang tự động chọn lô FEFO thay thế"*.

### 2.3.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Quét barcode hiển thị đúng thuốc và đơn vị tính trong $< 200\text{ms}$.
- [x] Nhân viên thu ngân hoàn toàn không thể chỉnh sửa đơn giá niêm yết trên giao diện POS.
- [x] Thuốc kê đơn (`Rx`) bắt buộc phải nhập đủ Tên Bác sĩ, Cơ sở y tế và ảnh đơn thuốc mới cho phép thanh toán.
- [x] Hệ thống tự động trừ kho các lô theo thứ tự `expiry_date ASC` (FEFO).
- [x] Hóa đơn in ra hiển thị chính xác Tên thuốc, Số lô (`Batch No`) và Hạn dùng (`Exp Date`).

---

## 2.4. SWL 2.4: TIẾP NHẬN HÀNG & NHẬP KHO THEO LÔ (BF-04)
### (Stock Receiving & Batch Inwarding Workflow)

> **Mã luồng:** `SWL-2.4` | **Mã tiến trình Draw.io:** `2.4` | **Mã nghiệp vụ:** `BF-04 Stock Receiving`  
> **Phân hệ:** Quản Lý Kho Dược & Chuỗi Cung Ứng (Inventory & Procurement)  
> **Tác nhân tham gia:** Nhà cung cấp (Supplier), Dược sĩ / Chủ nhà thuốc (Authorized Staff / Admin), Hệ thống PharmaFlow (System).

### 2.4.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Kiểm soát toàn diện quy trình nhập dược phẩm từ Nhà cung cấp vào kho của nhà thuốc:
- Khai báo và thẩm định các trường dữ liệu bắt buộc: **Số lô sản xuất (Batch Number)**, **Hạn sử dụng (Expiry Date)**, **Số lượng**, **Giá vốn nhập (Cost Price)**.
- Thực thi quy tắc GPP nghiêm ngặt: **Hạn sử dụng còn lại của thuốc tính từ ngày nhập kho phải $\ge 180$ ngày (6 tháng)**; kiên quyết từ chối nhập các lô cận date.
- Hỗ trợ Dược sĩ kiểm định ngoại quan hàng hóa (bao bì, tem niêm phong) và ghi nhận lý do từ chối từng dòng hàng hỏng.
- Tự động quy đổi số lượng nhập về **Đơn vị cơ sở (Base Unit)** và ghi nhận lịch sử biến động kho `STOCK_IN`.

### 2.4.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR09 (Hồ sơ Nhà cung cấp):** Nhà cung cấp phải tồn tại trong hệ thống với trạng thái `ACTIVE` và đầy đủ mã số thuế, địa chỉ hợp lệ.
* **BR10 (Số lô & Hạn dùng bắt buộc khi nhập kho):** Bắt buộc phải có Số lô và HSD. Hạn sử dụng phải $\ge 180$ ngày kể từ ngày tạo phiếu nhập; nếu vi phạm hệ thống sẽ chặn lưu phiếu.
* **BR16 (Cấm số lượng và giá vốn âm):** Số lượng nhập và đơn giá nhập bắt buộc phải $> 0$.
* **BR23 (Quản lý Base Unit):** Quy đổi số lượng nhập theo Thùng/Hộp về Viên/Gói cơ sở: `base_quantity = quantity * conversion_factor`.
* **Audit Trail GPP:** Lưu vết đầy đủ chứng từ nhập kho, người lập phiếu, nhà cung cấp và hóa đơn GTGT kèm theo.

### 2.4.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `2.4` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Xe giao hàng NCC đến nhà thuốc]) --> StepSupplier[NCC Giao Hàng Vật Lý + Hóa Đơn & Chứng Từ]
    
    StepSupplier --> StepOpen[Dược sĩ Mở Màn hình Nhập kho - Open Receive Stock]
    StepOpen --> StepSelectSupp[Chọn Nhà cung cấp & Nhập Thông tin Số Hóa đơn]
    StepSelectSupp --> StepAddLines["Thêm Các Dòng Thuốc: Sản phẩm, Số lô, HSD, Số lượng, Giá nhập (Add Item Lines)"]
    
    StepAddLines --> SysValidateData[Hệ thống Kiểm tra Tính Hợp lệ Dữ liệu Bắt buộc]
    SysValidateData --> DecDataValid{Dữ liệu Hợp lệ & HSD >= 180 ngày?}
    
    DecDataValid -- "Lỗi: Thiếu trường / HSD < 180 ngày" --> SysShowError[Hiển thị Thông báo Lỗi Cận Hạn / Thiếu Dữ liệu]
    SysShowError --> StepAddLines

    DecDataValid -- "Hợp lệ" --> StepInspect[Dược sĩ Kiểm tra Cảm quan Ngoại quan Hàng hóa]
    StepInspect --> DecInspect{Hàng Đạt Tiêu chuẩn Ngoại quan?}
    
    DecInspect -- "Không đạt: Rách vỡ / Hỏng tem" --> StepRejectReason[Ghi nhận Lý do Từ chối Từng Dòng Hàng Hỏng]
    StepRejectReason --> StepInspect

    DecInspect -- "Đạt chuẩn" --> StepMarkAccepted[Đánh dấu Chấp nhận Dòng hàng - Mark Accepted]
    StepMarkAccepted --> StepConfirmReceipt[Dược sĩ Bấm Xác nhận Hoàn tất Nhập kho]

    StepConfirmReceipt --> SysCommitStock["Hệ thống Thực thi Atomic Transaction:<br/>1. Tạo Phiếu nhập kho goods_receipts<br/>2. Quy đổi Số lượng về Base Unit (BR23)<br/>3. Tạo Lô thuốc mới trong inventory_batches (Status: ACTIVE)<br/>4. Tăng on_hand_quantity của thuốc<br/>5. Ghi Nhật ký Biến động Kho STOCK_IN<br/>6. Commit Transaction & Xuất Biên bản Nhập kho"]
    SysCommitStock --> EndSuccess([Hoàn tất Nhập kho Thành công & Sẵn sàng Bán FEFO])
```

### 2.4.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Nhà cung cấp | Bàn giao thùng thuốc, hóa đơn GTGT và phiếu xuất kho tại phòng kiểm nhận | Dược sĩ tiếp nhận chứng từ vật lý | — | Bắt đầu quy trình kiểm nhận |
| **2** | Dược sĩ | Mở màn hình `admin/goods-receipt-form.jsp` | `GoodsReceiptServlet` (GET): Nạp danh sách Nhà cung cấp `ACTIVE`, danh mục thuốc đang lưu hành | BR09 | Form nhập kho sẵn sàng thao tác |
| **3** | Dược sĩ | Chọn Nhà cung cấp, nhập Số hóa đơn NCC, Ngày hóa đơn, Ghi chú giao hàng | Validate NCC tồn tại và không bị khóa hợp tác | BR09 | Header phiếu nhập được tạo |
| **4** | Dược sĩ | Bấm **"Thêm dòng thuốc"**, chọn Sản phẩm, nhập: Số lô (`Batch No`), Hạn dùng (`Exp Date`), Số lượng, Đơn vị nhập, Đơn giá nhập | Kiểm tra dữ liệu: Sản phẩm không rỗng, Số lô không rỗng, Số lượng $> 0$, Giá nhập $> 0$ | BR10, BR16 | Dòng hàng được đưa vào bảng kiểm nhận |
| **5** | Hệ thống | Kiểm tra ràng buộc hạn dùng: `expiry_date - CURRENT_DATE >= 180 ngày` | Tính số ngày còn lại của hạn dùng. Nếu $< 180$ ngày $\rightarrow$ Viền đỏ ô HSD, khóa nút Lưu, báo lỗi: *"Thuốc cận date ($< 6$ tháng)"* | BR10 | Ngăn chặn nhập thuốc cận hạn |
| **6** | Dược sĩ | Kiểm tra cảm quan thực tế: vỏ hộp, vỉ thuốc, tem niêm phong chống hàng giả | Thao tác vật lý đối chiếu với chứng từ | GPP | Đánh giá chất lượng thực tế |
| **7** | Dược sĩ | *(Nếu phát hiện hộp thuốc móp méo/vỡ)*: Nhấn **"Từ chối dòng này"**, nhập lý do | Hệ thống loại bỏ dòng thuốc khỏi danh sách nhập; ghi vào biên bản từ chối để đối chiếu công nợ | — | Lô hàng hỏng không bị nhập vào kho |
| **8** | Dược sĩ | Đánh dấu các dòng thuốc đạt chuẩn $\rightarrow$ Nhấn **"Xác nhận Nhập kho"** | `GoodsReceiptServlet` (POST): Bắt đầu JDBC Transaction nguyên tử (`conn.setAutoCommit(false)`) | — | Bắt đầu lưu trữ dữ liệu kho |
| **9** | Hệ thống | Quy đổi số lượng về Base Unit | `base_qty = quantity * conversion_factor` | BR23 | Chuẩn hóa số lượng cơ sở |
| **10** | Hệ thống | Tạo bản ghi lô thuốc mới trong bảng `inventory_batches` | Insert: `batch_number`, `product_id`, `expiry_date`, `on_hand_quantity = base_qty`, `cost_price`, `status = 'ACTIVE'` | BR10, BR11 | Lô mới sẵn sàng cho thuật toán FEFO |
| **11** | Hệ thống | Tạo phiếu nhập kho và chi tiết phiếu | Insert bảng `goods_receipts` và `goods_receipt_items` | Audit Trail | Ghi nhận chứng từ kế toán kho |
| **12** | Hệ thống | Ghi nhận lịch sử biến động kho (`inventory_movements`) | Insert: `movement_type = 'STOCK_IN'`, `quantity = base_qty`, `batch_id`, `reference_id = receipt_id` | Audit Trail | Lưu vết thanh tra GPP |
| **13** | Hệ thống | Commit Transaction & Chuyển hướng về chi tiết phiếu nhập | Nạp `views/admin/goods-receipt-detail.jsp`, hiển thị mã phiếu nhập, hỗ trợ in biên bản nhập kho | — | Thuốc mới chính thức sẵn sàng để bán tại POS và Online |

### 2.4.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_GOODS_RECEIPT_FORM` (`views/admin/goods-receipt-form.jsp` — `#dae8fc`):** Màn hình tạo phiếu nhập động nhiều dòng (Dynamic multi-item table).
* **`SCR_ADM_GOODS_RECEIPT_LIST` (`views/admin/goods-receipt-list.jsp` — `#ffe6cc`):** Danh sách lịch sử các phiếu nhập kho đã thực hiện.
* **`SCR_ADM_GOODS_RECEIPT_DETAIL` (`views/admin/goods-receipt-detail.jsp` — `#ffe6cc`):** Xem chi tiết phiếu nhập kho và in biên bản kiểm nhận GPP.

### 2.4.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.GoodsReceiptServlet`.
* **DAO liên quan:** `dao.GoodsReceiptDAO`, `dao.GoodsReceiptItemDAO`, `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      int receiptId = receiptDAO.createReceipt(conn, supplierId, staffId, invoiceNumber, notes);
      
      for (ReceiptItemDTO item : items) {
          // 1. Kiểm tra BR10: HSD >= 180 ngày
          long daysUntilExpiry = ChronoUnit.DAYS.between(LocalDate.now(), item.getExpiryDate());
          if (daysUntilExpiry < 180) {
              throw new BusinessRuleException("Lô " + item.getBatchNo() + " có hạn dùng dưới 180 ngày");
          }
          // 2. Quy đổi Base Unit (BR23)
          int baseQty = item.getQuantity() * item.getConversionFactor();
          // 3. Tạo lô mới
          int batchId = batchDAO.createBatch(conn, item.getProductId(), item.getBatchNo(), 
                                             item.getExpiryDate(), baseQty, item.getCostPrice());
          // 4. Lưu chi tiết phiếu nhập & biến động kho STOCK_IN
          receiptItemDAO.addItem(conn, receiptId, item.getProductId(), batchId, item.getQuantity(), item.getCostPrice());
          movementDAO.recordMovement(conn, batchId, "STOCK_IN", baseQty, receiptId, staffId);
      }
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.4.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.4.1` (Số lô trùng với lô đã có trong hệ thống nhưng HSD khác nhau):** Cảnh báo: *"Số lô [BatchNo] đã tồn tại với HSD khác. Vui lòng kiểm tra lại hóa đơn để tránh nhầm lẫn lô sản xuất"*.
* **`EX-2.4.2` (Hạn sử dụng dưới 180 ngày):** Hệ thống khóa nút xác nhận, hiển thị viền đỏ cảnh báo vi phạm BR10.

### 2.4.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Phiếu nhập kho không thể lưu nếu thiếu Số lô (`Batch No`) hoặc Hạn dùng (`Exp Date`).
- [x] Tự động chặn các lô có hạn sử dụng còn lại dưới 180 ngày.
- [x] Số lượng nhập được quy đổi chính xác về Base Unit trong cơ sở dữ liệu.
- [x] Sau khi nhập, lô thuốc mới xuất hiện ngay lập tức trong danh sách tồn kho và có thể bán được tại POS (**SWL 2.3**).

---

## 2.5. SWL 2.5: QUẢN LÝ TRẠNG THÁI LÔ THUỐC — KHÓA / MỞ KHÓA LÔ (BF-05)
### (Manage Batch Status Workflow: Block / Unblock)

> **Mã luồng:** `SWL-2.5` | **Mã tiến trình Draw.io:** `2.5` | **Mã nghiệp vụ:** `BF-05 Manage Batch Status`  
> **Phân hệ:** Quản Lý Kho Dược & Kiểm Soát Chất Lượng Thuốc (Quality Control & Batch Management)  
> **Tác nhân tham gia:** Dược sĩ có thẩm quyền / Chủ nhà thuốc (Authorized Staff / Admin), Hệ thống PharmaFlow (System).

### 2.5.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Là "chốt chặn khẩn cấp" bảo vệ an toàn sức khỏe người bệnh và tuân thủ lệnh thu hồi thuốc của Bộ Y tế:
- Cho phép Dược sĩ/Admin chủ động **Khóa tạm thời (`BLOCK`)** hoặc **Mở khóa (`UNBLOCK`)** một lô thuốc cụ thể trong kho.
- Các tình huống bắt buộc khóa lô:
  1. Có văn bản thu hồi khẩn cấp từ Cục Quản lý Dược (Bộ Y tế) do thuốc không đạt tiêu chuẩn chất lượng.
  2. Dược sĩ phát hiện lô thuốc tại kệ có dấu hiệu biến đổi cảm quan (đổi màu, chảy nước, mốc, vỡ bao bì).
  3. Có khiếu nại phản ứng có hại của thuốc (ADR) từ bệnh nhân đang chờ xác minh.
- Khi một lô bị **Khóa (`BLOCKED`)**, hệ thống lập tức loại trừ lô đó khỏi thuật toán FEFO tại quầy POS (**SWL 2.3**) và đơn online (**SWL 2.2**), triệt tiêu hoàn toàn rủi ro bán nhầm thuốc lỗi.

### 2.5.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR18 (Cấm bán thuốc không đạt chuẩn):** Toàn bộ thuốc thuộc lô có `status = 'BLOCKED'` tuyệt đối không được hiển thị hay bán trên bất kỳ kênh nào.
* **BR11 (Kiểm soát FEFO):** Thuật toán FEFO chỉ quét các lô có `status = 'ACTIVE'`. Lô `BLOCKED` bị loại trừ hoàn toàn khỏi danh sách ứng viên xuất kho.
* **Audit Trail Bắt buộc:** Mọi thao tác thay đổi trạng thái lô bắt buộc phải lưu vết: `user_id`, `batch_id`, `old_status`, `new_status`, `reason_note`, `timestamp`.
* **Ràng buộc Mở khóa:** Tuyệt đối không cho phép mở khóa một lô thuốc đã quá hạn sử dụng (`expiry_date <= CURRENT_DATE`).

### 2.5.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `2.5` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Dược sĩ / Admin vào Quản lý Kho]) --> StepViewInv[Xem Danh sách Tồn kho - View Inventory]
    StepViewInv --> StepSelectBatch[Chọn Sản phẩm & Lô Thuốc Cần Kiểm định - Select Product / Batch]
    StepSelectBatch --> StepReviewDetail[Xem Chi tiết Lô: HSD, Tồn kho, Nhà cung cấp - Review Batch Detail]
    
    StepReviewDetail --> DecChangeStatus{Có Yêu cầu Đổi Trạng thái Khóa? - Change Block Status?}
    
    DecChangeStatus -- "Không đổi" --> StepViewUpdated[Xem Lại Tồn kho Hiện tại - View Updated Inventory] --> EndNoChange([Kết thúc - Giữ nguyên trạng thái])

    DecChangeStatus -- "Có yêu cầu" --> StepSelectAction[Chọn Thao tác: Khóa Lô (BLOCK) hoặc Mở Khóa (UNBLOCK)]
    StepSelectAction --> SysValidatePerm[Hệ thống Kiểm tra Quyền Hạn RBAC & Tính Hợp lệ Chuyển Trạng thái]
    
    SysValidatePerm --> DecPermAllowed{Cho phép Thực hiện? - Allowed?}
    
    DecPermAllowed -- "Không (Không đủ quyền / Lô đã quá hạn)" --> SysShowError[Hiển thị Thông báo Lỗi & Chặn Thao tác - Show Error] --> EndNoChange

    DecPermAllowed -- "Cho phép" --> SysUpdateStatus[Cập nhật Trạng thái Lô: ACTIVE <-> BLOCKED]
    SysUpdateStatus --> SysRecordMovement["Ghi Nhật ký Biến động & Kiểm toán: BLOCK / UNBLOCK Audit Movement"]
    SysRecordMovement --> SysRefreshState[Làm mới Trạng thái Kho & Loại trừ Lô Khỏi Danh sách Bán POS/Online]
    SysRefreshState --> StepViewUpdated --> EndSuccess([Hoàn tất Cập nhật Trạng thái Lô Thuốc])
```

### 2.5.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Dược sĩ / Admin | Mở màn hình Quản lý kho (`admin/inventory-list.jsp`) | `InventoryServlet` (GET): Nạp danh sách sản phẩm, tổng tồn kho và số lượng lô | — | Bảng tổng quan tồn kho hiển thị đầy đủ |
| **2** | Dược sĩ / Admin | Chọn sản phẩm $\rightarrow$ Xem danh sách các lô (`admin/inventory-batch.jsp`) | Truy vấn bảng `inventory_batches` theo `product_id`: Lấy `batch_number`, `expiry_date`, `on_hand_quantity`, `status` | BR11 | Hiển thị chi tiết từng lô với badge trạng thái (`ACTIVE`, `BLOCKED`, `EXPIRED`) |
| **3** | Dược sĩ / Admin | Nhấn nút **"Khóa lô"** (hoặc **"Mở khóa"**) trên dòng lô tương ứng | Mở popup `MODAL_BATCH_STATUS_CHANGE`: Yêu cầu chọn Lý do (Thu hồi Cục Dược, Hỏng cảm quan, Khiếu nại bệnh nhân, Khác) và nhập ghi chú | Audit | Form nhập giải trình xuất hiện |
| **4** | Hệ thống | Kiểm tra quyền hạn người dùng (RBAC) | Chỉ người dùng có vai trò `CHU_QUAN_QUAN_TRI` hoặc Dược sĩ được ủy quyền mới được thao tác; nhân viên thu ngân thông thường bị chặn | RBAC | Xác thực quyền thao tác |
| **5** | Hệ thống | Kiểm tra tính hợp lệ của việc chuyển trạng thái | - Nếu mở khóa (`UNBLOCK`): Bắt buộc `expiry_date > CURRENT_DATE`. Nếu lô đã hết hạn $\rightarrow$ Chặn thao tác.<br/>- Nếu khóa (`BLOCK`): Lô đang ở trạng thái `ACTIVE`. | BR18 | Ngăn ngừa mở khóa thuốc quá hạn |
| **6** | Dược sĩ / Admin | Nhấn **"Xác nhận Thay đổi Trạng thái"** | `InventoryServlet` (POST `action=change-batch-status`): Bắt đầu JDBC Transaction | — | Bắt đầu xử lý ghi nhận dữ liệu |
| **7** | Hệ thống | Cập nhật trạng thái lô trong `inventory_batches` | `UPDATE inventory_batches SET status = ? WHERE id = ?` | BR18 | Lô thuốc mang trạng thái mới |
| **8** | Hệ thống | Ghi bản ghi biến động và nhật ký kiểm toán | Insert `inventory_movements`: `movement_type = 'BATCH_BLOCK'` hoặc `'BATCH_UNBLOCK'`, `reason`, `user_id` | Audit Trail | Lưu vết vĩnh viễn phục vụ thanh tra GPP |
| **9** | Hệ thống | Làm mới trạng thái kho toàn hệ thống | Tự động loại trừ số lượng của lô này khỏi `available_quantity` trên POS và Storefront | BR11, BR18 | Quầy POS và Web Portal lập tức không thể bán lô này |
| **10** | Dược sĩ / Admin | Nhận thông báo thành công trên màn hình | Badge của lô đổi thành màu đỏ `ĐÃ KHÓA (BLOCKED)` kèm icon ổ khóa | — | Hoàn tất thao tác an toàn dược học |

### 2.5.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_INV_BATCH_DETAIL` (`views/admin/inventory-batch.jsp` — `#dae8fc`):** Màn hình danh sách lô của một thuốc, có nút hành động [Khóa] / [Mở khóa] riêng cho từng lô.
* **`MODAL_BATCH_STATUS_CHANGE`:** Popup cảnh báo xác nhận đổi trạng thái lô, có dropdown chọn lý do và textarea nhập giải trình.

### 2.5.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.InventoryServlet`.
* **DAO liên quan:** `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      InventoryBatch batch = batchDAO.getBatchById(conn, batchId);
      
      // Chặn mở khóa thuốc đã quá hạn sử dụng
      if ("ACTIVE".equals(newStatus) && batch.getExpiryDate().isBefore(LocalDate.now())) {
          throw new BusinessRuleException("Không thể mở khóa lô thuốc đã quá hạn sử dụng");
      }
      
      batchDAO.updateStatus(conn, batchId, newStatus);
      movementDAO.recordMovement(conn, batchId, "STATUS_CHANGE_" + newStatus, 0, null, userId, reasonNote);
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.5.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.5.1` (Cố tình mở khóa lô thuốc đã hết hạn sử dụng):** Hệ thống chặn ngay lập tức, hiển thị thông báo lỗi nghiêm trọng: *"Lô thuốc đã quá hạn sử dụng ngày [ExpiryDate]. Quy định GPP nghiêm cấm mở khóa để bán. Vui lòng lập phiếu xuất hủy hoặc trả nhà cung cấp"*.
* **`EX-2.5.2` (Khóa lô đang có số lượng giữ chỗ trong đơn online chưa dispatch):** Hệ thống cảnh báo: *"Lô thuốc này đang có [X] đơn vị được giữ chỗ trong đơn online #[OrderCode]".* Vẫn cho phép khóa lô, đồng thời tự động kích hoạt **SWL 2.2** để nhân viên nhặt hàng chọn lô khác thay thế.

### 2.5.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Lô sau khi bị khóa (`BLOCKED`) biến mất lập tức khỏi gợi ý FEFO tại quầy POS và đơn online.
- [x] Tuyệt đối không thể mở khóa một lô thuốc đã hết hạn sử dụng.
- [x] Toàn bộ lịch sử khóa/mở khóa được lưu vết đầy đủ trong `inventory_movements` kèm lý do giải trình của Dược sĩ.

---

## 2.6. SWL 2.6: ĐIỀU CHỈNH TỒN KHO ĐỘT XUẤT (BF-06)
### (Inventory Adjustment Workflow)

> **Mã luồng:** `SWL-2.6` | **Mã tiến trình Draw.io:** `2.6` | **Mã nghiệp vụ:** `BF-06 Inventory Adjustment`  
> **Phân hệ:** Quản Trị Kho Dược & Cân Đối Hao Hụt (Inventory Control & Loss Management)  
> **Tác nhân tham gia:** Dược sĩ có thẩm quyền / Chủ nhà thuốc (Authorized Staff / Admin), Hệ thống PharmaFlow (System).

### 2.6.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Xử lý các tình huống phát sinh sai lệch đột xuất giữa tồn kho sổ sách trên hệ thống và số lượng thuốc thực tế tại tủ kệ mà không cần phải chờ đến đợt kiểm kê định kỳ toàn diện:
- Hao hụt vật lý: Thuốc bị vỡ chai siro, vỉ thuốc bị rách nát trong lúc bốc xếp, ẩm mốc do thời tiết.
- Thuốc mẫu thử (Sample), thuốc đem đi kiểm nghiệm định kỳ theo yêu cầu của đoàn thanh tra y tế.
- Bù trừ sai số đếm lẻ khi bán cắt liều tại quầy.
- Quy trình bắt buộc ghi nhận lý do rõ ràng, tính toán tự động số lượng chênh lệch ($\Delta Q = Q_{\text{thực tế}} - Q_{\text{sổ sách}}$), **nghiêm cấm tồn kho âm** và lưu vết kiểm toán chặt chẽ để chống gian lận nội bộ.

### 2.6.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **BR16 (Nghiêm cấm tồn kho âm):** Số lượng tồn kho thực tế sau điều chỉnh (`new_on_hand`) tuyệt đối không được $< 0$.
* **Lý do bắt buộc:** Mọi phiếu điều chỉnh bắt buộc phải chọn mã lý do hợp lệ: `DAMAGED` (Hư hỏng), `EXPIRED` (Hết hạn), `SAMPLE` (Mẫu thử), `COUNT_ERROR` (Sai số kiểm đếm), `LOST` (Thất thoát).
* **Phân quyền thao tác (RBAC):** Chỉ `CHU_QUAN_QUAN_TRI` hoặc Dược sĩ được ủy quyền mới có quyền tạo và xác nhận phiếu điều chỉnh kho.
* **Audit Trail:** Lưu vết đầy đủ: `user_id`, `batch_id`, `old_quantity`, `new_quantity`, `difference`, `reason`, `timestamp`.

### 2.6.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `2.6` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Phát hiện hàng hỏng / Sai lệch đột xuất]) --> StepOpen[Mở Màn hình Điều chỉnh Tồn kho - Open Inventory Adjustment]
    StepOpen --> StepSelectBatch[Chọn Sản phẩm & Số Lô Thuốc Cần Chỉnh - Select Product / Batch]
    
    StepSelectBatch --> SysLoadQty[Hệ thống Nạp Tồn kho Sổ sách Hiện tại của Lô - Load Current Quantities]
    SysLoadQty --> StepEnterQty[Nhập Số lượng Thực tế Đếm Được hoặc Lượng Hao hụt]
    StepEnterQty --> StepSelectReason[Chọn Mã Lý do Điều chỉnh: Hỏng / Mẫu thử / Thất thoát / Sai số]
    StepSelectReason --> StepEnterNote[Nhập Ghi chú Giải trình Chi tiết - Enter Note]

    StepEnterNote --> SysCalcDiff["Hệ thống Tự động Tính Chênh lệch & Tồn mới:<br/>Difference = Actual Qty - System Qty"]
    SysCalcDiff --> SysValidate[Kiểm tra Tính Hợp lệ của Dữ liệu Điều chỉnh]
    SysValidate --> DecValid{Dữ liệu Hợp lệ & Tồn mới >= 0?}

    DecValid -- "Không (Tồn mới < 0 / Thiếu lý do)" --> SysShowError[Hiển thị Thông báo Lỗi & Chặn Lưu Phiếu - Show Error]
    SysShowError --> StepEnterQty

    DecValid -- "Hợp lệ" --> StepConfirm[Dược sĩ Bấm Xác nhận Điều chỉnh - Confirm Adjustment]
    StepConfirm --> SysUpdateOnHand["Hệ thống Cập nhật Số lượng on_hand_quantity của Lô Thuốc"]
    SysUpdateOnHand --> SysCreateAudit["Tạo Bản ghi inventory_adjustments & Nhật ký Biến động ADJUSTMENT"]
    SysCreateAudit --> StepViewUpdated[Xem Lại Tồn kho Đã Cập nhật - View Updated Inventory] --> EndSuccess([Hoàn tất Điều chỉnh Tồn kho])
```

### 2.6.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Nhân viên | Mở danh sách điều chỉnh (`admin/inventory-adjustments.jsp`) | `InventoryAdjustmentServlet` (GET): Nạp lịch sử các đợt điều chỉnh trước đó | — | Hiển thị bảng lịch sử điều chỉnh kho |
| **2** | Nhân viên | Nhấn nút **"+ Tạo phiếu điều chỉnh"** | Điều hướng sang `admin/inventory-adjustment-form.jsp`. Nạp danh sách sản phẩm | — | Mở form nhập liệu điều chỉnh |
| **3** | Nhân viên | Tìm chọn Sản phẩm, sau đó chọn đúng Số lô (`Batch No`) phát sinh sai lệch | Hệ thống tự động hiển thị: `Tồn kho sổ sách hiện tại (System Qty)` của lô đó | — | Nhân viên biết số lượng hiện có trên hệ thống |
| **4** | Nhân viên | Nhập **Số lượng thực tế (Actual Quantity)** đếm được tại kệ (hoặc số lượng hao hụt) | Tự động tính chênh lệch: $\Delta Q = Q_{\text{thực tế}} - Q_{\text{sổ sách}}$ | — | Hiển thị số chênh lệch (âm hoặc dương) theo thời gian thực |
| **5** | Nhân viên | Chọn **Lý do điều chỉnh** từ danh mục quy chuẩn | Dropdown: Hỏng bao bì, Rơi vỡ, Mẫu thử, Hết hạn, Sai số bán lẻ, Khác | Bắt buộc | Xác định nguyên nhân biến động |
| **6** | Nhân viên | Nhập ghi chú chi tiết giải trình cụ thể sự việc | Validate trường ghi chú không để trống nếu lý do là "Khác" | Audit | Bổ sung căn cứ kiểm tra sau này |
| **7** | Hệ thống | Kiểm tra tính hợp lệ của số liệu (Validate Adjustment) | - Kiểm tra: $Q_{\text{thực tế}} \ge 0$.<br/>- Kiểm tra quyền người dùng (`ADMIN` hoặc Dược sĩ được ủy quyền). | BR16, RBAC | Chặn nếu số lượng thực tế nhập vào là số âm |
| **8** | Nhân viên | Rà soát số liệu và nhấn nút **"Xác nhận Điều chỉnh"** | `InventoryAdjustmentServlet` (POST): Bắt đầu JDBC Transaction nguyên tử | — | Bắt đầu lưu trữ giao dịch |
| **9** | Hệ thống | Cập nhật số lượng tồn kho của lô thuốc | `UPDATE inventory_batches SET on_hand_quantity = ? WHERE id = ?` | BR16 | Tồn kho thực tế của lô được cập nhật tức thì |
| **10** | Hệ thống | Tạo bản ghi phiếu điều chỉnh trong `inventory_adjustments` | Insert: `batch_id`, `old_quantity`, `new_quantity`, `difference`, `reason`, `note`, `user_id`, `created_at` | Audit Trail | Ghi nhận chứng từ kế toán kho |
| **11** | Hệ thống | Ghi nhật ký biến động kho (`inventory_movements`) | Insert: `movement_type = 'ADJUSTMENT'`, `quantity = difference`, `batch_id`, `reference_id = adjustment_id` | Audit Trail | Đảm bảo tính liền mạch của chuỗi xuất/nhập/tồn |
| **12** | Hệ thống | Commit Transaction & Chuyển hướng về màn hình danh sách | Thông báo: *"Điều chỉnh tồn kho lô [Số lô] thành công. Tồn kho mới: [Số lượng]"* | — | Màn hình cập nhật tồn kho mới nhất |

### 2.6.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_INV_ADJUST_FORM` (`views/admin/inventory-adjustment-form.jsp` — `#dae8fc`):** Form chọn sản phẩm, chọn lô, nhập số thực tế, tự tính $\Delta Q$ bằng màu sắc (đỏ nếu giảm, xanh nếu tăng).
* **`SCR_ADM_ADJUSTMENT_LIST` (`views/admin/inventory-adjustments.jsp` — `#ffe6cc`):** Danh sách các phiếu điều chỉnh tồn kho đã lập.

### 2.6.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.InventoryAdjustmentServlet`.
* **DAO liên quan:** `dao.InventoryAdjustmentDAO`, `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      InventoryBatch batch = batchDAO.getBatchById(conn, batchId);
      int oldQty = batch.getOnHandQuantity();
      int difference = actualQty - oldQty;
      
      // 1. Cập nhật tồn kho lô mới
      batchDAO.updateQuantity(conn, batchId, actualQty);
      // 2. Tạo bản ghi điều chỉnh
      int adjId = adjustmentDAO.createAdjustment(conn, batchId, oldQty, actualQty, difference, reason, note, userId);
      // 3. Ghi biến động kho ADJUSTMENT
      movementDAO.recordMovement(conn, batchId, "ADJUSTMENT", difference, adjId, userId);
      
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.6.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.6.1` (Nhân viên nhập số lượng thực tế là số âm):** Frontend và Backend chặn ngay lập tức: *"Số lượng tồn kho thực tế phải $\ge 0$ (Quy tắc BR16)"*. Khóa nút submit.
* **`EX-2.6.2` (Chênh lệch giảm $> 20\%$ tổng tồn kho của lô):** Hiển thị cảnh báo mức độ cao (High Discrepancy Warning): *"Sai lệch giảm lớn ($>20\%$). Thao tác này sẽ được ghi nhận vào báo cáo hao hụt bất thường của Ban Giám đốc"*. Bắt buộc nhập giải trình tối thiểu 20 ký tự.

### 2.6.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Tự động tính toán chính xác số chênh lệch ($\Delta Q$) giữa thực tế và sổ sách.
- [x] Chặn tuyệt đối không cho phép lưu nếu số lượng tồn mới $< 0$.
- [x] Bắt buộc phải có lý do điều chỉnh hợp lệ mới cho phép xác nhận.
- [x] Tồn kho của lô thuốc được cập nhật tức thì và lưu vết đầy đủ trong `inventory_movements`.

---

## 2.7. SWL 2.7: KIỂM KÊ ĐỊNH KỲ & CÂN ĐỐI KHO (BF-07)
### (Stocktake & Reconciliation Workflow)

> **Mã luồng:** `SWL-2.7` | **Mã tiến trình Draw.io:** `2.7` | **Mã nghiệp vụ:** `BF-07 Stocktake & Reconciliation`  
> **Phân hệ:** Quản Trị Kho Dược & Kiểm Kê Định Kỳ (Periodic Physical Inventory & Auditing)  
> **Tác nhân tham gia:** Dược sĩ / Ban kiểm kê / Chủ nhà thuốc (Authorized Staff / Admin), Hệ thống PharmaFlow (System).

### 2.7.1. Mục tiêu & Ý nghĩa Nghiệp vụ
Quản lý toàn diện quy trình kiểm kê kho định kỳ (hàng tuần, hàng tháng hoặc đột xuất) của nhà thuốc theo tiêu chuẩn GPP:
- Khởi tạo phiên kiểm kê (Stocktake Session) và tự động chụp lại ảnh chụp nhanh tồn kho sổ sách (**Snapshot**) tại thời điểm bắt đầu để làm mốc đối chiếu chuẩn bất biến.
- Hỗ trợ nhân viên đi đếm thực tế từng tủ thuốc, quét mã vạch hoặc nhập số lượng đếm được theo từng số lô cụ thể.
- Hệ thống tự động so khớp và tô màu làm nổi bật các dòng có sai lệch (Thừa / Thiếu / Khớp).
- Cho phép lưu tạm nhiều lần để tiếp tục đếm mà không mất dữ liệu.
- Khi xác nhận chốt cân đối (Reconciliation): Hệ thống tự động sinh ra các giao dịch điều chỉnh cân đối kho (`STOCKTAKE_ADJUSTMENT`), cập nhật lại tồn kho thực tế, khóa đóng băng phiên kiểm kê (`COMPLETED`) và tạo báo cáo kiểm kê chi tiết phục vụ cơ quan quản lý và kiểm toán tài chính.

### 2.7.2. Căn cứ Pháp lý & Quy tắc Nghiệp vụ (Business Rules)
* **Quy định Kiểm kê GPP (Thông tư 02/2018/TT-BYT):** Nhà thuốc bắt buộc phải kiểm kê định kỳ tối thiểu mỗi tháng một lần để phát hiện thuốc quá hạn, thuốc hỏng và hao hụt.
* **Tính Bất biến của Ảnh Snapshot (Snapshot Immutability):** Số lượng sổ sách trong phiên kiểm kê được cố định tại thời điểm mở phiên, không bị thay đổi bởi các giao dịch phát sinh sau đó để đảm bảo tính khách quan của phép đối soát.
* **BR16 (Cấm tồn kho âm):** Số lượng thực tế nhập vào cho từng lô bắt buộc phải $\ge 0$.
* **Cân đối Tự động & Nhật ký Biến động:** Mọi sai lệch phát sinh khi chốt kiểm kê bắt buộc tự động tạo bản ghi biến động loại `STOCKTAKE_ADJUSTMENT`.

### 2.7.3. Sơ đồ Tiến trình Hoạt động (Workflow Diagram)
*(Ánh xạ 100% từ trang diagram `2.7` trong tệp `pharma.drawio`)*

```mermaid
flowchart TD
    Start([Bắt đầu đợt kiểm kê kho định kỳ]) --> StepOpenSession[Tạo / Mở Phiên Kiểm kê - Create / Open Stocktake Session]
    
    StepOpenSession --> SysSnapshot["Hệ thống Chụp Ảnh Tồn kho Sổ sách Hiện tại (Capture Snapshot Immutability)"]
    SysSnapshot --> StepCount[Tiến hành Kiểm đếm Thực tế tại Tủ/Kệ Thuốc]
    
    StepCount --> StepEnterQty["Nhập Số lượng Thực tế Đếm Được theo Từng Lô (Enter Actual Qty by Batch)"]
    StepEnterQty --> SysCalcDiff["Hệ thống Tự động Tính Chênh lệch = Thực tế - Sổ sách (Difference = Actual - Snapshot)"]
    
    SysCalcDiff --> SysHighlight["Tô Màu Làm Nổi Bật Dòng Sai Lệch (Đỏ: Thiếu | Vàng: Thừa | Xanh: Khớp)"]
    SysHighlight --> StepReview[Ban Kiểm kê Rà soát Kết quả Đối chiếu]
    
    StepReview --> DecConfirmReconcile{Xác nhận Chốt Cân đối Kho? - Confirm Reconciliation?}
    
    %% Nhánh Chưa chốt: Tiếp tục đếm
    DecConfirmReconcile -- "Chưa chốt (Còn đếm tiếp)" --> StepSaveContinue[Lưu Tạm & Tiếp tục Kiểm đếm - Save / Continue Counting]
    StepSaveContinue --> StepCount

    %% Nhánh Chấp nhận Chốt cân đối
    DecConfirmReconcile -- "Đồng ý chốt cân đối" --> DecAnyDiff{Có Bất kỳ Dòng nào Sai lệch? - Difference != 0?}
    
    DecAnyDiff -- "Không có sai lệch (Khớp 100%)" --> SysSetCompleted[Chuyển Trạng thái Phiên Kiểm kê: COMPLETED]
    
    DecAnyDiff -- "Có sai lệch thừa/thiếu" --> SysCreateAdj["Hệ thống Tự động Tạo Bút toán Cân đối Kho"]
    SysCreateAdj --> SysUpdateOnHand["Cập nhật Tồn kho Thực tế on_hand_quantity cho Các Lô Sai lệch"]
    SysUpdateOnHand --> SysCreateMove["Tạo Các Bản ghi Biến động Kho: STOCKTAKE_ADJUSTMENT"]
    SysCreateMove --> SysSetCompleted

    SysSetCompleted --> StepViewUpdated[Xem Báo cáo Tổng kết Kiểm kê & Đóng băng Dữ liệu Phiên]
    StepViewUpdated --> EndSuccess([Hoàn tất Quy trình Kiểm kê & Cân đối Kho])
```

### 2.7.4. Bảng Kịch bản Thực thi Từng bước (Step-by-Step Scenario Table)

| Bước | Tác nhân | Thao tác Giao diện (UI Action) | Xử lý Hệ thống & Logic Backend | Quy tắc (BR) | Kết quả Đầu ra (Output) |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **1** | Dược sĩ / Admin | Mở màn hình danh sách kiểm kê (`admin/stocktake-list.jsp`) | `StocktakeServlet` (GET): Nạp danh sách các phiên kiểm kê trong quá khứ và phiên đang mở | — | Hiển thị bảng tổng kết các đợt kiểm kê |
| **2** | Dược sĩ / Admin | Nhấn nút **"+ Tạo phiên kiểm kê mới"** | Nhập tên đợt kiểm kê (ví dụ: "Kiểm kê định kỳ Tháng 10/2026"), chọn phạm vi kiểm kê | RBAC | Chuẩn bị khởi tạo phiên |
| **3** | Hệ thống | Khởi tạo phiên kiểm kê & Chụp ảnh tồn kho (Capture Snapshot) | Insert bảng `stocktakes` (`status = 'IN_PROGRESS'`). Copy toàn bộ số lượng `on_hand_quantity` của từng lô vào cột `snapshot_quantity` trong `stocktake_items` | Snapshot Immutability | Cố định số liệu sổ sách làm mốc so sánh chuẩn |
| **4** | Nhân viên | Cầm máy tính bảng hoặc danh sách in giấy, tiến hành đếm thực tế thuốc trên từng kệ | Thao tác vật lý: Đếm số hộp, số vỉ của từng số lô cụ thể | GPP | Có số liệu đếm thực tế |
| **5** | Nhân viên | Nhập số lượng thực tế đếm được vào từng dòng lô thuốc trên màn hình `admin/stocktake-detail.jsp` | Nhập `actual_quantity`. Hệ thống tự động tính toán chênh lệch: $\text{Difference} = \text{Actual} - \text{Snapshot}$ | BR16 | Cột chênh lệch được cập nhật thời gian thực |
| **6** | Hệ thống | Tự động làm nổi bật các dòng thuốc có chênh lệch | - Dòng khớp ($\Delta = 0$): Màu trắng/xanh nhạt bình thường.<br/>- Dòng thiếu ($\Delta < 0$): Nền đỏ nhạt, chữ đỏ đậm.<br/>- Dòng thừa ($\Delta > 0$): Nền vàng nhạt, chữ xanh đậm. | UI UX | Nhân viên dễ dàng tập trung vào các mặt hàng có nghi vấn |
| **7** | Nhân viên | Rà soát các dòng có sai lệch lớn: có thể đếm lại để xác nhận số liệu | Nếu phát hiện đếm nhầm $\rightarrow$ Sửa lại số lượng thực tế; nếu chưa đếm xong $\rightarrow$ Nhấn **"Lưu tạm"** | — | Cho phép kiểm kê nhiều ngày không mất dữ liệu |
| **8** | Dược sĩ / Admin | Sau khi đếm xong toàn bộ, nhấn nút **"Chốt cân đối kho"** (Reconcile) | Hiển thị modal cảnh báo tóm tắt: Tổng số mặt hàng kiểm đếm, số dòng thừa, số dòng thiếu, tổng giá trị chênh lệch tiền | — | Xác nhận trách nhiệm của Trưởng ca kiểm kê |
| **9** | Hệ thống | Kiểm tra xem có dòng nào có sai lệch không ($\Delta \neq 0$) | - Nếu không có sai lệch: Chuyển ngay sang Bước 12.<br/>- Nếu có sai lệch: Tiến hành quy trình cân đối tự động trong JDBC Transaction. | — | Rẽ nhánh xử lý |
| **10** | Hệ thống | Tự động cập nhật lại tồn kho của các lô có sai lệch | Cập nhật `inventory_batches`: Gán `on_hand_quantity = actual_quantity` | BR16 | Tồn kho thực tế và sổ sách trở nên đồng nhất |
| **11** | Hệ thống | Tự động ghi nhật ký biến động kho cân đối (`STOCKTAKE_ADJUSTMENT`) | Insert `inventory_movements`: `movement_type = 'STOCKTAKE_ADJUSTMENT'`, `quantity = difference`, `batch_id`, `reference_id = stocktake_id` | Audit Trail | Lưu vết đầy đủ cho từng lô có biến động |
| **12** | Hệ thống | Khóa phiên kiểm kê: Chuyển trạng thái sang `COMPLETED` | Cập nhật `stocktakes`: `status = 'COMPLETED'`, ghi nhận thời gian kết thúc và người phê duyệt | — | Phiên kiểm kê bị đóng băng, không thể chỉnh sửa |
| **13** | Hệ thống | Hiển thị Báo cáo tổng kết kiểm kê hoàn tất | Hiển thị bảng tổng kết sai lệch, tỷ lệ chính xác tồn kho, xuất file báo cáo phục vụ kiểm toán | — | Hoàn tất đợt kiểm kê thành công |

### 2.7.5. Ánh xạ Giao diện & Luồng Màn hình (UI Screen Mapping)
* **`SCR_STOCKTAKE_LIST` (`views/admin/stocktake-list.jsp` — `#dae8fc`):** Danh sách các đợt kiểm kê, trạng thái `Đang đếm` (`IN_PROGRESS`) hoặc `Đã hoàn tất` (`COMPLETED`).
* **`SCR_STOCKTAKE_DETAIL` (`views/admin/stocktake-detail.jsp` — `#dae8fc`):** Bảng kiểm kê chi tiết: Tên thuốc, Số lô, Hạn dùng, Tồn sổ sách (Snapshot), Thực tế đếm, Chênh lệch, Nút lưu tạm, Nút chốt cân đối.
* **`MODAL_CONFIRM_RECONCILIATION`:** Popup cảnh báo tổng kết sai lệch giá trị tiền và yêu cầu xác nhận mật khẩu Admin trước khi chốt kho.

### 2.7.6. Đặc tả Kỹ thuật & Backend Source Code Mapping
* **Controller xử lý:** `controller.StocktakeServlet`.
* **DAO liên quan:** `dao.StocktakeDAO`, `dao.StocktakeItemDAO`, `dao.InventoryBatchDAO`, `dao.InventoryMovementDAO`.
* **Cơ chế Transaction & SQL cốt lõi:**
  ```java
  Connection conn = DBContext.getConnection();
  try {
      conn.setAutoCommit(false);
      List<StocktakeItem> items = stocktakeDAO.getItemsByStocktakeId(conn, stocktakeId);
      
      for (StocktakeItem item : items) {
          int diff = item.getActualQuantity() - item.getSnapshotQuantity();
          if (diff != 0) {
              // 1. Cập nhật tồn kho thực tế của lô theo số đếm thực
              batchDAO.updateQuantity(conn, item.getBatchId(), item.getActualQuantity());
              // 2. Ghi biến động kho cân đối kiểm kê
              movementDAO.recordMovement(conn, item.getBatchId(), "STOCKTAKE_ADJUSTMENT", diff, stocktakeId, userId);
          }
      }
      // 3. Khóa đóng băng phiên kiểm kê
      stocktakeDAO.updateStatus(conn, stocktakeId, "COMPLETED", userId);
      conn.commit();
  } catch (Exception e) {
      conn.rollback();
      throw e;
  }
  ```

### 2.7.7. Kịch bản Ngoại lệ & Xử lý Rủi ro (Exceptions)
* **`EX-2.7.1` (Quầy POS vẫn bán hàng trong khi đang kiểm kê):** Do hệ thống áp dụng nguyên tắc **Snapshot Immutability**, số lượng sổ sách để so sánh được cố định tại thời điểm mở phiên. Hệ thống khuyến cáo: Nên thực hiện kiểm kê ngoài giờ mở cửa hoặc tạm ngừng phiên bán để tránh lệch số liệu vật lý.
* **`EX-2.7.2` (Phát hiện thuốc trên kệ nhưng chưa có số lô trong hệ thống):** Cho phép Dược sĩ bấm **"+ Thêm lô ngoài danh sách"**, nhập số lô mới và HSD thực tế; hệ thống ghi nhận dòng này với `snapshot_quantity = 0` và `actual_quantity = số đếm`.

### 2.7.8. Tiêu chí Nghiệm thu (Acceptance Criteria)
- [x] Phiếu kiểm kê chụp chính xác ảnh snapshot số lượng tồn kho của toàn bộ các lô tại thời điểm mở phiên.
- [x] Hệ thống tự động tính toán chênh lệch và tô màu nổi bật các dòng thừa/thiếu.
- [x] Cho phép lưu tạm nhiều lần trong quá trình đếm mà không mất dữ liệu.
- [x] Khi chốt cân đối, tồn kho của các lô bị lệch được cập nhật chuẩn xác theo số thực tế và toàn bộ biến động `STOCKTAKE_ADJUSTMENT` được ghi lại đầy đủ.
- [x] Phiên kiểm kê sau khi hoàn tất được chuyển sang trạng thái `COMPLETED` và đóng băng dữ liệu.

---

# 3. MA TRẬN ĐIỀU PHỐI TỒN KHO & KIỂM SOÁT ĐỒNG THỜI

### 3.1. Cơ chế Khóa Dòng Dữ liệu & Chống Race Condition giữa POS và Đơn Online

Tình huống rủi ro kinh điển trong quản lý bán hàng đa kênh (Omnichannel) là hiện tượng **Tranh chấp tồn kho (Race Condition)**: Khi một loại thuốc chỉ còn 2 hộp khả dụng, cùng một thời điểm:
- Khách hàng A đang bấm đặt mua 2 hộp trên Web Portal (**SWL 2.1**).
- Thu ngân B đang quét mã bán 2 hộp trực tiếp tại quầy POS (**SWL 2.3**).

Nếu không có cơ chế điều phối khóa đồng thời, cả hai giao dịch đều có thể thành công, dẫn đến tình trạng **Tồn kho âm vật lý** — vi phạm nghiêm trọng quy định BR16.

**Giải pháp Kiến trúc của PharmaFlow:**
1. **Pha 1 (Tại SWL 2.1 — Đặt Online):**
   - Khi khách hàng nhấn đặt hàng, hệ thống thực thi câu lệnh nguyên tử có điều kiện:
     ```sql
     UPDATE products 
     SET reserved_quantity = reserved_quantity + ? 
     WHERE id = ? AND (actual_quantity - reserved_quantity) >= ?;
     ```
   - Nếu điều kiện thỏa mãn $\rightarrow$ `reserved_quantity` tăng lên 2 $\rightarrow$ `available_quantity` giảm về 0.
2. **Pha 2 (Tại SWL 2.3 — POS Bán tại quầy):**
   - Khi thu ngân POS nhấn xác nhận thanh toán, hệ thống thực thi:
     ```sql
     SELECT actual_quantity, reserved_quantity 
     FROM products 
     WHERE id = ? FOR UPDATE;
     ```
   - Câu lệnh `FOR UPDATE` khóa dòng dữ liệu của sản phẩm. Hệ thống kiểm tra:
     $$\text{available\_quantity} = \text{actual\_quantity} - \text{reserved\_quantity} = 2 - 2 = 0 < 2$$
   - Hệ thống từ chối giao dịch POS ngay lập tức, thông báo cho thu ngân: *"Thuốc đã được khách đặt giữ chỗ online, không đủ tồn khả dụng để bán"*.

---

### 3.2. Bảng Biến động Tồn kho Toàn diện Qua 7 Luồng (Inventory Movement Master Table)

Bảng dưới đây tổng hợp chi tiết cách thức 7 Main Flows tác động lên 3 con số tồn kho và loại bản ghi `inventory_movements` tương ứng:

| Mã Luồng | Hành Động Kích Hoạt | Tác Động `actual_quantity` | Tác Động `reserved_quantity` | Tác Động `available_quantity` | Mã Biến Động Ghi Nhận (`movement_type`) | Bảng Dữ Liệu Tác Động Chính |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| **SWL 2.1** | Khách đặt đơn online thành công | Không đổi ($0$) | **Tăng** ($+Q$) | **Giảm** ($-Q$) | *(Chưa ghi movement kho)* | `products.reserved_quantity`, `orders` (PENDING) |
| **SWL 2.1** | Khách hủy đơn / Thanh toán VNPAY lỗi | Không đổi ($0$) | **Giảm** ($-Q$) | **Tăng** ($+Q$) | *(Không ghi)* | `products.reserved_quantity`, `orders` (CANCELLED) |
| **SWL 2.2** | Dược sĩ từ chối nhận đơn online | Không đổi ($0$) | **Giảm** ($-Q$) | **Tăng** ($+Q$) | *(Không ghi)* | `products.reserved_quantity`, `orders` (REJECTED) |
| **SWL 2.2** | Xuất kho giao hàng (Dispatch) | **Giảm** ($-Q$) | **Giảm** ($-Q$) | Không đổi ($0$) | `SALE_ONLINE` | `inventory_batches.on_hand_quantity`, `inventory_movements` |
| **SWL 2.3** | Bán lẻ thành công tại quầy POS | **Giảm** ($-Q$) | Không đổi ($0$) | **Giảm** ($-Q$) | `SALE_POS` | `inventory_batches.on_hand_quantity`, `sales`, `sale_items`, `inventory_movements` |
| **SWL 2.4** | Xác nhận nhập kho từ NCC | **Tăng** ($+Q$) | Không đổi ($0$) | **Tăng** ($+Q$) | `STOCK_IN` | `inventory_batches` (Tạo mới), `goods_receipts`, `inventory_movements` |
| **SWL 2.5** | Khóa lô thuốc (`BLOCK`) | Không đổi ($0$) | Không đổi ($0$) | **Giảm** ($-Q_{\text{batch}}$) | `STATUS_CHANGE_BLOCKED` | `inventory_batches.status = 'BLOCKED'`, `inventory_movements` |
| **SWL 2.5** | Mở khóa lô thuốc (`UNBLOCK`) | Không đổi ($0$) | Không đổi ($0$) | **Tăng** ($+Q_{\text{batch}}$) | `STATUS_CHANGE_ACTIVE` | `inventory_batches.status = 'ACTIVE'`, `inventory_movements` |
| **SWL 2.6** | Điều chỉnh tăng tồn kho | **Tăng** ($+\Delta Q$) | Không đổi ($0$) | **Tăng** ($+\Delta Q$) | `ADJUSTMENT` | `inventory_batches.on_hand_quantity`, `inventory_adjustments`, `inventory_movements` |
| **SWL 2.6** | Điều chỉnh giảm tồn kho | **Giảm** ($-\Delta Q$) | Không đổi ($0$) | **Giảm** ($-\Delta Q$) | `ADJUSTMENT` | `inventory_batches.on_hand_quantity`, `inventory_adjustments`, `inventory_movements` |
| **SWL 2.7** | Chốt cân đối kho kiểm kê | **Cập nhật** ($= Q_{\text{actual}}$) | Không đổi ($0$) | **Cập nhật** | `STOCKTAKE_ADJUSTMENT` | `inventory_batches.on_hand_quantity`, `stocktakes`, `stocktake_items`, `inventory_movements` |

---

### 3.3. Sơ đồ Máy trạng thái (State Machine Diagrams)

#### A. Vòng đời Trạng thái Đơn hàng Trực tuyến (Online Order Lifecycle)
```mermaid
stateDiagram-v2
    [*] --> PENDING: Khách đặt hàng thành công (SWL 2.1)
    PENDING --> CANCELLED: Thanh toán Online thất bại / Khách hủy (SWL 2.1)
    PENDING --> REJECTED: Dược sĩ từ chối đơn / Sai đơn Rx (SWL 2.2)
    PENDING --> CONFIRMED: Dược sĩ chấp nhận đơn (SWL 2.2)
    
    CONFIRMED --> PACKED: Nhân viên nhặt hàng FEFO & Đóng gói (SWL 2.2)
    PACKED --> SHIPPING: Bàn giao cho Shipper / Dispatch (SWL 2.2 - Trừ kho)
    
    SHIPPING --> DELIVERED: Shipper giao thành công & Thu tiền COD
    SHIPPING --> RETURNED: Khách không nhận / Hoàn trả
    
    CANCELLED --> [*]
    REJECTED --> [*]
    DELIVERED --> [*]
    RETURNED --> [*]
```

#### B. Vòng đời Trạng thái Lô thuốc trong Kho (Batch Status Lifecycle)
```mermaid
stateDiagram-v2
    [*] --> ACTIVE: Nhập kho HSD >= 180 ngày (SWL 2.4)
    ACTIVE --> BLOCKED: Khóa khẩn cấp / Thu hồi / Hỏng vỏ (SWL 2.5)
    BLOCKED --> ACTIVE: Mở khóa sau kiểm định (HSD > hiện tại) (SWL 2.5)
    ACTIVE --> EXPIRED: Tự động quét Cronjob khi expiry_date <= NOW
    BLOCKED --> EXPIRED: Tự động quét Cronjob khi expiry_date <= NOW
    ACTIVE --> DEPLETED: Xuất hết tồn kho (on_hand = 0)
    EXPIRED --> DISPOSED: Lập phiếu xuất hủy thuốc quá hạn
    
    DEPLETED --> [*]
    DISPOSED --> [*]
```

---

# 4. MA TRẬN TRUY VẾT YÊU CẦU TOÀN DIỆN (RTM)

### 4.1. Ma trận Ánh xạ: 7 Main Flows $\leftrightarrow$ Use Cases $\leftrightarrow$ Business Rules

| Mã Luồng | Tên Luồng Nghiệp Vụ | Use Cases Bao Phủ (SRS) | Business Rules Thực Thi | Căn Cứ Tiêu Chuẩn GPP & Luật Dược |
| :---: | :--- | :--- | :--- | :--- |
| **SWL 2.1** | Đặt hàng Trực tuyến & Thanh toán | `UC04`, `UC05`, `UC06`, `UC07`, `UC29` | **BR07**, **BR13**, **BR14**, **BR16**, **BR23**, **BR30** | Luật Dược 2016, Nghị định 13/2023/NĐ-CP |
| **SWL 2.2** | Xử lý Đơn Online, Phân bổ FEFO & Giao hàng | `UC08`, `UC10`, `UC14`, `UC17` | **BR11**, **BR13**, **BR16**, **BR18**, **BR23** | Thông tư 02/2018/TT-BYT (Nguyên tắc FEFO) |
| **SWL 2.3** | Bán hàng Tại Quầy POS & Kiểm soát Đơn thuốc Rx | `UC11`, `UC12`, `UC13`, `UC17`, `UC27` | **BR07**, **BR11**, **BR12**, **BR13**, **BR14**, **BR15**, **BR16**, **BR23**, **BR24** | Thông tư 52/2017/TT-BYT (Kê đơn ngoại trú), Chuẩn in hóa đơn GPP |
| **SWL 2.4** | Tiếp nhận Hàng & Nhập kho theo Lô | `UC16`, `UC20`, `UC25` | **BR09**, **BR10**, **BR16**, **BR23** | Thông tư 02/2018/TT-BYT (Hạn dùng $\ge 180$ ngày khi nhập kho) |
| **SWL 2.5** | Quản lý Trạng thái Lô: Khóa / Mở khóa Lô | `UC15`, `UC17`, `UC20` | **BR11**, **BR18**, Audit Trail | Quy trình Thu hồi & Đình chỉ lưu hành thuốc Bộ Y tế |
| **SWL 2.6** | Điều chỉnh Tồn kho Đột xuất do Hao hụt | `UC15`, `UC18`, `UC20` | **BR16**, RBAC, Audit Trail | Quy định Xử lý Hao hụt và Thất thoát Dược phẩm |
| **SWL 2.7** | Kiểm kê Định kỳ & Cân đối Kho Toàn diện | `UC15`, `UC19`, `UC20` | **BR16**, Snapshot Immutability, Audit Trail | Thông tư 02/2018/TT-BYT (Kiểm kê định kỳ tối thiểu hàng tháng) |

---

### 4.2. Ma trận Ánh xạ: 7 Main Flows $\leftrightarrow$ Màn hình Screen Flow $\leftrightarrow$ Controller & Database

| Mã Luồng | Màn Hình Screen Flow Ánh Xạ | Mã Định Danh Màn Hình | Tệp Giao Diện (JSP) | Controller Servlet Đảm Nhiệm | Bảng Cơ Sở Dữ Liệu Tác Động |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **SWL 2.1** | `Product Catalog`<br/>`Product Details`<br/>`Shopping Cart`<br/>`Checkout`<br/>`Order Success` | `SCR_CUST_CATALOG`<br/>`SCR_CUST_PROD_DETAIL`<br/>`SCR_CUST_CART`<br/>`SCR_CUST_CHECKOUT`<br/>`SCR_CUST_ORDER_OK` | `views/products.jsp`<br/>`views/product-detail.jsp`<br/>`views/customer/cart.jsp`<br/>`views/customer/checkout.jsp`<br/>`views/customer/order-success.jsp` | `ProductServlet.java`<br/>`CartServlet.java`<br/>`OnlineOrderServlet.java` | `products`<br/>`orders`<br/>`order_items` |
| **SWL 2.2** | `Online Order List`<br/>`Process Online Order`<br/>`Pick Products`<br/>`Dispatch Confirmation` | `SCR_STAFF_ORDER_LIST`<br/>`SCR_STAFF_ORDER_PROC`<br/>`MODAL_PICK_FEFO`<br/>`MODAL_DISPATCH_CONF` | `views/staff/online-order-list.jsp`<br/>`views/staff/online-order-detail.jsp`<br/>`views/staff/pick-modal.jsp`<br/>`views/staff/dispatch-modal.jsp` | `OnlineFulfillmentServlet.java` | `orders`<br/>`order_items`<br/>`inventory_batches`<br/>`products`<br/>`inventory_movements` |
| **SWL 2.3** | `POS Main`<br/>`Prescription Validation`<br/>`Batch Selection`<br/>`Confirm Sale`<br/>`Receipt` | `SCR_POS_MAIN`<br/>`MODAL_POS_RX_VALIDATE`<br/>`MODAL_POS_FEFO_SELECT`<br/>`MODAL_POS_CONFIRM`<br/>`SCR_POS_RECEIPT` | `views/pos/dashboard.jsp`<br/>`views/pos/prescription-modal.jsp`<br/>`views/pos/batch-modal.jsp`<br/>`views/pos/confirm-modal.jsp`<br/>`views/pos/pos-receipt.jsp` | `PosServlet.java` | `sales`<br/>`sale_items`<br/>`prescriptions`<br/>`inventory_batches`<br/>`inventory_movements` |
| **SWL 2.4** | `Receive Stock`<br/>`Inventory List` | `SCR_GOODS_RECEIPT_FORM`<br/>`SCR_ADM_GOODS_RECEIPT_LIST`<br/>`SCR_ADM_GOODS_RECEIPT_DETAIL` | `views/admin/goods-receipt-form.jsp`<br/>`views/admin/goods-receipt-list.jsp`<br/>`views/admin/goods-receipt-detail.jsp` | `GoodsReceiptServlet.java` | `goods_receipts`<br/>`goods_receipt_items`<br/>`inventory_batches`<br/>`inventory_movements` |
| **SWL 2.5** | `Inventory List`<br/>`Product Inventory Detail`<br/>`Batch Detail` | `SCR_INV_LIST`<br/>`SCR_INV_PROD_DETAIL`<br/>`SCR_INV_BATCH_DETAIL` | `views/admin/inventory-list.jsp`<br/>`views/admin/inventory-product.jsp`<br/>`views/admin/inventory-batch.jsp` | `InventoryServlet.java` | `inventory_batches`<br/>`inventory_movements` |
| **SWL 2.6** | `Inventory Adjustment`<br/>`Inventory List` | `SCR_INV_ADJUST_FORM`<br/>`SCR_ADM_ADJUSTMENT_LIST` | `views/admin/inventory-adjustment-form.jsp`<br/>`views/admin/inventory-adjustments.jsp` | `InventoryAdjustmentServlet.java` | `inventory_adjustments`<br/>`inventory_batches`<br/>`inventory_movements` |
| **SWL 2.7** | `Stocktake List`<br/>`Stocktake Details` | `SCR_STOCKTAKE_LIST`<br/>`SCR_STOCKTAKE_DETAIL` | `views/admin/stocktake-list.jsp`<br/>`views/admin/stocktake-detail.jsp` | `StocktakeServlet.java` | `stocktakes`<br/>`stocktake_items`<br/>`inventory_batches`<br/>`inventory_movements` |

---

# 5. KẾT LUẬN & HƯỚNG DẪN KIỂM THỬ (UAT GUIDELINES)

Tài liệu **Đặc tả Chi tiết 7 Luồng Nghiệp vụ Chính (7 Main Flows Specification)** đóng vai trò là "kim chỉ nam" kỹ thuật thống nhất xuyên suốt cho đội ngũ Phát triển Phần mềm (Developers), Đảm bảo Chất lượng (QA/QC Engineers), Chuyên viên Phân tích Nghiệp vụ (BA) và Giảng viên thẩm định dự án **PharmaFlow**.

### Hướng Dẫn Kiểm Thử Chấp Nhận Người Dùng (UAT Checklist):
1. **Kiểm tra tính toàn vẹn đa kênh (Omnichannel Integrity Test):**
   - Đặt 1 đơn hàng online qua **SWL 2.1**. Kiểm tra ngay trên giao diện quầy POS (**SWL 2.3**): Số lượng tồn khả dụng `available_quantity` phải giảm ngay lập tức, trong khi số lượng thực tế vật lý `actual_quantity` vẫn giữ nguyên.
2. **Kiểm tra ràng buộc an toàn dược học (Rx & GPP Compliance Test):**
   - Cố tình thêm thuốc có cờ `rx_flag = TRUE` vào giỏ hàng POS tại **SWL 2.3** mà không điền thông tin Bác sĩ: Nút thanh toán bắt buộc phải bị vô hiệu hóa.
   - Thử nhập kho một lô thuốc có hạn dùng dưới 180 ngày tại **SWL 2.4**: Hệ thống bắt buộc phải báo lỗi và chặn lưu phiếu.
3. **Kiểm tra truy vết FEFO (FEFO Automation Test):**
   - Nhập 2 lô thuốc khác nhau của cùng một sản phẩm (Lô A hạn 06/2027, Lô B hạn 12/2026).
   - Tiến hành bán tại POS (**SWL 2.3**) hoặc xuất đơn online (**SWL 2.2**): Hệ thống bắt buộc phải tự động chọn xuất Lô B trước Lô A.
4. **Kiểm tra cơ chế khóa khẩn cấp (Emergency Batch Lockdown Test):**
   - Thực hiện khóa một lô thuốc tại **SWL 2.5**. Mở lại màn hình POS (**SWL 2.3**) và tìm kiếm thuốc đó: Lô vừa bị khóa lập tức không được hiển thị hay gợi ý trong giỏ hàng.
5. **Kiểm tra tính nhất quán kiểm kê (Stocktake Consistency Test):**
   - Mở một phiên kiểm kê tại **SWL 2.7**. Bán lẻ 1 hộp thuốc tại POS (**SWL 2.3**). Số liệu `snapshot_quantity` trong phiên kiểm kê vẫn phải giữ nguyên mốc ban đầu để đảm bảo tính khách quan của phép đối soát.

---
*Tài liệu được biên soạn và chuẩn hóa bởi Đội ngũ Giải pháp & Phân tích Nghiệp vụ Nhóm 03 — Dự án PharmaFlow (ISP392 — IS2005 — FA26).*
