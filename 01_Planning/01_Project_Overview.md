# TỔNG QUAN DỰ ÁN PHARMAFLOW (01_PROJECT_OVERVIEW)
### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
#### (Smart Inventory & Sales Management System for Private Pharmacies)

> **Mã tài liệu:** `00_police/01_Project_Overview.md`  
> **Dự án:** PharmaFlow (ISP392 / IS2005 — Group 3)  
> **Phạm vi tài liệu:** Mô tả toàn diện dự án, bối cảnh thực tiễn, mục tiêu chiến lược, kiến trúc giải pháp và phân tích đối tượng sử dụng theo mô hình phân quyền vai trò (RBAC).  
> **Tài liệu tham chiếu căn cứ:**  
> - `02_Requirement/PharmaFlow_Complete_Guide_FINAL.md`  
> - `02_Requirement/7mainflow/Description SWL 1.md` → `Description SWL 7.md`  
> - `05_Development/Pharma_Flow-main/docs/feature-ownership.md` & `inventory-availability-rules.md`  
> - Cơ sở dữ liệu chuẩn: `db_vi_full.sql`  
> **Ngày ban hành:** 26/10/2026 | **Phiên bản:** v1.0 — Baseline Release  

---

## MỤC LỤC TỔNG QUAN

1. [Giới thiệu & Mô tả Dự án (Project Description)](#1-giới-thiệu--mô-tả-dự-án-project-description)
   - 1.1. Bối cảnh thực tiễn & Nhu cầu cấp thiết
   - 1.2. Giải pháp PharmaFlow
   - 1.3. Mô hình vận hành Đa kênh (Omnichannel)
   - 1.4. Kiến trúc Kỹ thuật & Ngăn xếp Công nghệ (Technology Stack)
2. [Mục tiêu của Dự án (Project Objectives)](#2-mục-tiêu-của-dự-án-project-objectives)
   - 2.1. Mục tiêu Kinh doanh & Tối ưu Dòng tiền (Business Goals)
   - 2.2. Mục tiêu Quản lý Kho & An toàn Dược học (Inventory & Medication Safety Goals)
   - 2.3. Mục tiêu Pháp lý & Chuẩn mực Thực hành Tốt Nhà thuốc (GPP & Regulatory Goals)
   - 2.4. Mục tiêu Kỹ thuật & Hiệu năng Hệ thống (Technical & Architectural Goals)
3. [Đối tượng Sử dụng & Phân quyền Vai trò (Target Users & Stakeholders)](#3-đối-tượng-sử-dụng--phân-quyền-vai-trò-target-users--stakeholders)
   - 3.1. Chủ Nhà thuốc / Quản trị viên (`CHU_QUAN_QUAN_TRI`)
   - 3.2. Dược sĩ / Nhân viên Quầy Bán hàng (`NHAN_VIEN`)
   - 3.3. Nhân viên Giao hàng (`NHAN_VIEN_GIAO_HANG`)
   - 3.4. Khách hàng / Bệnh nhân (`KHACH_HANG`)
   - 3.5. Các Tác nhân & Hệ thống Bên ngoài (External Actors & Systems)
4. [Ma trận Phân quyền & Tính năng (Feature-Role Matrix)](#4-ma-trận-phân-quyền--tính-năng-feature-role-matrix)
5. [Tóm tắt 7 Luồng Nghiệp vụ Cốt lõi (Core Business Flows Alignment)](#5-tóm-tắt-7-luồng-nghiệp-vụ-cốt-lõi-core-business-flows-alignment)

---

## 1. GIỚI THIỆU & MÔ TẢ DỰ ÁN (PROJECT DESCRIPTION)

### 1.1. Bối cảnh thực tiễn & Nhu cầu cấp thiết

Tại Việt Nam, các nhà thuốc tư nhân và chuỗi nhà thuốc quy mô vừa và nhỏ đóng vai trò là "tuyến đầu" trong việc cung cấp dược phẩm, sơ cứu y tế và tư vấn chăm sóc sức khỏe cộng đồng. Tuy nhiên, phần lớn các cơ sở này vẫn đang vận hành dựa trên các phương thức quản lý truyền thống, bán tự động hoặc chắp vá, dẫn đến hàng loạt rủi ro nghiêm trọng:

- **Hao hụt tài chính do thuốc hết hạn:** Thuốc là mặt hàng có hạn sử dụng (Expiry Date) nghiêm ngặt và giá trị nhập cao. Do không quản lý chi tiết theo từng **Số lô (Batch Number)** và thiếu cơ chế cảnh báo cận date tự động, các nhà thuốc thường xuyên đối mặt với việc thuốc nằm chết trên kệ, phải tiêu hủy gây tổn thất hàng chục đến hàng trăm triệu đồng mỗi năm.
- **Rủi ro sức khỏe cộng đồng từ thuốc kê đơn:** Tình trạng bán thuốc kháng sinh, thuốc điều trị tim mạch, tiểu đường... không có đơn thuốc của bác sĩ diễn ra tràn lan do thiếu công cụ số hóa để kiểm soát và lưu trữ bằng chứng y khoa.
- **Tranh chấp dữ liệu tồn kho giữa quầy và online:** Xu hướng mua sắm dược phẩm và sản phẩm chăm sóc sức khỏe online bùng nổ, nhưng nếu không có cơ chế "giữ hàng" (Reservation) đồng bộ, tình trạng "đơn đã chốt trên mạng nhưng quầy vừa bán hết" diễn ra liên tục, làm giảm uy tín thương hiệu.
- **Gian lận nội bộ và sai lệch kiểm kê:** Thuốc viên nhỏ, đóng gói đa dạng (Viên, Vỉ, Hộp, Chai, Lọ, Thùng) dẫn đến sai số rất lớn khi bán cắt liều hoặc nhập hàng, gây thất thoát mà chủ nhà thuốc không thể truy xét nguồn gốc do thiếu nhật ký kiểm toán (Audit Trail).
- **Yêu cầu khắt khe từ Cơ quan Quản lý Dược:** Thông tư 02/2018/TT-BYT và các tiêu chuẩn GPP (Good Pharmacy Practice) yêu cầu bắt buộc các nhà thuốc phải có phần mềm quản lý kết nối dữ liệu, quản lý xuất nhập tồn theo lô và lưu vết mọi biến động kho.

### 1.2. Giải pháp PharmaFlow

**PharmaFlow** được nghiên cứu và phát triển nhằm giải quyết triệt để những bất cập trên. Đây là hệ thống thông tin quản lý toàn diện (Comprehensive ERP & POS System) được may đo chuyên biệt cho các nhà thuốc tư nhân, số hóa toàn bộ vòng đời của sản phẩm dược: từ lúc lập dự trù đơn mua hàng (`Purchase Order`), tiếp nhận nhập kho theo lô (`Goods Receipt`), quản lý hạn dùng thông minh (`FEFO`), bán hàng tại quầy POS, phân phối bán hàng trực tuyến (E-commerce Storefront) cho đến kiểm kê, cân đối hao hụt và báo cáo doanh thu tài chính.

```
       ┌────────────────────────────────────────────────────────┐
       │             HỆ THỐNG DƯỢC PHẨM PHARMAFLOW              │
       └──────────────────────────┬─────────────────────────────┘
                                  │
         ┌────────────────────────┼────────────────────────┐
         ▼                        ▼                        ▼
┌──────────────────┐    ┌──────────────────┐    ┌──────────────────┐
│   STOREFRONT &   │    │  QUẦY BÁN LẺ POS │    │  QUẢN TRỊ KHO &  │
│   E-COMMERCE     │    │  & AN TOÀN RX    │    │  CHỈ SỐ FEFO     │
│ (Khách mua, giỏ, │    │(Quét barcode, kê │    │(Lô, HSD, giữ kho,│
│  VNPAY, theo dõi)│    │ đơn, in hóa đơn) │    │ cảnh báo, nhập)  │
└──────────────────┘    └──────────────────┘    └──────────────────┘
```

### 1.3. Mô hình vận hành Đa kênh (Omnichannel)

PharmaFlow xóa bỏ ranh giới giữa kênh bán hàng trực tiếp và trực tuyến nhờ cơ chế chia sẻ kho hàng thời gian thực:

1. **Quầy bán lẻ trực tiếp (Point of Sale - POS):** Dành cho Dược sĩ quầy thuốc với giao diện tối ưu hóa cho thao tác quét mã vạch barcode, phím tắt nhanh, kiểm soát đơn thuốc kê đơn (`Rx`) và in biên lai GPP.
2. **Cửa hàng trực tuyến (Online Storefront):** Dành cho khách hàng tra cứu thuốc, xem giá niêm yết, chọn quy cách đóng gói và đặt hàng giao tận nơi.
3. **Cơ chế giữ hàng thông minh (Three-Tier Inventory Model):** Phân tách minh bạch giữa 3 chỉ số số lượng:
   $$\text{Số lượng Khả dụng (Có thể bán)} = \text{Số lượng Thực tế trong Kho} - \text{Số lượng Đang giữ cho đơn Online}$$
   $$\text{Available Quantity} = \text{On-Hand Quantity} - \text{Reserved Quantity}$$
4. **Hàng đợi điều phối giao hàng (Delivery Queue):** Tách bạch luồng chuẩn bị đóng gói của nhân viên quầy và luồng giao hàng thực tế của Shipper, đảm bảo hàng chỉ trừ khỏi kho vật lý khi Shipper thực sự nhận hàng đi giao.

### 1.4. Kiến trúc Kỹ thuật & Ngăn xếp Công nghệ (Technology Stack)

Hệ thống được thiết kế theo kiến trúc chuẩn mực **Java EE / Jakarta EE** kết hợp mô hình phân tầng nghiêm ngặt (Strict Layered Architecture), đảm bảo tính ổn định, chịu tải cao, dễ kiểm thử và loại trừ hoàn toàn các phụ thuộc framework cồng kềnh:

| Thành phần | Công nghệ lựa chọn | Mục đích & Đặc tả kỹ thuật |
|:---|:---|:---|
| **Ngôn ngữ nền tảng** | **Java 17 (LTS)** | Khai thác hiệu năng cao, các tính năng bảo mật mới, quản lý bộ nhớ tối ưu. |
| **Nền tảng Web Core** | **Jakarta EE 10 (`jakarta.*`)** | Sử dụng chuẩn Jakarta Servlet API 6.0, Jakarta Server Pages (JSP) 3.1. |
| **Giao diện hiển thị** | **JSP + JSTL 3.0** | Không sử dụng Scriptlet; 100% logic hiển thị qua EL (Expression Language) và JSTL tags; giao diện phân tách rõ theo thư mục `WEB-INF/views/`. |
| **Tầng điều khiển** | **Servlet Controller** | Áp dụng mô hình Front-Controller pattern, điều phối luồng request, xác thực quyền truy cập và áp dụng mẫu thiết kế **PRG (Post-Redirect-Get)** chống gửi trùng form. |
| **Tầng truy cập dữ liệu** | **Custom JDBC DAO Pattern** | Mọi DAO (`ProductDAO`, `InventoryDAO`, `PosDAO`,...) đều kế thừa từ lớp cơ sở `DBContext`; sử dụng `PreparedStatement` chống lỗi SQL Injection. |
| **Quản lý Giao dịch DB** | **JDBC Atomic Transactions** | Các thao tác nhiều bước (bán hàng POS, nhận hàng, hủy đơn giữ chỗ) được bọc trong `conn.setAutoCommit(false)` và `conn.commit() / conn.rollback()`. Sử dụng cơ chế khóa dòng `SELECT ... FOR UPDATE` để ngăn chặn tuyệt đối tình trạng Race Condition (bán đè kho). |
| **Hệ quản trị CSDL** | **MySQL 8.0** | Cấu hình bảng mã `utf8mb4`, engine `InnoDB` hỗ trợ khóa ngoại (FK) và ACID transaction. Tối ưu hóa chỉ mục (Indexes) trên các trường `barcode`, `sku`, `status`, `expiry_date`. |
| **Máy chủ Ứng dụng** | **Apache Tomcat 10+** | Web Container chuẩn mực cho Jakarta EE 10 servlet container. |
| **Cổng thanh toán** | **VNPAY Sandbox** | Tích hợp cổng thanh toán trực tuyến qua giao thức HTTP Redirect với thuật toán mã hóa chữ ký số `HMAC-SHA512`, hỗ trợ kiểm tra mã phản hồi và xác thực số tiền giao dịch an toàn. |

---

## 2. MỤC TIÊU CỦA DỰ ÁN (PROJECT OBJECTIVES)

PharmaFlow được định hình với 4 nhóm mục tiêu chiến lược cốt lõi:

```
                  MỤC TIÊU DỰ ÁN PHARMAFLOW
  ┌───────────────────────────┬───────────────────────────┐
  ▼                           ▼                           ▼
[KINH DOANH & TỐI ƯU]    [KHO & DƯỢC HỌC]       [PHÁP LÝ & GPP]
• Tăng doanh thu đa kênh • Triệt tiêu cận date  • Chuẩn Thông tư 02
• Giảm tồn đọng vốn      • Áp dụng chuẩn FEFO   • Kiểm soát thuốc Rx
• Tăng tốc bán POS       • Giữ hàng online      • Audit Trail 100%
```

### 2.1. Mục tiêu Kinh doanh & Tối ưu Dòng tiền (Business Goals)
- **Tối ưu hóa vòng quay vốn lưu động:** Giảm thiểu vốn chết nằm trong kho thông qua việc theo dõi chặt chẽ tiến độ bán của từng dòng sản phẩm và hỗ trợ lập đơn mua hàng (`Purchase Order`) đúng thời điểm.
- **Mở rộng kênh tiếp cận khách hàng:** Mang nhà thuốc truyền thống lên không gian số với web bán hàng tiện lợi, giúp nhà thuốc tiếp cận thêm tệp khách hàng trẻ, khách hàng bận rộn hoặc người bệnh ngại ra ngoài.
- **Rút ngắn thời gian phục vụ tại quầy:** Thao tác bán hàng POS được thiết kế đạt tốc độ dưới 30 giây cho một đơn hàng thông thường, giảm thiểu thời gian chờ đợi của bệnh nhân vào giờ cao điểm.
- **Minh bạch hóa tài chính:** Cung cấp cho Chủ nhà thuốc cái nhìn tức thì về doanh thu trong ngày, lợi nhuận gộp theo từng sản phẩm dựa trên giá vốn bình quân nhập kho, ngăn chặn thất thoát tiền mặt.

### 2.2. Mục tiêu Quản lý Kho & An toàn Dược học (Inventory & Medication Safety Goals)
- **Kiểm soát chi tiết theo Lô & Hạn sử dụng:** Không quản lý thuốc chung chung theo số lượng tồn tổng, mà quản lý chính xác từng đơn vị thuốc thuộc số lô nào, sản xuất ngày nào, hạn dùng ngày nào và vị trí bảo quản tại đâu.
- **Tự động hóa nguyên tắc FEFO (First-Expired, First-Out):** Hệ thống tự động đề xuất và trừ tồn ở lô có hạn sử dụng gần nhất còn hiệu lực trước khi bán; nhân viên không phải tự nhẩm tính hay tìm kiếm thủ công.
- **Cơ chế Cảnh báo đa cấp độ (Multi-Level Alert Engine):**
  - Cảnh báo tồn kho dưới ngưỡng an toàn (`LOW_STOCK`): Nhắc nhở Dược sĩ tạo đơn đặt hàng bổ sung kịp thời.
  - Cảnh báo thuốc sắp hết hạn (`NEAR_EXPIRY`): Đánh dấu các lô còn dưới 90 ngày (hoặc ngưỡng do Admin cấu hình) để ưu tiên xả hàng hoặc liên hệ nhà sản xuất hoàn trả.
  - Cảnh báo thuốc hết hạn (`EXPIRED`): Tự động cô lập, khóa chức năng bán để bảo vệ an toàn cho bệnh nhân.
  - Khóa lô khẩn cấp (`BLOCKED`): Khóa tức thì các lô thuốc nghi ngờ kém chất lượng hoặc có lệnh thu hồi từ cơ quan chức năng.
- **Tuyệt đối không để tồn kho âm (`BR16`):** Kiểm tra tính khả dụng của số lượng tại mọi điểm bán và mọi bước giao dịch DB; chặn đứng lỗi âm kho do bán vượt quá thực tế.

### 2.3. Mục tiêu Pháp lý & Chuẩn mực Thực hành Tốt Nhà thuốc (GPP & Regulatory Goals)
- **Kiểm soát nghiêm ngặt Thuốc kê đơn (`Rx`):** Thực thi đúng quy định của Luật Dược số 105/2016/QH13 và Thông tư của Bộ Y tế. Khi bán thuốc kê đơn, hệ thống bắt buộc nhân viên phải xác nhận đã kiểm tra đơn thuốc, ghi nhận tên bác sĩ, cơ sở khám chữa bệnh hoặc lưu trữ ảnh chụp đơn thuốc.
- **Minh bạch hóa thông tin trên Hóa đơn/Biên lai GPP (`BR15`):** Mọi hóa đơn bán ra bắt buộc in rõ: Tên biệt dược, hoạt chất, số lô sản xuất, hạn sử dụng, hướng dẫn sử dụng và thông tin Dược sĩ tư vấn.
- **Lưu vết biến động kho toàn diện (Traceable Audit Trail):** Bảng `inventory_movements` ghi nhận vĩnh viễn mọi hành động xuất, nhập, điều chỉnh, giữ hàng, giải phóng, hủy lô kèm theo mã giao dịch liên quan (`reference_id`), người thực hiện (`performed_by`) và thời điểm chính xác (`created_at`).
- **Bảo mật dữ liệu cá nhân:** Tuân thủ các quy định bảo vệ dữ liệu cá nhân theo Nghị định 13/2023/NĐ-CP; phân quyền truy cập chặt chẽ theo vai trò (RBAC).

### 2.4. Mục tiêu Kỹ thuật & Hiệu năng Hệ thống (Technical & Architectural Goals)
- **Tốc độ phản hồi cao (High Responsiveness):** Tốc độ phản hồi các truy vấn tra cứu sản phẩm và quét mã vạch barcode tại quầy POS đạt $< 200\text{ms}$.
- **Tính toàn vẹn dữ liệu (Data Integrity & ACID):** Đảm bảo không xảy ra sai lệch số liệu tồn kho hoặc mất tiền của khách hàng khi xảy ra sự cố mạng trong quá trình thanh toán trực tuyến.
- **Tính module hóa và dễ bảo trì:** Các chức năng được phân định quyền sở hữu rõ ràng trong `feature-ownership.md`, mã nguồn tuân thủ Clean Code và không phụ thuộc vào các thư viện bên ngoài không cần thiết.

---

## 3. ĐỐI TƯỢNG SỬ DỤNG & PHÂN QUYỀN VAI TRÒ (TARGET USERS & STAKEHOLDERS)

PharmaFlow phân loại người dùng thành **04 Nhóm Tác nhân Nội bộ (Roles)** và **03 Nhóm Tác nhân Bên ngoài (External Actors)**. Các mã vai trò được chuẩn hóa đồng nhất từ cơ sở dữ liệu (`db_vi_full.sql`) đến mã nguồn Java:

```
                               CÁC VAI TRÒ TRONG HỆ THỐNG PHARMAFLOW
                                                 │
        ┌────────────────────────┬───────────────┴────────────────┬────────────────────────┐
        ▼                        ▼                                ▼                        ▼
┌──────────────────┐   ┌──────────────────┐             ┌──────────────────┐     ┌──────────────────┐
│ CHỦ QUÁN QUẢN TRỊ│   │    NHÂN VIÊN     │             │NHÂN VIÊN GIAO HÀNG│    │    KHÁCH HÀNG    │
│(CHU_QUAN_QUAN_TRI│   │   (NHAN_VIEN)    │             │(NHAN_VIEN_GIAO_   │    │   (KHACH_HANG)   │
│   / Admin)       │   │   / Dược sĩ)     │             │    HANG / Shipper)│    │   / Bệnh nhân)   │
└──────────────────┘   └──────────────────┘             └──────────────────┘     └──────────────────┘
```

---

### 3.1. Chủ Nhà thuốc / Quản trị viên (`CHU_QUAN_QUAN_TRI`)

#### A. Chân dung & Trách nhiệm
Là người chủ sở hữu nhà thuốc, Dược sĩ phụ trách chuyên môn hoặc Quản lý cấp cao của cơ sở kinh doanh. Chịu trách nhiệm cao nhất về mặt pháp lý, hiệu quả kinh doanh, an toàn chất lượng thuốc và bảo mật dữ liệu của nhà thuốc.

#### B. Nhu cầu cốt lõi
- Cần một "bức tranh tổng thể" (Dashboard) phản ánh doanh số hôm nay, lượng đơn hàng đang xử lý, thuốc nào sắp hết và lô nào cận date.
- Giám sát toàn bộ dòng tiền, giá vốn hàng bán (COGS) và tỷ suất lợi nhuận gộp theo từng khoảng thời gian.
- Kiểm soát tài khoản và quyền hạn của nhân viên để ngăn ngừa việc nhân viên tự ý sửa giá hoặc gian lận hàng hóa.
- Quản lý quan hệ với nhà cung cấp và phê duyệt các đơn đặt hàng bổ sung kho lớn.

#### C. Quyền hạn & Chức năng chi tiết
1. **Bảng điều khiển & Báo cáo cấp cao (Dashboard & Reports):**
   - Xem tổng doanh thu, lợi nhuận gộp, số giao dịch POS và đơn online hoàn tất.
   - Báo cáo phân tích doanh thu theo ngày, theo danh mục hoặc theo nhân viên bán.
   - Báo cáo tổng giá trị tồn kho theo giá vốn nhập.
2. **Quản trị Danh mục Tổng thể (Master Catalog Management):**
   - Thêm mới, chỉnh sửa, ngừng hoạt động (`NGUNG_HOAT_DONG`) các sản phẩm thuốc, danh mục thuốc (`categories`) và nhà cung cấp (`suppliers`).
   - Thiết lập cấu hình thuốc: Cờ bán online (`online_sale_allowed`), Cờ phân loại kê đơn (`rx_flag`: `KHONG_KE_DON`, `KE_DON`, `HAN_CHE`).
3. **Quản lý Đơn mua hàng Nhà cung cấp (`Purchase Orders`):**
   - Tạo mới đơn dự trù đặt hàng, gửi PO cho nhà cung cấp, theo dõi trạng thái giao hàng từ NCC.
4. **Quản trị Tài khoản Nhân viên (`Staff Accounts Management`):**
   - Tạo tài khoản nhân viên mới, phân quyền vai trò (`NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`).
   - Khóa / Kích hoạt tài khoản nhân viên (`HOAT_DONG` $\leftrightarrow$ `NGUNG_HOAT_DONG`).
   - Không cho phép xóa vĩnh viễn tài khoản nhân viên để bảo toàn tính toàn vẹn của lịch sử giao dịch và kiểm toán.
5. **Giám sát Kho & Cân đối Kiểm kê:**
   - Xem toàn bộ lịch sử biến động kho (`inventory-history.jsp`).
   - Cấu hình ngưỡng cảnh báo tồn thấp và ngưỡng ngày cận hạn.
   - Khóa/Mở khóa các lô thuốc khẩn cấp (`BLOCK` / `UNBLOCK`).
   - Phê duyệt các đợt kiểm kê (`Stocktake`) và phiếu điều chỉnh kho (`Inventory Adjustment`).

---

### 3.2. Dược sĩ / Nhân viên Quầy Bán hàng (`NHAN_VIEN`)

#### A. Chân dung & Trách nhiệm
Là Dược sĩ đại học hoặc Dược sĩ cao đẳng trực tiếp đứng quầy tư vấn thuốc, bán lẻ cho khách hàng tại cửa hàng và xử lý đóng gói các đơn hàng phát sinh từ website. Chịu trách nhiệm trực tiếp về an toàn dùng thuốc, tư vấn đúng liều và nhặt đúng quy cách lô hàng.

#### B. Nhu cầu cốt lõi
- Thao tác bán hàng tại quầy nhanh chóng, mượt mà, hỗ trợ máy quét mã vạch và tìm kiếm thuốc theo tên hoạt chất hoặc tên biệt dược.
- Được hệ thống chỉ dẫn rõ ràng: Sản phẩm này có cần đơn bác sĩ không? Lấy từ lô nào thì đúng quy tắc FEFO?
- Nhận danh sách đơn đặt hàng online, biết chính xác vị trí thuốc trên kệ để nhặt hàng đóng gói.
- Thao tác nhập hàng khi xe hàng nhà cung cấp chuyển tới.

#### C. Quyền hạn & Chức năng chi tiết
1. **Vận hành Quầy Bán lẻ POS (`/pos`):**
   - Quét mã vạch barcode, tìm kiếm sản phẩm nhanh.
   - Bán thuốc theo nhiều đơn vị quy đổi (Hộp, Vỉ, Viên) với giá tự động tính theo tỷ lệ chuẩn.
   - **Bị khóa hoàn toàn trường sửa giá:** Nhân viên không thể tự ý thay đổi giá bán lẻ niêm yết của nhà thuốc (`BR12`).
   - Kiểm tra và xác nhận thông tin đơn thuốc đối với các dòng thuốc kê đơn (`KE_DON` - `BR13`, `BR24`).
   - Xác nhận thanh toán tiền mặt/chuyển khoản và in biên lai GPP tự động có đầy đủ Số lô, HSD (`BR15`).
2. **Xử lý Đơn hàng Trực tuyến (`/fulfillment`):**
   - Xem danh sách đơn hàng mới đặt (`CHO_XU_LY`).
   - Thao tác duyệt đơn: Xác nhận (`DA_XAC_NHAN`) $\rightarrow$ Chuẩn bị nhặt hàng (`DANG_CHUAN_BI`) $\rightarrow$ Sẵn sàng giao (`SAN_SANG`).
   - Nhặt hàng theo đúng số lô FEFO mà hệ thống đã giữ chỗ trước đó.
   - Từ chối đơn hàng (`TU_CHOI`) nếu không liên lạc được khách hoặc phát hiện đơn thuốc không hợp lệ; hệ thống sẽ tự động giải phóng lượng hàng giữ chỗ trả về kho.
3. **Tiếp nhận & Nhập kho Hàng mới (`/goods-receipts`):**
   - Lập phiếu nhập kho đối chiếu với hóa đơn NCC.
   - Bắt buộc kiểm tra ngoại quan bao bì, nhập Số lô, Ngày sản xuất, Hạn sử dụng (hạn dùng phải $\ge 180$ ngày theo `BR10`).
4. **Nghiệp vụ Kho Khác:**
   - Thực hiện đếm thuốc thực tế trong các đợt kiểm kê định kỳ (`Stocktake`).
   - Lập biên bản điều chỉnh kho khi phát hiện thuốc vỡ, hỏng bao bì hoặc ẩm mốc.
5. **Ràng buộc Bảo mật:**
   - Bị che hoàn toàn giá vốn (`cost_price`), biên lợi nhuận gộp và các báo cáo tài chính cấp cao của nhà thuốc (`BR21`).

---

### 3.3. Nhân viên Giao hàng (`NHAN_VIEN_GIAO_HANG`)

#### A. Chân dung & Trách nhiệm
Là nhân viên giao hàng nội bộ của nhà thuốc hoặc đối tác vận chuyển chuyên trách đưa thuốc từ cửa hàng đến tận địa chỉ người bệnh. Đảm bảo giao đúng người, đúng địa chỉ và giữ nguyên vẹn chất lượng bao bì thuốc trong quá trình vận chuyển.

#### B. Nhu cầu cốt lõi
- Một giao diện tinh gọn, dễ nhìn trên thiết bị di động.
- Xem nhanh danh sách các đơn hàng đã được quầy đóng gói xong và sẵn sàng đi giao.
- Xem rõ địa chỉ nhận hàng, số điện thoại khách hàng và ghi chú giao hàng.
- Bấm nút nhận đơn và cập nhật kết quả giao hàng dễ dàng.

#### C. Quyền hạn & Chức năng chi tiết
1. **Truy cập Hàng đợi Giao hàng Chung (`/delivery`):**
   - Xem danh sách các đơn hàng ở các trạng thái liên quan: Sẵn sàng giao (`SAN_SANG`), Đang giao (`DANG_GIAO`), Giao hoàn tất (`HOAN_TAT`).
2. **Thực hiện Quy trình Giao hàng 2 Bước:**
   - **Bước 1: Bắt đầu giao hàng (Start Delivery):** Bấm nhận gói hàng $\rightarrow$ Đơn chuyển sang `DANG_GIAO`.  
     *(Lưu ý kỹ thuật: Đây chính là thời điểm hệ thống thực hiện trừ tồn kho vật lý `on_hand_quantity` và xóa trạng thái giữ hàng `reserved_quantity`).*
   - **Bước 2: Xác nhận hoàn tất (Complete Delivery):** Khi khách đã nhận hàng thành công $\rightarrow$ Chuyển trạng thái đơn sang `HOAN_TAT`.
3. **Ràng buộc Phân quyền:**
   - Chỉ được thao tác trên các đơn thuộc luồng giao hàng; bị chặn hoàn toàn khỏi khu vực quản trị, khu vực POS quầy và các màn hình nhập kho.

---

### 3.4. Khách hàng / Bệnh nhân (`KHACH_HANG`)

#### A. Chân dung & Trách nhiệm
Là người tiêu dùng đại chúng, bệnh nhân hoặc thân nhân người bệnh có nhu cầu mua thuốc chữa bệnh, thực phẩm chức năng, thiết bị y tế gia đình thông qua website trực tuyến của nhà thuốc.

#### B. Nhu cầu cốt lõi
- Dễ dàng tra cứu thông tin thuốc: thành phần, công dụng, liều dùng, tác dụng phụ và giá cả rõ ràng.
- Đặt hàng nhanh chóng, không bắt buộc quy trình phức tạp đối với các thuốc thông thường (OTC).
- Lựa chọn linh hoạt hình thức thanh toán: Nhận hàng trả tiền (COD) hoặc Thanh toán chuyển khoản an toàn qua VNPAY.
- Nhận được thông báo rõ ràng về trạng thái đơn hàng và thời gian giao hàng dự kiến.

#### C. Quyền hạn & Chức năng chi tiết
1. **Tra cứu & Xem thông tin Dược phẩm:**
   - Tìm kiếm theo từ khóa, lọc theo nhóm bệnh lý/danh mục.
   - Xem chi tiết sản phẩm và các cảnh báo y tế (ví dụ: thuốc chỉ bán khi có đơn bác sĩ).
2. **Quản lý Giỏ hàng & Mua sắm:**
   - Thêm/sửa/xóa sản phẩm trong giỏ hàng (`/cart`).
   - Chọn quy cách đơn vị mua (Hộp, Vỉ, Viên).
   - Hệ thống tự động kiểm tra tồn kho khả dụng để ngăn chặn đặt vượt quá số lượng nhà thuốc đang có.
3. **Thanh toán & Đặt hàng (`/orders`):**
   - Nhập thông tin người nhận, địa chỉ giao hàng và số điện thoại.
   - Chọn phương thức thanh toán: COD hoặc VNPAY Sandbox.
   - Xác nhận đặt hàng $\rightarrow$ Đơn hàng được tạo ở trạng thái `CHO_XU_LY` và hàng được hệ thống tạm giữ chỗ ngay lập tức.
4. **Quản lý Hồ sơ & Lịch sử:**
   - Quản lý thông tin cá nhân, sổ địa chỉ nhận hàng (`/profile`).
   - Theo dõi trạng thái đơn hàng (`/orders?action=detail`): Chờ xử lý $\rightarrow$ Đã xác nhận $\rightarrow$ Đang chuẩn bị $\rightarrow$ Sẵn sàng $\rightarrow$ Đang giao $\rightarrow$ Hoàn tất.
   - Được quyền chủ động Hủy đơn hàng (`cancelOrder`) khi đơn vẫn đang ở trạng thái chờ xử lý (áp dụng cho đơn COD).

---

### 3.5. Các Tác nhân & Hệ thống Bên ngoài (External Actors & Systems)

1. **Nhà cung cấp Dược phẩm (Suppliers):**
   - Nhận đơn đặt hàng PO từ nhà thuốc thông qua email hoặc hệ thống điện tử.
   - Cung cấp thuốc đúng số lô, ngày sản xuất, hạn sử dụng và kèm theo hóa đơn tài chính hợp lệ.
2. **Cổng Thanh toán Trực tuyến (VNPAY Gateway):**
   - Tiếp nhận yêu cầu thanh toán chuyển tiếp từ PharmaFlow, cung cấp giao diện an toàn để khách hàng thanh toán qua Mobile Banking, QR Code hoặc thẻ ATM/Quốc tế.
   - Trả kết quả mã giao dịch và mã phản hồi (`vnp_ResponseCode = '00'`) để PharmaFlow xác nhận trạng thái thanh toán thành công.
3. **Cơ quan Quản lý Y tế & Đoàn Thanh tra GPP:**
   - Thanh tra, kiểm tra định kỳ tính pháp lý của nhà thuốc thông qua các hồ sơ xuất nhập tồn, biên lai GPP và nhật ký kiểm kê được lưu trữ vĩnh viễn trên hệ thống.

---

## 4. MA TRẬN PHÂN QUYỀN & TÍNH NĂNG (FEATURE-ROLE MATRIX)

Bảng đối chiếu quyền hạn chi tiết giữa các vai trò trong hệ thống PharmaFlow:

| Nhóm Phân hệ | Chức năng chi tiết | Khách hàng<br/>`KHACH_HANG` | Nhân viên Quầy<br/>`NHAN_VIEN` | Giao hàng<br/>`NHAN_VIEN_GIAO_HANG` | Chủ Nhà thuốc<br/>`CHU_QUAN_QUAN_TRI` |
|:---|:---|:---:|:---:|:---:|:---:|
| **Xác thực & Tài khoản** | Đăng ký tài khoản trực tuyến | ✅ | ❌ | ❌ | ❌ |
| | Đăng nhập / Đăng xuất hệ thống | ✅ | ✅ | ✅ | ✅ |
| | Quản lý thông tin cá nhân & Đổi mật khẩu | ✅ | ✅ | ✅ | ✅ |
| | Quản lý, kích hoạt, khóa tài khoản nhân viên | ❌ | ❌ | ❌ | ✅ |
| **Cửa hàng Trực tuyến** | Tra cứu danh mục, xem chi tiết thuốc | ✅ | ✅ | ✅ | ✅ |
| | Thêm giỏ hàng, cập nhật số lượng | ✅ | ❌ | ❌ | ❌ |
| | Đặt hàng online (COD / VNPAY) | ✅ | ❌ | ❌ | ❌ |
| | Theo dõi tiến độ đơn hàng cá nhân | ✅ | ❌ | ❌ | ❌ |
| | Khách tự hủy đơn hàng chưa xử lý | ✅ | ❌ | ❌ | ❌ |
| **Bán lẻ tại Quầy (POS)** | Mở ca làm việc, kiểm tra quầy | ❌ | ✅ | ❌ | ✅ *(Giám sát)* |
| | Quét barcode, tìm kiếm thuốc quầy | ❌ | ✅ | ❌ | ❌ |
| | Thẩm định & Xác nhận Đơn thuốc kê đơn Rx | ❌ | ✅ | ❌ | ❌ |
| | Hoàn tất bán lẻ & In hóa đơn GPP | ❌ | ✅ | ❌ | ❌ |
| | Xem lịch sử các hóa đơn bán tại quầy | ❌ | ✅ | ❌ | ✅ |
| | Chỉnh sửa đơn giá niêm yết khi bán | ❌ | ⛔ *(Bị khóa)* | ❌ | ⛔ *(Bị khóa)* |
| **Xử lý Đơn Online** | Xem danh sách đơn hàng online cần xử lý | ❌ | ✅ | ❌ | ✅ *(Xem tổng quan)* |
| | Xác nhận, chuẩn bị, nhặt hàng theo lô FEFO | ❌ | ✅ | ❌ | ❌ |
| | Từ chối đơn và giải phóng hàng giữ chỗ | ❌ | ✅ | ❌ | ❌ |
| **Giao hàng (Delivery)** | Xem danh sách hàng đợi giao hàng | ❌ | ❌ | ✅ | ❌ |
| | Nhận đơn & Bắt đầu giao (Trừ kho thực tế) | ❌ | ❌ | ✅ | ❌ |
| | Xác nhận giao hàng hoàn tất | ❌ | ❌ | ✅ | ❌ |
| **Quản trị Kho Dược** | Xem danh sách tồn kho & Hạn dùng theo Lô | ❌ | ✅ | ❌ | ✅ |
| | Tiếp nhận hàng mới từ NCC (Goods Receipt) | ❌ | ✅ | ❌ | ✅ |
| | Khóa / Mở khóa lô thuốc khẩn cấp (Block/Unblock) | ❌ | ❌ | ❌ | ✅ |
| | Lập phiếu điều chỉnh kho hao hụt đột xuất | ❌ | ✅ *(Đề xuất)* | ❌ | ✅ *(Phê duyệt)* |
| | Thực hiện kiểm kê kho định kỳ (Stocktake) | ❌ | ✅ *(Đếm kho)* | ❌ | ✅ *(Chốt cân đối)* |
| | Cấu hình ngưỡng cảnh báo kho | ❌ | ❌ | ❌ | ✅ |
| | Xem lịch sử biến động kho (`Audit Trail`) | ❌ | ❌ | ❌ | ✅ |
| **Mua hàng & Báo cáo** | Quản lý Đơn đặt hàng NCC (Purchase Orders) | ❌ | ❌ | ❌ | ✅ |
| | Xem Dashboard doanh thu & Cảnh báo nhanh | ❌ | ❌ | ❌ | ✅ |
| | Báo cáo Doanh thu, Giá vốn (COGS) & Lợi nhuận | ❌ | ❌ | ❌ | ✅ |
| | Quản lý danh mục Sản phẩm, Loại thuốc, NCC | ❌ | ❌ | ❌ | ✅ |

*Ghi chú ký hiệu:*  
- ✅: Có toàn quyền thao tác chức năng.  
- ❌: Không có quyền truy cập (Hệ thống tự động chặn và chuyển hướng HTTP 403 Forbidden).  
- ⛔: Bị hệ thống khóa cứng theo Business Rule để chống gian lận.  

---

## 5. TÓM TẮT 7 LUỒNG NGHIỆP VỤ CỐT LÕI (CORE BUSINESS FLOWS ALIGNMENT)

Dự án PharmaFlow được vận hành xoay quanh **7 luồng nghiệp vụ chuẩn hóa (từ SWL 2.1 đến SWL 2.7)**, tạo thành một chu trình khép kín:

```
  ┌────────────────────────────────────────────────────────────────────────┐
  │                   CHU TRÌNH 7 LUỒNG NGHIỆP VỤ CHÍNH                    │
  └────────────────────────────────────────────────────────────────────────┘
     SWL 2.4 (Nhập kho Lô) ───► SWL 2.5 (Kiểm soát Lô) ───► SWL 2.6 (Điều chỉnh)
            │                                                      │
            ▼                                                      ▼
     SWL 2.3 (Bán lẻ POS)                                   SWL 2.7 (Kiểm kê)
            ▲
            │ (Dùng chung kho FEFO)
            ▼
     SWL 2.1 (Đặt hàng Online) ───► SWL 2.2 (Fulfillment & Giao hàng)
```

1. **SWL 2.1 — Đặt hàng Trực tuyến & Thanh toán (Online Shopping & Checkout):**  
   Khách hàng chọn mua thuốc trên web, hệ thống kiểm tra tính khả dụng, thực hiện giữ chỗ tồn kho tạm thời (`reserved_quantity`), hỗ trợ thanh toán COD hoặc qua VNPAY an toàn.
2. **SWL 2.2 — Xử lý Đơn hàng Trực tuyến & Giao hàng (Process & Dispatch Online Orders):**  
   Dược sĩ quầy tiếp nhận đơn, chuẩn bị nhặt thuốc theo đúng số lô FEFO được gợi ý, đóng gói và bàn giao Shipper đưa thuốc đến tay người bệnh an toàn.
3. **SWL 2.3 — Bán lẻ tại Quầy POS & Kiểm soát Đơn thuốc Rx (POS Sales & Prescription Verification):**  
   Quét mã vạch siêu tốc tại quầy, kiểm tra điều kiện bán, bắt buộc nhập thông tin đơn thuốc của bác sĩ với thuốc kê đơn, khóa quyền sửa giá của thu ngân và in hóa đơn chuẩn GPP chứa Số lô & HSD.
4. **SWL 2.4 — Tiếp nhận Hàng & Nhập kho theo Lô (Stock Receiving & Batch Inwarding):**  
   Kiểm nhận hàng từ nhà cung cấp, kiểm tra hạn dùng tối thiểu $\ge 180$ ngày (`BR10`), quy đổi về đơn vị cơ sở nhỏ nhất (`BR23`) và tạo bản ghi lô mới trong kho.
5. **SWL 2.5 — Quản lý Trạng thái Lô Thuốc (Manage Batch Status — Block / Unblock):**  
   Công cụ giúp Chủ nhà thuốc khóa khẩn cấp các lô thuốc có nghi ngờ chất lượng hoặc có lệnh thu hồi từ Cục Quản lý Dược, lập tức cô lập khỏi quầy bán và web online.
6. **SWL 2.6 — Điều chỉnh Tồn kho Đột xuất (Inventory Adjustment):**  
   Xử lý bù trừ hao hụt khi thuốc bị rơi vỡ, ẩm mốc, rách bao bì hoặc dùng làm mẫu thử; bắt buộc giải trình lý do và kiểm soát không để tồn âm (`BR16`).
7. **SWL 2.7 — Kiểm kê & Cân đối Kho Định kỳ (Stocktake & Reconciliation):**  
   Quy trình kiểm kê GPP định kỳ hàng tháng; tự động chụp ảnh snapshot tồn kho sổ sách, đối chiếu số đếm thực tế, làm nổi bật chênh lệch và tự động sinh bút toán cân đối kho chuẩn xác.

---

## 6. KẾT LUẬN

Tài liệu **01_Project_Overview** này xác lập nền tảng chuẩn mực về mặt nghiệp vụ, phạm vi kiến trúc và ranh giới quyền hạn người dùng cho toàn bộ hệ thống **PharmaFlow**. 

Mọi thiết kế chi tiết tiếp theo (Use Case Specification, Database Schema, Screen Flow, Test Cases và Source Code Implementation) bắt buộc phải bám sát các mục tiêu và nguyên tắc đã được chuẩn hóa tại tài liệu này, nhằm bảo đảm dự án được chuyển giao với chất lượng cao nhất, đáp ứng đầy đủ tiêu chuẩn y tế GPP và tối đa hóa hiệu quả vận hành thực tế cho nhà thuốc tư nhân.
