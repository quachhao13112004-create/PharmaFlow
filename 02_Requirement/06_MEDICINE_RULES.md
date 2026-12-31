# QUY TẮC NGHIỆP VỤ QUẢN LÝ DANH MỤC THUỐC (MEDICINE BUSINESS RULES SPECIFICATION)
## DỰ ÁN: PHARMAFLOW – HỆ THỐNG QUẢN LÝ NHÀ THUỐC TƯ NHÂN (PHARMA FLOW MANAGEMENT SYSTEM)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-DOC-007` |
| **Tên tài liệu** | `07_MEDICINE_RULES.md` |
| **Tiêu đề** | Quy tắc Nghiệp vụ Quản lý Danh mục Thuốc (Medicine Master Rules) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân (`FA26_ISP392_IS2005_G3`) |
| **Cấp độ tài liệu** | Cấp 3 (Requirement & Domain Business Rules per `04_DOCUMENT_RULES.md`) |
| **Phiên bản** | v1.0 |
| **Ngày ban hành** | 31/10/2026 |
| **Tác giả** | Senior Business Analyst, Pharmacy Domain Analyst & Software Architect |
| **Trạng thái tài liệu** | `APPROVED BY ARCHITECT` / Chờ nghiệm thu Hội đồng |
| **Tài liệu tham chiếu căn cứ** | - [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md)<br>- [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md)<br>- [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md)<br>- [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)<br>- [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md)<br>- [`01_Planning/01_Project_Overview.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_Project_Overview.md)<br>- [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md)<br>- [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md)<br>- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md)<br>- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md)<br>- [`02_Requirement/05_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md)<br>- [`02_Requirement/06_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_USER_STORIES.md)<br>- [`02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md)<br>- [`05_Development/Pharma_Flow-main/`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/) (Mã nguồn thực tế: `Product.java`, `ProductType.java`, `ProductDAO.java`, `ProductServlet.java`, `AdminServlet.java`, `PosDAO.java`, `CartServlet.java`, `db_vi_full.sql`) |

---

## 2. MỤC ĐÍCH & PHẠM VI (PURPOSE & SCOPE)

### 2.1. Mục đích tài liệu (Purpose)
Tài liệu này chuẩn hóa toàn bộ các quy tắc nghiệp vụ (Business Rules) chi phối việc quản lý danh mục dữ liệu gốc thuốc và dược phẩm (Medicine Master Data) trong hệ thống PharmaFlow. Tài liệu làm căn cứ kỹ thuật bắt buộc để:
1. Đảm bảo tính pháp lý ngành dược theo quy định của Bộ Y tế Việt Nam (Luật Dược 2016, Thông tư 07/2017/TT-BYT về Danh mục thuốc không kê đơn, Thông tư 52/2017/TT-BYT về kê đơn thuốc, Nghị định 54/2017/NĐ-CP và Thông tư 02/2018/TT-BYT về chuẩn Thực hành tốt cơ sở bán lẻ thuốc - GPP).
2. Quy định chặt chẽ cấu trúc thông tin, định danh thuốc, phân loại dược lý, đơn vị tính, quy cách bán lẻ, cơ chế kiểm soát trùng lặp và tính toàn vẹn dữ liệu.
3. Ràng buộc quan hệ giữa danh mục thuốc với các phân hệ phụ thuộc: Quản lý Lô & Hạn dùng (`inventory_batches`), Quản lý Nhập hàng (`goods_receipts`), Quản lý Bán lẻ Quầy (`sale_transactions` / POS) và Thương mại điện tử (`online_orders` / Cart).
4. Thiết lập chuẩn đối soát kiểm thử tự động, kiểm toán thay đổi dữ liệu và ngăn ngừa lỗi sai sót dữ liệu gốc gây thất thoát tài chính hoặc rủi ro an toàn người bệnh.

### 2.2. Phạm vi áp dụng (Scope)
- **Trong phạm vi (In-Scope):**
  - Quản lý dữ liệu gốc thuốc (`products` table): Khai báo, chỉnh sửa, vô hiệu hóa (ngừng kinh doanh), kích hoạt lại, tìm kiếm và phân trang.
  - Phân loại pháp lý dược phẩm: Không kê đơn (`KHONG_KE_DON` - OTC), Kê đơn (`KE_DON` - Rx), Thuốc kiểm soát đặc biệt/hạn chế (`HAN_CHE`).
  - Định danh sản phẩm: Khóa chính `product_id`, mã quản lý nội bộ `sku`, mã vạch thương mại `barcode`, số đăng ký lưu hành `registration_number`.
  - Quản lý giá niêm yết bán lẻ (`selling_price`) và đơn vị tính bán lẻ cơ bản (`selling_unit`).
  - Phân quyền thao tác danh mục thuốc theo 4 vai trò chính thức (`CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`).
- **Ngoài phạm vi (Out-of-Scope) & Phân ranh giới với các tài liệu quy tắc khác:**
  - *Không trùng lặp chi tiết quản lý số lô, ngày hết hạn, kiểm định nhập kho*: Quy định chi tiết tại `BATCH_EXPIRY_RULES.md` và `PURCHASE_RULES.md`.
  - *Không trùng lặp chi tiết thuật toán trừ kho FEFO, khóa tồn, kiểm kê*: Quy định chi tiết tại `INVENTORY_RULES.md`.
  - *Không trùng lặp chi tiết luồng thanh toán POS, in biên lai, giao ca tiền mặt*: Quy định chi tiết tại `SALES_RULES.md`.
  - *Không trùng lặp chính sách đổi trả, chiết khấu khuyến mãi theo chiến dịch*: Quy định chi tiết tại `PRICING_DISCOUNT_RULES.md`.

---

## 3. THUẬT NGỮ & ĐỊNH NGHĨA (TERMINOLOGY)

| Thuật ngữ / Viết tắt | Tên tiếng Anh | Định nghĩa & Ngữ cảnh trong PharmaFlow |
| :--- | :--- | :--- |
| **Dược phẩm / Thuốc** | Medicine / Drug / Product | Bản ghi sản phẩm y tế được quản lý trong bảng `products`, định danh độc nhất bằng `product_id` và `sku`. |
| **Dữ liệu gốc** | Master Data | Thông tin tĩnh và bán tĩnh về thuốc (tên, hoạt chất, hàm lượng, SĐK, quy cách, giá niêm yết), không thay đổi liên tục theo từng giao dịch xuất nhập. |
| **SKU** | Stock Keeping Unit | Mã định danh quản lý nội bộ duy nhất của thuốc trong hệ thống nhà thuốc (ví dụ: `PARA500`, `AMOX500`), không chứa dấu tiếng Việt, không khoảng trắng. |
| **Barcode** | Barcode / EAN-13 | Mã vạch quang học theo chuẩn thương mại in trên bao bì hộp thuốc, quét qua đầu đọc mã vạch tại quầy POS để nhận diện tức thời. |
| **Số Đăng Ký (SĐK)** | Registration Number | Số đăng ký lưu hành thuốc do Cục Quản lý Dược (Bộ Y tế) cấp phép tại Việt Nam (ví dụ: `VD-21503-14`, `VN-18234-14`). |
| **OTC** | Over-The-Counter (`KHONG_KE_DON`) | Thuốc không kê đơn theo Thông tư 07/2017/TT-BYT. Được phép bán tự do tại quầy và được phép đặt mua trực tuyến nếu thỏa mãn điều kiện tồn kho. |
| **Rx** | Prescription Drug (`KE_DON`) | Thuốc kê đơn theo quy định Bộ Y tế. Bắt buộc phải có đơn thuốc hợp lệ từ bác sĩ khi mua tại quầy POS. Cấm tuyệt đối bán online. |
| **Thuốc Hạn chế** | Restricted Drug (`HAN_CHE`) | Thuốc thuộc diện kiểm soát đặc biệt (gây nghiện, hướng thần, tiền chất, thuốc phóng xạ, thuốc độc). Cấm bán online và từ chối bán tại quầy POS thông thường. |
| **Đơn vị bán lẻ** | Selling Unit / Base Unit | Đơn vị đóng gói cơ bản nhất được niêm yết giá bán và trừ kho trong hệ thống (ví dụ: Hộp, Chai, Vỉ, Viên, Tuýp). |
| **Soft Delete** | Vô hiệu hóa / Ngừng kinh doanh | Trạng thái chuyển đổi `status = 'NGUNG_HOAT_DONG'`, ẩn thuốc khỏi kênh bán nhưng bảo toàn 100% dữ liệu lịch sử giao dịch và kế toán. |
| **Tồn kho Khả dụng** | Available Quantity | Tổng tồn kho vật lý trừ tồn kho đang bị giữ chỗ bởi đơn online chưa xuất giao, chỉ tính trên các lô còn hạn và ở trạng thái hợp lệ. |

---

## 4. QUY TẮC DỮ LIỆU THUỐC (MEDICINE DATA RULES)

Bảng dữ liệu `products` trong CSDL MySQL quản lý toàn bộ thuộc tính của thuốc. Các trường dữ liệu tuân thủ quy tắc sau:

```mermaid
classDiagram
    class Product {
        +Long productId PK
        +Long categoryId FK
        +String productName
        +String sku UK
        +String barcode UK
        +String activeIngredient
        +String strength
        +String dosageForm
        +String manufacturer
        +String registrationNumber
        +String shortDescription
        +String indication
        +String usageInstruction
        +String warnings
        +String contraindications
        +ProductType productType
        +String sellingUnit
        +BigDecimal sellingPrice
        +Boolean onlineSaleAllowed
        +String status
        +Timestamp createdAt
        +Timestamp updatedAt
    }
    class Category {
        +Long categoryId PK
        +String categoryName UK
        +String status
    }
    class InventoryBatch {
        +Long batchId PK
        +Long productId FK
        +String batchNumber
        +Date expiryDate
        +Integer onHandQuantity
        +Integer reservedQuantity
        +String status
    }
    Product --> Category : belongs to
    Product "1" -- "*" InventoryBatch : has many batches
```

### 4.1. Ma trận Đặc tả Trường dữ liệu Thuốc

| Tên trường (DB Column) | Kiểu dữ liệu & Ràng buộc | Bắt buộc (Req) | Giới hạn độ dài / Miền giá trị | Mục đích nghiệp vụ & Ghi chú |
| :--- | :--- | :---: | :--- | :--- |
| `product_id` | `BIGINT AUTO_INCREMENT` | **Có** | Khóa chính tự tăng | Định danh nội bộ hệ sinh thái phần mềm PharmaFlow. |
| `category_id` | `BIGINT`, FK `categories` | **Có** | Tham chiếu danh mục hợp lệ | Nhóm tác dụng dược lý/điều trị (phải ở trạng thái `HOAT_DONG`). |
| `product_name` | `VARCHAR(200)` | **Có** | 1 – 200 ký tự | Tên thương mại chính thức của thuốc hoặc biệt dược. |
| `sku` | `VARCHAR(100)`, `UNIQUE` | **Có** | 1 – 100 ký tự (A-Z, 0-9, `_`, `-`) | Mã nội bộ duy nhất dùng trong quản lý kho, nhập hàng và kế toán. |
| `barcode` | `VARCHAR(100)`, `UNIQUE` | Không | Tối đa 100 ký tự | Mã vạch chuẩn thương mại (GS1 / EAN-13 / Code-128) để quét POS. |
| `active_ingredient` | `VARCHAR(255)` | Không | Tối đa 255 ký tự | Tên hoạt chất chính theo Dược thư Quốc gia (ví dụ: *Paracetamol*). |
| `strength` | `VARCHAR(100)` | Không | Tối đa 100 ký tự | Hàm lượng hoặc nồng độ (ví dụ: *500mg*, *10mg/5ml*, *2%*). |
| `dosage_form` | `VARCHAR(100)` | Không | Tối đa 100 ký tự | Dạng bào chế (ví dụ: *Viên nén*, *Viên nang*, *Siro*, *Hỗn dịch*). |
| `manufacturer` | `VARCHAR(200)` | Không | Tối đa 200 ký tự | Tên công ty hoặc hãng sản xuất dược phẩm. |
| `registration_number`| `VARCHAR(100)` | Không | Tối đa 100 ký tự | Số đăng ký lưu hành do Cục Quản lý Dược cấp (ví dụ: *VD-21503-14*). |
| `short_description` | `VARCHAR(500)` | Không | Tối đa 500 ký tự | Mô tả tóm tắt hiển thị dưới tiêu đề thuốc trên Storefront. |
| `indication` | `TEXT` | Không | Không giới hạn ký tự | Chỉ định điều trị bệnh học. |
| `usage_instruction` | `TEXT` | Không | Không giới hạn ký tự | Hướng dẫn liều dùng, đường dùng và cách thức sử dụng. |
| `warnings` | `TEXT` | Không | Không giới hạn ký tự | Cảnh báo tác dụng phụ, thận trọng khi lái xe/vận hành máy móc. |
| `contraindications` | `TEXT` | Không | Không giới hạn ký tự | Chống chỉ định y tế (phụ nữ mang thai, suy gan thận, mẫn cảm). |
| `product_type` | `ENUM(...)` | **Có** | `KHONG_KE_DON`, `KE_DON`, `HAN_CHE` | Phân loại pháp lý bắt buộc theo quy định ngành Y tế. |
| `selling_unit` | `VARCHAR(100)` | **Có** | 1 – 100 ký tự | Đơn vị đóng gói bán lẻ cơ bản (Hộp, Chai, Vỉ, Viên, Gói, Tuýp). |
| `selling_price` | `DECIMAL(15,2)` | **Có** | $\ge 0$, đơn vị VNĐ | Giá niêm yết bán lẻ cho một đơn vị `selling_unit`. |
| `online_sale_allowed`| `TINYINT(1)` | **Có** | `0` (False) hoặc `1` (True) | Cờ cho phép giao dịch qua giỏ hàng online (bắt buộc `0` với Rx). |
| `status` | `ENUM(...)` | **Có** | `HOAT_DONG`, `NGUNG_HOAT_DONG` | Trạng thái vòng đời sản phẩm (mặc định: `HOAT_DONG`). |
| `created_at` | `DATETIME` | **Có** | `DEFAULT CURRENT_TIMESTAMP` | Thời điểm tạo bản ghi lần đầu. |
| `updated_at` | `DATETIME` | **Có** | `ON UPDATE CURRENT_TIMESTAMP` | Thời điểm cập nhật dữ liệu gần nhất. |

---

## 5. ĐỊNH DANH THUỐC (MEDICINE IDENTIFICATION)

Mỗi mặt hàng thuốc trong PharmaFlow được định danh qua 4 lớp khóa phân tầng nhằm đáp ứng đồng thời yêu cầu quản trị hệ thống, vận hành quầy và tính pháp lý:

```mermaid
flowchart TD
    subgraph "Lớp Định danh Dược phẩm"
        PK["product_id (BigInt)<br>Khóa kỹ thuật hệ thống nội bộ"]
        SKU["sku (Varchar-100)<br>Mã quản lý kho & Kế toán duy nhất"]
        BARCODE["barcode (Varchar-100)<br>Mã vạch quang học quét tại POS"]
        REG["registration_number (Varchar-100)<br>Số đăng ký lưu hành Cục Quản lý Dược"]
    end
    PK -->|Khóa ngoại 1-N| Batches["inventory_batches (Lô kho)"]
    PK -->|Khóa ngoại 1-N| Sales["sale_items (Chi tiết hóa đơn POS)"]
    PK -->|Khóa ngoại 1-N| Orders["online_order_items (Đơn hàng online)"]
    SKU -->|Nhận diện nghiệp vụ| Staff["Nhân viên kho / Quầy nhận diện nhanh"]
    BARCODE -->|Quét quang học| BarcodeScanner["Đầu đọc mã vạch POS / Tìm kiếm nhanh"]
    REG -->|Pháp lý Y tế| Compliance["Thanh tra Sở Y tế / Báo cáo Cổng Dược"]
```

1. **Khóa Định danh Hệ thống (`product_id`):** 
   - Số nguyên 64-bit tự tăng, bất biến tuyệt đối.
   - Sử dụng cho toàn bộ quan hệ khóa ngoại (Foreign Keys) trong CSDL: `inventory_batches`, `goods_receipt_items`, `purchase_order_items`, `sale_items`, `online_order_items`, `cart_items`.
2. **Khóa Quản lý Kho Dược (`sku`):**
   - Định danh thương mại nội bộ duy nhất trên toàn hệ thống (`UNIQUE KEY uq_product_sku`).
   - Viết hoa toàn bộ, không dấu, không dấu cách (ví dụ: `PARA500`, `AMOX500`, `CEFU500`, `BEPAMIN500`).
   - Được ánh xạ trực tiếp đến hình ảnh mẫu sản phẩm chuẩn (`/images/products/{sku}.webp` hoặc `.jpg`).
3. **Mã Vạch Thương phẩm (`barcode`):**
   - Đọc trực tiếp từ mã vạch của nhà sản xuất (chuẩn EAN-13, GS1 hoặc Code 128).
   - Duy nhất nếu có giá trị (`UNIQUE KEY uq_product_barcode`). Cho phép mang giá trị `NULL` trong trường hợp thuốc sản xuất chưa có barcode thương mại hoặc thuốc pha chế tại chỗ.
   - Đầu vào quan trọng nhất của màn hình bán lẻ POS (`PosServlet`) giúp nhân viên quầy quét nhanh mã sản phẩm trong thời gian dưới 1 giây.
4. **Số Đăng ký Lưu hành Quốc gia (`registration_number`):**
   - Mã số do Cục Quản lý Dược Việt Nam cấp cho phép lưu hành thuốc trên toàn quốc.
   - Không bắt buộc `UNIQUE` trong CSDL do cùng một Số đăng ký có thể được đăng ký theo nhiều quy cách đóng gói (SKU) khác nhau (ví dụ: dạng hộp 10 vỉ và dạng lọ 100 viên).

---

## 6. QUY TẮC PHÂN LOẠI DƯỢC PHẨM (CLASSIFICATION RULES)

PharmaFlow phân loại dược phẩm theo 2 chiều độc lập: **Phân loại Pháp lý** (Legal Type) và **Phân loại Danh mục Điều trị** (Therapeutic Category).

### 6.1. Phân loại Pháp lý Dược phẩm (`product_type`)
Tuân thủ nghiêm ngặt Luật Dược 2016 và các thông tư hướng dẫn của Bộ Y tế, hệ thống chia thuốc thành 3 nhóm trạng thái:

```mermaid
graph TD
    Type["Phân loại Pháp lý (product_type)"] --> OTC["KHONG_KE_DON (Thuốc OTC)<br>Thông tư 07/2017/TT-BYT"]
    Type --> Rx["KE_DON (Thuốc kê đơn Rx)<br>Thông tư 52/2017/TT-BYT"]
    Type --> Restricted["HAN_CHE (Kiểm soát đặc biệt)<br>Nghị định 54/2017/NĐ-CP"]

    OTC -->|POS Quầy| BuyPOS1["Bán tự do, không cần đơn thuốc"]
    OTC -->|Online| BuyOnline1["Cho phép bán online nếu online_sale_allowed=1"]

    Rx -->|POS Quầy| BuyPOS2["Bắt buộc Dược sĩ tích kiểm tra đơn thuốc<br>Ghi nhận Bác sĩ + Cơ sở y tế vào prescriptions"]
    Rx -->|Online| BlockOnline1["CẤM BÁN ONLINE TUYỆT ĐỐI (err=rx)<br>Chỉ xem thông tin tra cứu"]

    Restricted -->|POS Quầy| BlockPOS["TỪ CHỐI BÁN TẠI POS THƯỜNG (RESTRICTED_NOT_ALLOWED)<br>Đòi hỏi quy trình sổ sách độc lập"]
    Restricted -->|Online| BlockOnline2["CẤM BÁN ONLINE TUYỆT ĐỐI (err=restricted)"]
```

1. **Nhóm Thuốc Không Kê Đơn (`KHONG_KE_DON` - OTC):**
   - Thuốc nằm trong danh mục do Bộ Y tế ban hành có độ an toàn cao, người bệnh có thể tự điều trị theo hướng dẫn.
   - **Kênh Quầy (POS):** Bán tự do, nhân viên tư vấn liều dùng, không yêu cầu xuất trình đơn thuốc.
   - **Kênh Online:** Được phép đặt hàng qua Website nếu cấu hình `online_sale_allowed = 1` và có tồn kho khả dụng (`available_quantity > 0`).
2. **Nhóm Thuốc Kê Đơn (`KE_DON` - Rx):**
   - Thuốc chỉ được sử dụng khi có chỉ định của người kê đơn hợp pháp (Bác sĩ/Y sĩ) theo Thông tư 52/2017/TT-BYT.
   - **Kênh Quầy (POS):** Bắt buộc người bán phải tích chọn xác nhận đã kiểm tra đơn thuốc hợp lệ (`prescriptionChecked = true`), nhập họ tên Bác sĩ (`prescriber`) và tên Bệnh viện/Phòng khám (`healthcareFacility`). Hệ thống tự động tạo một bản ghi kiểm toán trong bảng `prescriptions` liên kết với hóa đơn bán lẻ (`sale_transactions.prescription_id`).
   - **Kênh Online:** **NGHIÊM CẤM BÁN TRỰC TUYẾN**. Cờ `online_sale_allowed` mặc định là `0`. Nếu người dùng cố tình gửi request thêm vào giỏ hàng (`CartServlet`), hệ thống lập tức chặn lại và chuyển hướng kèm mã lỗi `err=rx`. Thuốc Rx trên Website chỉ phục vụ mục đích tra cứu thông tin chỉ định và hoạt chất.
3. **Nhóm Thuốc Kiểm soát Đặc biệt / Hạn chế (`HAN_CHE`):**
   - Bao gồm thuốc gây nghiện, thuốc hướng thần, tiền chất dùng làm thuốc, thuốc dạng phối hợp có chứa dược chất gây nghiện/hướng thần/tiền chất, thuốc phóng xạ, thuốc độc và thuốc trong danh mục bị cấm sử dụng trong một số lĩnh vực (Nghị định 54/2017/NĐ-CP).
   - **Kênh Quầy (POS):** Hệ thống từ chối bán trực tiếp qua giao diện POS thông thường (`PosDAO.completeSale` trả về mã lỗi `RESTRICTED_NOT_ALLOWED`), vì nhóm thuốc này yêu cầu quy trình đối soát chứng minh nhân dân/CCCD người mua, sổ theo dõi xuất nhập thuốc gây nghiện và phê duyệt riêng của Dược sĩ phụ trách chuyên môn.
   - **Kênh Online:** **NGHIÊM CẤM BÁN TRỰC TUYẾN** (`err=restricted`).

### 6.2. Phân loại theo Danh mục Điều trị (`category_id`)
- Mỗi thuốc bắt buộc phải thuộc về đúng 1 Danh mục cha (`categories`).
- Danh mục cha phải đang ở trạng thái `HOAT_DONG`. Nếu một danh mục bị vô hiệu hóa (`status = 'NGUNG_HOAT_DONG'`), hệ thống không cho phép gán thuốc mới vào danh mục này.
- Các danh mục tiêu chuẩn đã xác minh trong hệ thống:
  1. *Giảm đau và hạ sốt*
  2. *Cảm lạnh và cúm*
  3. *Tiêu hóa*
  4. *Vitamin và thực phẩm bổ sung*
  5. *Kháng sinh* (thường là thuốc Rx)
  6. *Dị ứng*
  7. *Da liễu*

---

## 7. QUY TẮC ĐƠN VỊ TÍNH & ĐÓNG GÓI (UNIT & PACKAGING RULES)

```mermaid
flowchart LR
    Master["Khai báo Dược phẩm (Product Master)"] --> BaseUnit["Đơn vị bán lẻ cơ bản (selling_unit)<br>Hộp, Chai, Vỉ, Viên, Tuýp"]
    BaseUnit --> Inventory["Quản lý tồn kho theo Base Unit<br>inventory_batches.on_hand_quantity"]
    BaseUnit --> Price["Niêm yết giá bán theo Base Unit<br>products.selling_price"]
    BaseUnit --> POS["Bán lẻ quầy POS theo Base Unit<br>sale_items.quantity"]
    BaseUnit --> Online["Đặt mua Online theo Base Unit<br>cart_items.quantity"]
```

### 7.1. Nguyên tắc Đơn vị Tính Cơ bản (Base Selling Unit)
1. **Đơn vị Tính Cố định:** Mỗi bản ghi thuốc trong bảng `products` có duy nhất một đơn vị tính bán lẻ cơ bản được khai báo tại cột `selling_unit` (ví dụ: `Hộp`, `Chai`, `Vỉ`, `Viên`, `Tuýp`, `Gói`).
2. **Đồng nhất với Tồn kho Vật lý:** Toàn bộ số lượng tồn kho trong các bảng giao dịch (`inventory_batches.on_hand_quantity`, `reserved_quantity`, `goods_receipt_items.quantity`, `sale_items.quantity`, `cart_items.quantity`, `stocktake_items.actual_quantity`) đều được tính toán và lưu trữ bằng số nguyên dương dựa trên chính đơn vị `selling_unit` này.
3. **Giá bán Niêm yết Đồng bộ:** Giá bán lẻ niêm yết (`selling_price`) là giá tiền tính trên đúng 1 đơn vị `selling_unit`. Hệ thống không cho phép khai báo giá theo đơn vị này nhưng xuất kho theo đơn vị khác nếu chưa có bảng quy đổi.

### 7.2. Xử lý Quy cách Đóng gói Khác nhau (Packaging Variants)
- Trong phiên bản v1.0, nếu cùng một hoạt chất và hàm lượng nhưng được bán theo các quy cách đóng gói thương mại khác nhau (ví dụ: *Panadol Extra dạng Hộp 15 vỉ x 12 viên* và *Panadol Extra dạng Vỉ lẻ 12 viên*):
  - Nhà thuốc khai báo thành **hai bản ghi thuốc riêng biệt** với hai mã SKU riêng (ví dụ: `PANADOL-HOP` với đơn vị là `Hộp` và `PANADOL-VI` với đơn vị là `Vỉ`).
  - Mỗi bản ghi có đơn giá niêm yết (`selling_price`), mã vạch (`barcode`) và theo dõi số lô tồn kho hoàn toàn độc lập.
- **Cơ chế Quy đổi Đơn vị Đa tầng Cắt liều (Multi-tier Unit Conversion):** Được xếp loại là tính năng `PARTIALLY IMPLEMENTED` / `PENDING CONFIRMATION` dành cho Phase 2 (xem chi tiết tại Quy tắc `BR-MED-023`).

---

## 8. VÒNG ĐỜI DANH MỤC THUỐC (MEDICINE LIFECYCLE)

Vòng đời của một bản ghi thuốc trong PharmaFlow được quản lý thông qua máy trạng thái (State Machine) với 2 trạng thái cốt lõi:

```mermaid
stateDiagram-v2
    [*] --> HOAT_DONG : Tạo mới thuốc (Chủ quán thực hiện)
    
    HOAT_DONG --> NGUNG_HOAT_DONG : Ngừng kinh doanh (Deactivate / Soft Delete)
    note right of NGUNG_HOAT_DONG
        - Ẩn khỏi Storefront
        - Chặn thêm vào giỏ hàng Online
        - Chặn tạo PO / Đơn mua mới
        - Chặn bán mới tại quầy POS
        - Bảo toàn 100% dữ liệu lịch sử đơn cũ
    end note

    NGUNG_HOAT_DONG --> HOAT_DONG : Kích hoạt lại (Reactivate)
    note left of HOAT_DONG
        - Hiển thị trở lại danh mục
        - Cho phép nhập hàng PO / GR
        - Cho phép bán quầy POS
        - Cho phép bán online (nếu OTC + cờ bật)
    end note
```

### 8.1. Trạng thái `HOAT_DONG` (Active / Đang kinh doanh)
- **Ý nghĩa:** Thuốc đang được phép lưu hành và kinh doanh tại nhà thuốc.
- **Hành vi hệ thống:**
  - Hiển thị trong danh sách thuốc quản trị Admin (`/admin?action=products`).
  - Cho phép chọn làm mặt hàng đặt trong đơn mua hàng Nhà cung cấp (`PurchaseOrder`).
  - Cho phép kiểm tra và nhập kho theo Lô & Hạn sử dụng (`GoodsReceipt`).
  - Cho phép tìm kiếm, quét mã vạch và bán lẻ tại quầy POS (`PosServlet`).
  - Hiển thị trên Storefront tra cứu và cho phép khách mua trực tuyến nếu `product_type = 'KHONG_KE_DON'` và `online_sale_allowed = 1`.

### 8.2. Trạng thái `NGUNG_HOAT_DONG` (Inactive / Ngừng kinh doanh / Soft-Deleted)
- **Ý nghĩa:** Thuốc bị ngừng kinh doanh, hết phân phối, nhà sản xuất đình chỉ lưu hành hoặc chủ nhà thuốc quyết định tạm ngưng bán.
- **Hành vi hệ thống:**
  - Bị ẩn hoàn toàn khỏi Storefront khách hàng (`ProductDAO.CATALOG_VISIBLE` chỉ hiển thị `p.status = 'HOAT_DONG'`).
  - Nếu khách hàng đã giữ sản phẩm trong giỏ từ trước, khi vào giỏ hàng hoặc bấm checkout, `CartServlet` lập tức chặn và báo lỗi `err=inactive`.
  - Không cho phép chọn để tạo Đơn mua hàng mới (`PurchaseOrder`).
  - Bị loại bỏ khỏi danh sách gợi ý bán nhanh tại quầy POS.
  - **Bảo toàn lịch sử:** Bản ghi trong bảng `products` không bao giờ bị xóa vật lý. Các hóa đơn cũ (`sale_transactions`), đơn mua cũ (`purchase_orders`), phiếu nhập cũ (`goods_receipts`) và lịch sử kiểm kê (`stocktakes`) vẫn liên kết toàn vẹn đến thông tin thuốc để phục vụ báo cáo tài chính và thanh tra Y tế.

---

## 9. QUY TẮC TẠO MỚI & CẬP NHẬT (CREATE & UPDATE RULES)

### 9.1. Quy tắc Tạo mới Thuốc (Create Medicine)
1. **Thẩm quyền:** Duy nhất vai trò `CHU_QUAN_QUAN_TRI` (Admin) mới có quyền truy cập form và gửi request tạo sản phẩm (`/admin?action=product-create`).
2. **Các trường bắt buộc:** Bắt buộc nhập đầy đủ: `productName`, `sku`, `categoryId`, `productType`, `sellingUnit`, `sellingPrice`.
3. **Kiểm tra tính duy nhất:**
   - Mã `sku` không được trùng với bất kỳ sản phẩm nào đã có trong hệ thống (`ProductDAO.existsBySku`).
   - Mã `barcode` (nếu người dùng có nhập) không được trùng với bất kỳ sản phẩm nào đã có (`ProductDAO.existsByBarcode`).
4. **Không nhập tồn kho ban đầu:** Trên form tạo thuốc, **tuyệt đối không có ô nhập số lượng tồn kho**! Số lượng tồn kho chỉ được sinh ra hợp lệ thông qua Phiếu nhập hàng (`GoodsReceipt`) có chỉ định Số lô (`batch_number`), Hạn sử dụng (`expiry_date`) và Giá vốn nhập (`cost_price`).

### 9.2. Quy tắc Cập nhật Thuốc (Update Medicine)
1. **Thẩm quyền:** Duy nhất vai trò `CHU_QUAN_QUAN_TRI` có quyền chỉnh sửa (`/admin?action=product-update`).
2. **Khóa trường bất biến:** `product_id` là khóa chính bất biến, không bao giờ được phép sửa đổi.
3. **Kiểm tra duy nhất loại trừ chính mình:** Khi cập nhật `sku` hoặc `barcode`, hệ thống thực hiện kiểm tra trùng lặp có loại trừ ID của chính sản phẩm đang sửa (`sku = ? AND product_id <> ?`).
4. **Hiệu lực của Giá bán mới:** Khi chủ quán thay đổi `selling_price`, giá bán mới có hiệu lực tức thì cho các lượt quét POS và lượt tạo đơn online phát sinh sau thời điểm lưu. Các đơn hàng, hóa đơn đã hoàn tất trong quá khứ giữ nguyên giá bán tại thời điểm chốt giao dịch.
5. **Chuyển đổi Phân loại sang Kê đơn / Hạn chế:** Nếu thuốc đang là `KHONG_KE_DON` và được chỉnh sửa thành `KE_DON` hoặc `HAN_CHE`, hệ thống bắt buộc tự động vô hiệu hóa cờ bán online (`online_sale_allowed = 0`).

---

## 10. QUY TẮC KIỂM THỰC & CHỐNG TRÙNG LẶP (VALIDATION & DUPLICATE RULES)

Mọi yêu cầu tạo mới hoặc cập nhật thuốc từ trình duyệt phải đi qua tầng kiểm thực máy chủ nghiêm ngặt tại `AdminServlet.validateProduct` trước khi ghi xuống CSDL:

```mermaid
flowchart TD
    Start["Gửi Form Dược phẩm (AdminServlet)"] --> CheckReq{"Kiểm tra Trường Bắt buộc<br>(Name, SKU, Cat, Unit, Price)"}
    CheckReq -- "Thiếu trường" --> ErrReq["Báo lỗi: Trường bắt buộc không được để trống"]
    CheckReq -- "Đầy đủ" --> CheckLen{"Kiểm tra Độ dài Ký tự<br>(Name<=200, SKU<=100, Barcode<=100...)"}
    
    CheckLen -- "Vượt quá" --> ErrLen["Báo lỗi: Vượt quá độ dài tối đa"]
    CheckLen -- "Hợp lệ" --> CheckSKU{"Kiểm tra Trùng SKU<br>existsBySku(sku, excludeId)"}
    
    CheckSKU -- "Đã tồn tại" --> ErrSKU["Báo lỗi: SKU đã tồn tại trong hệ thống"]
    CheckSKU -- "Chưa tồn tại" --> CheckBar{"Kiểm tra Trùng Barcode<br>existsByBarcode(barcode, excludeId)"}
    
    CheckBar -- "Đã tồn tại" --> ErrBar["Báo lỗi: Mã vạch đã tồn tại"]
    CheckBar -- "Chưa tồn tại / Trống" --> CheckPrice{"Kiểm tra Giá bán<br>sellingPrice >= 0"}
    
    CheckPrice -- "Giá âm / Lỗi số" --> ErrPrice["Báo lỗi: Giá bán phải lớn hơn hoặc bằng 0"]
    CheckPrice -- "Hợp lệ" --> Success["Ghi xuống CSDL MySQL (Insert / Update)"]
```

### 10.1. Bảng Quy chuẩn Kiểm thực Dữ liệu (Validation Matrix)

| Thuộc tính | Quy tắc kiểm thực chi tiết | Thông báo lỗi chuẩn | Mã lỗi hệ thống |
| :--- | :--- | :--- | :--- |
| `categoryId` | Không null, phải là số nguyên $> 0$, tồn tại trong bảng `categories` và có `status = 'HOAT_DONG'`. | *Vui lòng chọn danh mục hợp lệ.* | `ERR_VAL_CAT_INVALID` |
| `productName` | Không rỗng, cắt khoảng trắng đầu cuối (trim), độ dài từ 1 đến 200 ký tự. | *Tên sản phẩm không được để trống và tối đa 200 ký tự.* | `ERR_VAL_NAME_LEN` |
| `sku` | Không rỗng, cắt khoảng trắng, độ dài từ 1 đến 100 ký tự, không trùng trong CSDL. | *Mã SKU không được để trống và không được trùng lặp.* | `ERR_VAL_SKU_DUP` |
| `barcode` | Nếu có nhập: độ dài tối đa 100 ký tự, không trùng với sản phẩm khác trong CSDL. | *Mã vạch đã tồn tại trong hệ thống.* | `ERR_VAL_BARCODE_DUP`|
| `sellingUnit` | Không rỗng, cắt khoảng trắng, độ dài tối đa 100 ký tự. | *Đơn vị bán không được để trống.* | `ERR_VAL_UNIT_EMPTY` |
| `sellingPrice`| Phải là số hợp lệ (`BigDecimal`), không null, giá trị phải $\ge 0$. | *Giá bán phải là số hợp lệ lớn hơn hoặc bằng 0.* | `ERR_VAL_PRICE_NEG` |
| `shortDesc` | Tùy chọn, nếu nhập thì độ dài tối đa 500 ký tự. | *Mô tả ngắn tối đa 500 ký tự.* | `ERR_VAL_DESC_LEN` |
| `productType` | Bắt buộc thuộc tập: `KHONG_KE_DON`, `KE_DON`, `HAN_CHE`. | *Loại sản phẩm không hợp lệ.* | `ERR_VAL_TYPE_INVALID`|

### 10.2. Quy tắc Phát hiện & Cảnh báo Trùng lặp Nghiệp vụ (Fuzzy Duplicate Warning)
- Khi người dùng nhập một thuốc mới có Tên sản phẩm (`product_name`), Hoạt chất (`active_ingredient`) và Hàm lượng (`strength`) trùng khớp với một thuốc đã tồn tại trong cùng một Danh mục:
  - Hệ thống ghi log cảnh báo khả năng tạo trùng lặp mặt hàng.
  - Gợi ý người dùng kiểm tra lại xem thuốc đã có trong danh mục hay chưa để tránh tình trạng phân tán tồn kho trên nhiều mã sản phẩm khác nhau.

---

## 11. RÀNG BUỘC TOÀN VẸN & LIÊN HỆ DỮ LIỆU (REFERENTIAL INTEGRITY)

Thuốc là thực thể trung tâm (Central Aggregate) kết nối toàn bộ hệ thống bán lẻ và kho vận. Mối quan hệ toàn vẹn dữ liệu được đảm bảo thông qua cấu trúc CSDL:

```mermaid
erDiagram
    categories ||--o{ products : "chứa (category_id)"
    products ||--o{ inventory_batches : "phân lô (product_id)"
    products ||--o{ purchase_order_items : "đặt mua (product_id)"
    products ||--o{ goods_receipt_items : "nhập kho (product_id)"
    products ||--o{ sale_items : "xuất bán lẻ (product_id)"
    products ||--o{ online_order_items : "bán trực tuyến (product_id)"
    products ||--o{ cart_items : "chứa trong giỏ (product_id)"
    products ||--o{ supplier_products : "cung ứng bởi (product_id)"

    products {
        bigint product_id PK
        bigint category_id FK
        varchar sku UK
        varchar barcode UK
        varchar product_name
        decimal selling_price
        enum product_type
        enum status
    }
```

### 11.1. Cấm Xóa Cứng Tuyệt Đối (Prohibition of Hard Delete)
1. **Ràng buộc Khóa ngoại (Foreign Key Constraints):**
   - Mọi bảng giao dịch kế toán, kho và bán hàng (`sale_items`, `purchase_order_items`, `goods_receipt_items`, `inventory_batches`, `online_order_items`) đều thiết lập khóa ngoại `FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT`.
   - Nếu có bất kỳ lệnh SQL dạng `DELETE FROM products WHERE product_id = ?` được thực thi, CSDL MySQL sẽ lập tức từ chối và phát sinh ngoại lệ `java.sql.SQLException: Cannot delete or update a parent row: a foreign key constraint fails`.
2. **Quy chuẩn Lập trình DAO:**
   - Trong class `ProductDAO.java`, **hoàn toàn không tồn tại phương thức `delete()`**.
   - Hành động "xóa" duy nhất được hệ thống cung cấp là phương thức `deactivate(long productId)` thực hiện cập nhật `status = 'NGUNG_HOAT_DONG'` (Soft Delete).
   - Đảm bảo tuân thủ nguyên tắc bất biến kế toán và kiểm toán dược GPP: Không được phép làm mất dấu vết giao dịch lịch sử của bất kỳ viên thuốc nào từng được bán ra hoặc nhập vào nhà thuốc.

### 11.2. Tính toán Tồn kho Khả dụng Động (Dynamic Available Stock)
- Bảng `products` **hoàn toàn không lưu cột số lượng tồn kho** để tránh hiện tượng mất đồng bộ dữ liệu (Data Inconsistency) và xung đột tranh chấp ghi (Concurrency Lock Contention).
- Số lượng tồn kho khả dụng bán (`available_quantity`) được tính toán động theo thời gian thực (On-the-fly Aggregate) thông qua câu truy vấn nối bảng chuẩn trong `ProductDAO.BASE_COLS`:
  $$\text{available\_quantity} = \sum_{\text{batches}} (\text{on\_hand\_quantity} - \text{reserved\_quantity})$$
- Áp dụng trên tập các lô thỏa mãn đồng thời điều kiện hợp lệ (`InventoryDAO.ALLOCATABLE`):
  ```sql
  b.status IN ('CO_SAN', 'SAP_HET_HAN') AND b.expiry_date > CURDATE()
  ```
- Loại trừ tuyệt đối các lô: Bị khóa (`BI_KHOA`), Đã hết hàng (`HET_HANG`) hoặc Đã quá hạn sử dụng (`expiry_date <= CURDATE()`).

---

## 12. PHÂN QUYỀN & KIỂM TOÁN (PERMISSIONS & AUDIT)

Hệ thống PharmaFlow áp dụng mô hình phân quyền dựa trên 4 vai trò chính thức (`04_ROLES_PERMISSIONS.md`):

```mermaid
graph TD
    subgraph "4 Vai trò Người dùng PharmaFlow"
        R1["CHU_QUAN_QUAN_TRI (Chủ quán/Admin)"]
        R2["NHAN_VIEN (Dược sĩ / Bán lẻ quầy)"]
        R3["NHAN_VIEN_GIAO_HANG (Shipper)"]
        R4["KHACH_HANG (Khách mua trực tuyến)"]
    end

    R1 -->|Toàn quyền CRUD| Catalog["Quản lý Danh mục Thuốc<br>(Thêm, Sửa, Ngừng bán, Kích hoạt, Đổi giá)"]
    R2 -->|Quyền Read-Only| Lookup["Tra cứu Danh mục, Quét mã Barcode,<br>Xem tồn khả dụng, Bán POS"]
    R3 -->|Không có quyền| Block1["Cấm truy cập Danh mục Quản trị"]
    R4 -->|Quyền Storefront| ViewStore["Xem thông tin thuốc HOAT_DONG,<br>Chỉ định, Hướng dẫn sử dụng"]
```

### 12.1. Ma trận Phân quyền Thao tác Danh mục Thuốc

| Thao tác nghiệp vụ | `CHU_QUAN_QUAN_TRI` | `NHAN_VIEN` | `NHAN_VIEN_GIAO_HANG` | `KHACH_HANG` | Ghi chú & Kiểm soát kỹ thuật |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **Xem danh sách thuốc Admin** | Cho phép | Từ chối | Từ chối | Từ chối | Endpoint: `/admin?action=products` |
| **Thêm mới thuốc (`CREATE`)** | Cho phép | Từ chối | Từ chối | Từ chối | Endpoint: `/admin?action=product-create` |
| **Sửa thông tin thuốc (`UPDATE`)** | Cho phép | Từ chối | Từ chối | Từ chối | Endpoint: `/admin?action=product-update` |
| **Thay đổi giá bán lẻ** | Cho phép | Từ chối | Từ chối | Từ chối | Nhân viên quầy không được sửa giá niêm yết. |
| **Ngừng kinh doanh (Deactivate)** | Cho phép | Từ chối | Từ chối | Từ chối | Chuyển `status = 'NGUNG_HOAT_DONG'`. |
| **Kích hoạt lại (Reactivate)** | Cho phép | Từ chối | Từ chối | Từ chối | Chuyển `status = 'HOAT_DONG'`. |
| **Cấu hình Bán Online** | Cho phép | Từ chối | Từ chối | Từ chối | Bật/tắt cờ `online_sale_allowed` (chỉ cho OTC).|
| **Tra cứu bán lẻ tại Quầy POS** | Cho phép | Cho phép | Từ chối | Từ chối | Giao diện `/pos`, quét mã barcode tốc độ cao. |
| **Xem chi tiết thuốc Storefront** | Cho phép | Cho phép | Cho phép | Cho phép | Endpoint: `/products/{id}`, chỉ xem thuốc Active. |

### 12.2. Quy tắc Ghi Nhật ký Kiểm toán (Audit Logging)
1. **Thời điểm tự động:** Mỗi khi bản ghi thuốc được tạo hoặc chỉnh sửa, trường `updated_at` tự động cập nhật thời gian từ hệ thống CSDL MySQL (`CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP`).
2. **Nhật ký thay đổi trọng yếu:** Khi Chủ quầy thay đổi các thông tin nhạy cảm:
   - Thay đổi Đơn giá bán lẻ (`selling_price`).
   - Chuyển đổi trạng thái (`HOAT_DONG` $\leftrightarrow$ `NGUNG_HOAT_DONG`).
   - Thay đổi phân loại pháp lý (`product_type`).
   Hệ thống ghi nhận vào nhật ký hệ thống kèm theo định danh tài khoản người thực hiện (`user_id`), địa chỉ IP và giá trị cũ/mới để phục vụ đối soát hậu kiểm khi có tranh chấp hoặc thanh tra.

---

## 13. CÁC TRƯỜNG HỢP NGOẠI LỆ (EXCEPTIONS)

Trong vận hành nhà thuốc thực tế, hệ thống xử lý các kịch bản ngoại lệ sau theo chuẩn chuyên môn:

1. **Thuốc bị Cục Quản lý Dược ra thông báo thu hồi hoặc đình chỉ lưu hành khẩn cấp:**
   - *Hành động tức thời:* Chủ quầy chuyển trạng thái thuốc sang `NGUNG_HOAT_DONG` trong danh mục.
   - *Hành động kho:* Khóa toàn bộ các lô kho hiện hành của thuốc sang trạng thái `BI_KHOA` trong phân hệ Lô kho.
   - *Kết quả:* Lập tức ngắt toàn bộ khả năng bán ra tại quầy POS và Storefront; lượng tồn kho bị cô lập để chờ xuất trả nhà cung cấp hoặc tiêu hủy theo quy định.
2. **Khách hàng đặt hàng Online sản phẩm vừa hết hàng tại Quầy trong cùng thời điểm:**
   - Do cơ chế khóa bi quan và đọc lại tồn kho khả dụng bên trong Transaction của `OnlineOrderDAO`, hệ thống sẽ từ chối đơn đặt online nếu tồn khả dụng thực tế không đủ, thông báo cho khách hàng sản phẩm tạm thời hết hàng mà không gây ra tình trạng tồn kho âm.
3. **Quét Barcode không tìm thấy thuốc tại Quầy POS:**
   - Hệ thống cho phép Nhân viên quầy tìm kiếm nhanh bằng tên hoạt chất (`active_ingredient`) hoặc mã SKU thay thế để không làm gián đoạn luồng phục vụ người bệnh.
4. **Nhân viên quầy cần bán thuốc Kê đơn trong trường hợp cấp cứu:**
   - Hệ thống vẫn bắt buộc nhập tối thiểu tên Bác sĩ và Cơ sở y tế để bảo đảm trách nhiệm pháp lý cá nhân của Dược sĩ bán thuốc theo quy định của Luật Dược.

---

## 14. DANH MỤC CHI TIẾT 24 QUY TẮC NGHIỆP VỤ (BR-MED-001 ĐẾN BR-MED-024)

Mỗi quy tắc dưới đây được đặc tả theo cấu trúc tiêu chuẩn 12 thành phần bắt buộc.

---

### BR-MED-001: Phân loại Pháp lý Dược phẩm Bắt buộc (Mandatory Legal Drug Classification)
- **Rule ID:** `BR-MED-001`
- **Rule Name:** Phân loại Pháp lý Dược phẩm Bắt buộc (OTC vs Rx vs Restricted)
- **Description:** Mọi sản phẩm thuốc khi khai báo vào danh mục bắt buộc phải được gán duy nhất một phân loại pháp lý dược phẩm trong tập hợp: `KHONG_KE_DON` (OTC), `KE_DON` (Rx), `HAN_CHE` (Kiểm soát đặc biệt).
- **Business Rationale:** Tuân thủ Luật Dược 2016, Thông tư 07/2017/TT-BYT và Thông tư 52/2017/TT-BYT; làm cơ sở áp dụng các điều kiện kiểm soát bán lẻ tại quầy và cấm bán trực tuyến.
- **Preconditions:** Người dùng có quyền `CHU_QUAN_QUAN_TRI` đang mở form thêm mới hoặc chỉnh sửa sản phẩm.
- **Rule Logic:** Trường `product_type` trong request không được rỗng và phải ánh xạ chính xác tới một giá trị của `model.ProductType`:
  $$\text{product\_type} \in \{\text{'KHONG\_KE\_DON'}, \text{'KE\_DON'}, \text{'HAN\_CHE'}\}$$
- **Expected Outcome:** Bản ghi được lưu trữ với loại dược phẩm tương ứng; các quy tắc kiểm soát bán hàng phụ thuộc được kích hoạt.
- **Exception Handling:** Nếu giá trị gửi lên null hoặc không hợp lệ, hệ thống mặc định fallback về `KHONG_KE_DON` hoặc trả lỗi form `ERR_VAL_TYPE_INVALID`.
- **Related FR ID:** `FR-CAT-02`, `FR-ECO-01`, `FR-POS-03`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/model/ProductType.java`, `db_vi_full.sql:608`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-002: Mã Quản lý Nội bộ SKU Duy nhất Toàn Hệ thống (System-Wide SKU Uniqueness)
- **Rule ID:** `BR-MED-002`
- **Rule Name:** Mã Quản lý Nội bộ SKU Duy nhất Toàn Hệ thống
- **Description:** Mỗi mặt hàng thuốc phải sở hữu một mã SKU duy nhất toàn hệ thống, viết hoa không dấu, không khoảng trắng, độ dài tối đa 100 ký tự.
- **Business Rationale:** Đảm bảo định danh duy nhất từng mặt hàng dược phẩm, phục vụ liên kết kho, nhập xuất và đối soát kế toán.
- **Preconditions:** Bản ghi thuốc đang được tạo mới hoặc cập nhật mã SKU.
- **Rule Logic:** 
  $$\forall p_1, p_2 \in \text{Products}: (p_1.\text{sku} = p_2.\text{sku}) \implies (p_1.\text{product\_id} = p_2.\text{product\_id})$$
  Kiểm tra qua hàm `ProductDAO.existsBySku(sku, excludeId)`.
- **Expected Outcome:** Nếu SKU chưa tồn tại, cho phép ghi dữ liệu. Nếu đã tồn tại ở sản phẩm khác, chặn ghi và báo lỗi.
- **Exception Handling:** Trả lỗi form `ERR_VAL_SKU_DUP` ("SKU already exists") tại trường `sku`.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-006`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:446`, `db_vi_full.sql:616`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-003: Mã Vạch Sản phẩm Barcode Không Trùng lặp (Unique Product Barcode Rule)
- **Rule ID:** `BR-MED-003`
- **Rule Name:** Mã Vạch Sản phẩm Barcode Không Trùng lặp
- **Description:** Mã vạch thương phẩm (Barcode) của thuốc nếu có khai báo thì bắt buộc phải là duy nhất trên toàn hệ thống.
- **Business Rationale:** Tránh hiện tượng xung đột quét mã vạch quang học tại quầy POS (quét 1 mã vạch ra 2 mặt hàng khác nhau).
- **Preconditions:** Người dùng nhập chuỗi ký tự tại ô mã vạch trên form thuốc.
- **Rule Logic:** Cho phép trường `barcode` nhận giá trị `NULL`. Nếu `barcode != null` và không rỗng:
  $$\text{Count}(\text{Products WHERE barcode} = ? \text{ AND product\_id} \neq ?) = 0$$
- **Expected Outcome:** Giao dịch lưu thành công nếu barcode là duy nhất hoặc mang giá trị rỗng.
- **Exception Handling:** Nếu barcode đã tồn tại ở bản ghi khác, trả lỗi form `ERR_VAL_BARCODE_DUP` ("Barcode already exists").
- **Related FR ID:** `FR-CAT-02`, `FR-POS-01`
- **Related BRQ ID:** `BRQ-006`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:450`, `db_vi_full.sql:617`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-004: Quản lý Số Đăng ký Lưu hành Hợp pháp (National Pharmaceutical Registration Number Tracking)
- **Rule ID:** `BR-MED-004`
- **Rule Name:** Quản lý Số Đăng ký Lưu hành Hợp pháp
- **Description:** Hệ thống lưu trữ Số đăng ký lưu hành (`registration_number`) do Cục Quản lý Dược cấp cho mỗi thuốc để phục vụ tra cứu tính hợp pháp và xuất biên lai thanh tra y tế.
- **Business Rationale:** Tuân thủ Luật Dược 2016 Điều 54 về điều kiện lưu hành thuốc tại Việt Nam.
- **Preconditions:** Thuốc là chế phẩm y tế đã được cấp phép lưu hành tại Việt Nam.
- **Rule Logic:** Trường `registration_number` có độ dài tối đa 100 ký tự. Không bắt buộc `UNIQUE` trong CSDL do cùng một SĐK có thể có nhiều quy cách đóng gói (SKU) khác nhau.
- **Expected Outcome:** Số đăng ký được hiển thị trên trang chi tiết sản phẩm và in ra trên biên lai bán lẻ GPP khi cần.
- **Exception Handling:** Nếu là thực phẩm chức năng hoặc vật tư không có SĐK thuốc, cho phép để trống trường này.
- **Related FR ID:** `FR-CAT-02`, `FR-POS-05`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/db_vi_full.sql:602`, `Product.java:152`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-005: Bắt buộc Khai báo Hoạt chất Chính & Hàm lượng (Standardized Active Ingredient & Strength Specification)
- **Rule ID:** `BR-MED-005`
- **Rule Name:** Bắt buộc Khai báo Hoạt chất Chính & Hàm lượng / Nồng độ
- **Description:** Mọi sản phẩm thuốc khi đưa vào kinh doanh được khuyến nghị ghi nhận tên hoạt chất chính (`active_ingredient`) và hàm lượng (`strength`) theo Dược thư Quốc gia.
- **Business Rationale:** Giúp Dược sĩ tra cứu tương tác thuốc, tư vấn thuốc thay thế cùng hoạt chất khi hết hàng và phục vụ kiểm tra an toàn điều trị.
- **Preconditions:** Sản phẩm là tân dược hoặc biệt dược.
- **Rule Logic:** Lưu trữ dưới dạng chuỗi văn bản chuẩn (`VARCHAR(255)` cho hoạt chất, `VARCHAR(100)` cho hàm lượng).
- **Expected Outcome:** Cho phép tìm kiếm Storefront và POS bằng cả tên biệt dược lẫn tên hoạt chất (ví dụ: gõ "Paracetamol" ra "Panadol", "Efferalgan").
- **Exception Handling:** Trường không bắt buộc cứng trong DB để hỗ trợ vật tư y tế tiêu hao (bông, băng, cồn).
- **Related FR ID:** `FR-CAT-02`, `FR-ECO-01`, `FR-POS-01`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:242`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-006: Bắt buộc Liên kết Nhóm Dược lý Đang Hoạt động (Mandatory Active Category Association)
- **Rule ID:** `BR-MED-006`
- **Rule Name:** Bắt buộc Liên kết Nhóm Dược lý / Danh mục Đang Hoạt động
- **Description:** Mỗi thuốc bắt buộc phải thuộc về một danh mục (`category_id`) hợp lệ và danh mục đó phải đang ở trạng thái hoạt động (`status = 'HOAT_DONG'`).
- **Business Rationale:** Tránh phân tán dữ liệu, đảm bảo cây phân loại sản phẩm trên hệ thống bán hàng hoạt động chính xác.
- **Preconditions:** Danh mục cha đã được định nghĩa trong bảng `categories`.
- **Rule Logic:** 
  $$\text{category\_id} > 0 \land \exists c \in \text{Categories}: (c.\text{category\_id} = \text{category\_id} \land c.\text{status} = \text{'HOAT\_DONG'})$$
- **Expected Outcome:** Bản ghi thuốc được gán danh mục thành công; hiển thị đúng chuyên mục trên Storefront.
- **Exception Handling:** Nếu `categoryId` null, $\le 0$ hoặc không tồn tại, trả lỗi form `ERR_VAL_CAT_INVALID` ("Please choose a category").
- **Related FR ID:** `FR-CAT-01`, `FR-CAT-02`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:498`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-007: Cấm Bán Trực tuyến Thuốc Kê đơn và Thuốc Hạn chế (Online Rx and Restricted Prohibition)
- **Rule ID:** `BR-MED-007`
- **Rule Name:** Cấm Bán Trực tuyến Thuốc Kê đơn (Rx) và Thuốc Kiểm soát Đặc biệt
- **Description:** Nghiêm cấm tuyệt đối mọi hành vi thêm vào giỏ hàng hoặc đặt mua trực tuyến đối với thuốc kê đơn (`KE_DON`) và thuốc kiểm soát đặc biệt (`HAN_CHE`). Cờ `online_sale_allowed` chỉ được bật cho thuốc `KHONG_KE_DON`.
- **Business Rationale:** Tuân thủ nghiêm ngặt Luật Dược 2016 và quy định của Bộ Y tế cấm bán thuốc kê đơn qua mạng internet nhằm bảo vệ tính mạng người bệnh.
- **Preconditions:** Khách hàng hoặc bot gửi request thêm sản phẩm vào giỏ hàng (`/cart?action=add`).
- **Rule Logic:**
  $$\text{IsPurchasableOnline}(p) \iff (p.\text{status} = \text{'HOAT\_DONG'}) \land (p.\text{product\_type} = \text{'KHONG\_KE\_DON'}) \land (p.\text{online\_sale\_allowed} = 1) \land (p.\text{available\_quantity} \ge \text{quantity})$$
- **Expected Outcome:** Chỉ cho phép thêm vào giỏ nếu thuốc là OTC và cờ bật. Ngược lại, từ chối và chuyển hướng kèm mã lỗi.
- **Exception Handling:** Nếu `product_type == 'KE_DON'`, chuyển hướng với `err=rx`. Nếu `product_type == 'HAN_CHE'`, chuyển hướng với `err=restricted`.
- **Related FR ID:** `FR-ECO-01`, `FR-ECO-02`
- **Related BRQ ID:** `BRQ-005`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/CartServlet.java:125-145`, `Product.java:231`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-008: Đơn vị Bán lẻ Cơ bản & Quy cách Đóng gói Cố định (Base Selling Unit & Packaging Rule)
- **Rule ID:** `BR-MED-008`
- **Rule Name:** Đơn vị Bán lẻ Cơ bản & Quy cách Đóng gói Cố định
- **Description:** Mỗi thuốc có một đơn vị tính bán lẻ cơ bản cố định tại `selling_unit`. Mọi tính toán tồn kho, giá niêm yết, nhập kho và xuất bán lẻ đều quy đổi và tính trên đơn vị này.
- **Business Rationale:** Đảm bảo tính nhất quán tuyệt đối của số liệu kho và sổ sách kế toán, tránh sai số do nhầm lẫn giữa Hộp, Vỉ và Viên.
- **Preconditions:** Bản ghi thuốc được tạo mới trong hệ thống.
- **Rule Logic:** Trường `selling_unit` bắt buộc không được rỗng, độ dài tối đa 100 ký tự. Mọi số lượng tồn kho trong `inventory_batches` phản ánh trực tiếp số lượng theo `selling_unit`.
- **Expected Outcome:** Toàn bộ hiển thị và tính toán chi phí tuân thủ theo đơn vị bán lẻ này.
- **Exception Handling:** Nếu `sellingUnit` rỗng, trả lỗi form `ERR_VAL_UNIT_EMPTY`.
- **Related FR ID:** `FR-CAT-02`, `FR-INV-01`, `FR-POS-01`
- **Related BRQ ID:** `BRQ-006`, `BRQ-017`
- **Source Reference:** `05_Development/Pharma_Flow-main/db_vi_full.sql:609`, `AdminServlet.java:512`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-009: Niêm yết Giá Bán Lẻ & Bất biến Giá tại Quầy POS (Centralized Retail Price Control)
- **Rule ID:** `BR-MED-009`
- **Rule Name:** Niêm yết Giá Bán Lẻ & Bất biến Giá tại Quầy POS
- **Description:** Giá bán lẻ (`selling_price`) được quản lý tập trung và thiết lập bởi Chủ quán. Nhân viên bán hàng tại quầy POS không có quyền tự ý sửa đổi đơn giá bán niêm yết khi lập hóa đơn.
- **Business Rationale:** Ngăn ngừa gian lận giá, thất thoát tiền hàng và đảm bảo tính minh bạch theo quy định niêm yết giá thuốc.
- **Preconditions:** Giao dịch bán hàng diễn ra tại quầy POS (`PosDAO.completeSale`).
- **Rule Logic:** 
  $$\text{selling\_price} \ge 0 \quad (\text{Constraint chk\_product\_price})$$
  Tại POS, hệ thống bỏ qua toàn bộ giá client gửi lên và đọc trực tiếp đơn giá từ bảng `products` trong CSDL bên trong Transaction:
  $$\text{LinePrice} = p.\text{selling\_price}$$
- **Expected Outcome:** Hóa đơn bán lẻ được tính chính xác theo giá niêm yết của hệ thống.
- **Exception Handling:** Nếu giá âm, CSDL phát sinh lỗi CHECK constraint; form Admin báo lỗi `ERR_VAL_PRICE_NEG`.
- **Related FR ID:** `FR-CAT-02`, `FR-POS-01`, `FR-POS-04`
- **Related BRQ ID:** `BRQ-022`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:235`, `db_vi_full.sql:623`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-010: Tách biệt Tuyệt đối giữa Khai báo Danh mục và Tồn kho Ban đầu (Catalog & Stock Ingestion Separation)
- **Rule ID:** `BR-MED-010`
- **Rule Name:** Tách biệt Tuyệt đối giữa Khai báo Danh mục Thuốc và Nhập Tồn kho Ban đầu
- **Description:** Bảng danh mục `products` không chứa cột số lượng tồn kho. Việc tạo mới một mặt hàng thuốc chỉ tạo thông tin danh mục; tồn kho ban đầu bắt buộc phải thông qua nghiệp vụ Nhập kho (`goods_receipts`) có số lô và hạn dùng.
- **Business Rationale:** Tuân thủ nguyên tắc thực hành tốt bảo quản thuốc (GSP) và GPP: Không có thuốc nào tồn tại trong kho mà không có nguồn gốc Lô sản xuất và Hạn sử dụng rõ ràng.
- **Preconditions:** Chủ quán tạo mới thuốc thành công.
- **Rule Logic:** Sản phẩm mới tạo có `available_quantity = 0`. Tồn kho chỉ tăng khi có bản ghi `inventory_batches` được tạo từ phiếu nhập kho đã xác nhận (`status = 'DA_XAC_NHAN'`).
- **Expected Outcome:** Sản phẩm mới chưa thể bán ra ngay nếu chưa thực hiện nhập kho vật lý.
- **Exception Handling:** Cấm tuyệt đối thêm cột `quantity` trực tiếp vào bảng `products`.
- **Related FR ID:** `FR-CAT-02`, `FR-PUR-02`, `FR-INV-01`
- **Related BRQ ID:** `BRQ-011`, `BRQ-017`
- **Source Reference:** `05_Development/Pharma_Flow-main/db_vi_full.sql:592-624`, `catalog-products-20261028.md`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-011: Tính toán Tồn kho Khả dụng Động theo Thời gian thực (Dynamic Available Stock Aggregation)
- **Rule ID:** `BR-MED-011`
- **Rule Name:** Tính toán Tồn kho Khả dụng Động theo Thời gian thực
- **Description:** Tồn kho khả dụng bán của mỗi thuốc được tính toán động (aggregate) theo thời gian thực từ các lô hàng có trạng thái hợp lệ và còn hạn sử dụng.
- **Business Rationale:** Đảm bảo thuốc bán ra luôn là thuốc còn hạn sử dụng và trừ đi lượng hàng đang được giữ cho các đơn online.
- **Preconditions:** Hệ thống truy vấn danh sách hoặc chi tiết thuốc.
- **Rule Logic:**
  $$\text{AvailableQuantity}(p) = \text{COALESCE}\left(\sum_{b \in B_p} (b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity}), 0\right)$$
  với điều kiện Lô hợp lệ:
  $$B_p = \{b \mid b.\text{product\_id} = p.\text{product\_id} \land b.\text{status} \in \{\text{'CO\_SAN'}, \text{'SAP\_HET\_HAN'}\} \land b.\text{expiry\_date} > \text{CURDATE}()\}$$
- **Expected Outcome:** Chỉ số tồn kho luôn chính xác, không bao giờ cộng dồn các lô đã hết hạn hoặc bị khóa.
- **Exception Handling:** Nếu không có lô nào thỏa mãn, trả về `0`.
- **Related FR ID:** `FR-CAT-02`, `FR-INV-01`, `FR-POS-01`
- **Related BRQ ID:** `BRQ-015`, `BRQ-017`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:27`, `InventoryDAO.ALLOCATABLE`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-012: Phân định Trạng thái Vòng đời Danh mục Thuốc (Medicine Master Lifecycle States)
- **Rule ID:** `BR-MED-012`
- **Rule Name:** Phân định Trạng thái Vòng đời Danh mục Thuốc (Active vs Inactive)
- **Description:** Thuốc chỉ tồn tại ở một trong hai trạng thái vòng đời: `HOAT_DONG` (Đang kinh doanh) và `NGUNG_HOAT_DONG` (Ngừng kinh doanh).
- **Business Rationale:** Kiểm soát hiển thị trên các kênh bán hàng mà không làm đứt gãy quan hệ dữ liệu lịch sử.
- **Preconditions:** Bản ghi thuốc tồn tại trong hệ thống.
- **Rule Logic:** Cột `status` trong bảng `products` có kiểu `ENUM('HOAT_DONG', 'NGUNG_HOAT_DONG')` với giá trị mặc định là `'HOAT_DONG'`.
- **Expected Outcome:** Trạng thái xác định phạm vi hiển thị và quyền giao dịch của thuốc trên toàn hệ thống.
- **Exception Handling:** Giá trị khác ngoài ENUM sẽ bị CSDL từ chối.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-007`
- **Source Reference:** `05_Development/Pharma_Flow-main/db_vi_full.sql:612`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-013: Điều kiện Ngừng kinh doanh & Cảnh báo Tồn kho Thực tế (Deactivation Preconditions & Remaining Stock Warning)
- **Rule ID:** `BR-MED-013`
- **Rule Name:** Điều kiện Ngừng kinh doanh & Cảnh báo Tồn kho Thực tế (Soft Delete)
- **Description:** Khi Chủ quán chuyển trạng thái thuốc sang `NGUNG_HOAT_DONG`, hệ thống ẩn sản phẩm khỏi Storefront và chặn tạo đơn mua mới. Nếu thuốc vẫn còn tồn kho thực tế, hệ thống đưa ra cảnh báo tồn kho còn lại.
- **Business Rationale:** Đảm bảo quyết định dừng kinh doanh là có chủ đích và nhắc nhở Chủ quán xử lý hàng tồn kho còn lại.
- **Preconditions:** Người dùng có quyền `CHU_QUAN_QUAN_TRI` chọn thao tác Ngừng kinh doanh (`/admin?action=product-delete`).
- **Rule Logic:**
  $$\text{Update: } p.\text{status} \leftarrow \text{'NGUNG\_HOAT\_DONG'}$$
  Kiểm tra $\text{PhysicalStock}(p) = \sum b.\text{on\_hand\_quantity}$. Nếu $> 0$, hiển thị thông báo cảnh báo tồn kho trên giao diện quản trị.
- **Expected Outcome:** Thuốc chuyển sang trạng thái ngừng hoạt động; ẩn khỏi Storefront.
- **Exception Handling:** Giao dịch luôn thành công do đây là soft-delete, không vi phạm khóa ngoại.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-007`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:464`, `ProductDAO.java:515`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-014: Khôi phục Trạng thái Kinh doanh Danh mục Thuốc (Medicine Master Reactivation)
- **Rule ID:** `BR-MED-014`
- **Rule Name:** Khôi phục Trạng thái Kinh doanh Danh mục Thuốc
- **Description:** Cho phép Chủ quán kích hoạt lại sản phẩm đã từng ngừng kinh doanh trở về trạng thái `HOAT_DONG`.
- **Business Rationale:** Hỗ trợ nhà thuốc tiếp tục kinh doanh các mặt hàng sau thời gian đứt nguồn cung ứng hoặc sau khi có giấy phép gia hạn lưu hành.
- **Preconditions:** Bản ghi thuốc đang ở trạng thái `NGUNG_HOAT_DONG`.
- **Rule Logic:**
  $$\text{Update: } p.\text{status} \leftarrow \text{'HOAT\_DONG'}$$
  Yêu cầu danh mục cha (`categories`) của thuốc cũng phải đang ở trạng thái `HOAT_DONG`.
- **Expected Outcome:** Thuốc xuất hiện trở lại trong danh mục quản trị hoạt động và có thể tiếp tục nhập hàng, bán hàng.
- **Exception Handling:** Nếu danh mục cha đang bị khóa (`NGUNG_HOAT_DONG`), yêu cầu kích hoạt lại danh mục cha trước.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-007`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:472`, `ProductDAO.java:533`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-015: Nghiêm cấm Xóa Cứng Vĩnh viễn Dược phẩm (Prohibition of Hard Deletion)
- **Rule ID:** `BR-MED-015`
- **Rule Name:** Nghiêm cấm Xóa Cứng Vĩnh viễn Dược phẩm
- **Description:** Cấm tuyệt đối hành động xóa cứng (`DELETE FROM products`) bất kỳ bản ghi thuốc nào khỏi CSDL. Mọi thao tác loại bỏ chỉ được thực hiện dưới hình thức Soft-Delete (`NGUNG_HOAT_DONG`).
- **Business Rationale:** Bảo toàn 100% tính toàn vẹn của lịch sử giao dịch bán lẻ, kiểm kê kho và truy vết nguồn gốc thuốc theo quy chuẩn GPP của Bộ Y tế.
- **Preconditions:** Bất kỳ thao tác xóa nào được yêu cầu từ người dùng hoặc hệ thống.
- **Rule Logic:** Khóa ngoại `RESTRICT` tại các bảng phụ thuộc chặn đứng mọi lệnh `DELETE`. DAO không cung cấp phương thức xóa cứng.
- **Expected Outcome:** Bản ghi thuốc luôn tồn tại vĩnh viễn trong CSDL cùng các khóa ngoại liên kết.
- **Exception Handling:** Lệnh xóa trực tiếp qua SQL client sẽ bị CSDL quăng lỗi vi phạm Foreign Key Constraint.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-007`
- **Source Reference:** `05_Development/Pharma_Flow-main/db_vi_full.sql:346, 640...`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-016: Kiểm thực Toàn vẹn Dữ liệu Đầu vào (Strict Input Data Validation)
- **Rule ID:** `BR-MED-016`
- **Rule Name:** Kiểm thực Toàn vẹn Dữ liệu Đầu vào & Độ dài Trường Dược phẩm
- **Description:** Dữ liệu gửi lên từ form quản lý thuốc phải thỏa mãn toàn bộ các giới hạn về kiểu dữ liệu, độ dài ký tự và tính hợp lệ logic trước khi ghi vào CSDL.
- **Business Rationale:** Ngăn ngừa lỗi tràn bộ nhớ đệm (Buffer Overflow), lỗi hiển thị giao diện và tấn công chèn mã độc.
- **Preconditions:** Form submit thêm mới hoặc sửa thuốc gửi request về Controller.
- **Rule Logic:**
  - `productName`: $1 \le \text{length} \le 200$
  - `sku`: $1 \le \text{length} \le 100$
  - `barcode`: $\text{length} \le 100$
  - `shortDescription`: $\text{length} \le 500$
  - `sellingPrice`: số dương hoặc bằng 0
- **Expected Outcome:** Dữ liệu hợp lệ được tiếp tục xử lý; dữ liệu không hợp lệ bị trả về kèm thông báo lỗi chi tiết theo từng trường.
- **Exception Handling:** Controller trả về `errors` map và hiển thị lỗi màu đỏ ngay dưới ô nhập liệu tương ứng trên JSP.
- **Related FR ID:** `FR-CAT-02`
- **Related BRQ ID:** `BRQ-006`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:495-525`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-017: Ràng buộc Bán Thuốc Kê đơn (Rx) tại Quầy POS & Ghi nhận Hồ sơ Đơn thuốc
- **Rule ID:** `BR-MED-017`
- **Rule Name:** Ràng buộc Bán Thuốc Kê đơn (Rx) tại Quầy POS & Ghi nhận Hồ sơ Đơn thuốc
- **Description:** Khi giỏ hàng tại quầy POS có chứa ít nhất 1 sản phẩm thuộc loại `KE_DON`, hệ thống bắt buộc Dược sĩ phải xác nhận đã kiểm tra đơn thuốc hợp lệ, nhập tên Bác sĩ kê đơn và Cơ sở y tế; đồng thời tự động lưu vết vào bảng `prescriptions`.
- **Business Rationale:** Tuân thủ Thông tư 52/2017/TT-BYT về quy định kê đơn và bán thuốc kê đơn; tạo bằng chứng kiểm toán cho thanh tra Y tế.
- **Preconditions:** Giao diện POS thực hiện thanh toán giỏ hàng (`PosDAO.completeSale`).
- **Rule Logic:**
  $$\exists \text{item} \in \text{Cart}: \text{item}.p.\text{product\_type} = \text{'KE\_DON'} \implies (\text{prescriptionChecked} = \text{true} \land \text{prescriber} \neq \emptyset \land \text{healthcareFacility} \neq \emptyset)$$
- **Expected Outcome:** Tạo thành công một bản ghi trong bảng `prescriptions` và lưu `prescription_id` vào hóa đơn `sale_transactions`.
- **Exception Handling:** Nếu thiếu thông tin hoặc chưa tích chọn, từ chối thanh toán và trả mã lỗi `RX_DETAILS_REQUIRED`.
- **Related FR ID:** `FR-POS-03`
- **Related BRQ ID:** `BRQ-023`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:160, 245-255`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-018: Chặn Bán Thuốc Kiểm soát Đặc biệt / Hạn chế tại Quầy POS Tiêu chuẩn
- **Rule ID:** `BR-MED-018`
- **Rule Name:** Chặn Bán Thuốc Kiểm soát Đặc biệt / Hạn chế tại Quầy POS Tiêu chuẩn
- **Description:** Hệ thống từ chối bán trực tiếp các sản phẩm thuộc phân loại `HAN_CHE` qua màn hình bán lẻ POS thông thường.
- **Business Rationale:** Nhóm thuốc hạn chế (gây nghiện, hướng thần, tiền chất) đòi hỏi quy trình lập sổ theo dõi chuyên biệt theo Nghị định 54/2017/NĐ-CP và không được bán tự do như hàng hóa tiêu dùng.
- **Preconditions:** Nhân viên đưa thuốc có `product_type = 'HAN_CHE'` vào giỏ hàng POS và bấm thanh toán.
- **Rule Logic:** Trong vòng lặp kiểm tra sản phẩm trước khi allocate lô:
  $$\text{if } (p.\text{product\_type} = \text{'HAN\_CHE'}) \implies \text{Rollback Transaction \& Return Fail("RESTRICTED\_NOT\_ALLOWED")}$$
- **Expected Outcome:** Giao dịch bị hủy bỏ, hệ thống trả về thông báo lỗi chỉ rõ sản phẩm thuốc hạn chế không được phép bán qua POS thường.
- **Exception Handling:** Trả lỗi `RESTRICTED_NOT_ALLOWED` hiển thị alert màu đỏ trên màn hình bán hàng.
- **Related FR ID:** `FR-POS-01`, `FR-POS-03`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:231`
- **Confirmation Status:** `PARTIALLY IMPLEMENTED`

---

### BR-MED-019: Tự động Thu hồi Thuốc Khỏi Giỏ hàng Khi Đổi Thuộc tính Bán (Cart Invalidation Rule)
- **Rule ID:** `BR-MED-019`
- **Rule Name:** Tự động Thu hồi Thuốc Khỏi Giỏ hàng Khi Đổi Thuộc tính Bán
- **Description:** Nếu một sản phẩm đang nằm trong giỏ hàng của khách hàng mà bị Chủ quán đổi trạng thái sang `NGUNG_HOAT_DONG`, đổi loại sang `KE_DON`/`HAN_CHE` hoặc tắt cờ `online_sale_allowed = 0`, hệ thống phải từ chối khi khách hàng tiến hành thanh toán và tự động loại bỏ sản phẩm đó khỏi giỏ.
- **Business Rationale:** Ngăn ngừa việc khách hàng mua được các sản phẩm đã bị cấm bán online hoặc đã dừng kinh doanh do lưu cache giỏ hàng cũ.
- **Preconditions:** Khách hàng có sản phẩm trong bảng `cart_items` và bấm vào trang Checkout.
- **Rule Logic:** Trước khi cho phép tạo đơn hàng online:
  $$\text{Check: } p.\text{status} = \text{'HOAT\_DONG'} \land p.\text{product\_type} = \text{'KHONG\_KE\_DON'} \land p.\text{online\_sale\_allowed} = 1$$
- **Expected Outcome:** Nếu vi phạm bất kỳ điều kiện nào, hủy dòng sản phẩm trong giỏ và thông báo cho khách hàng cập nhật lại giỏ hàng.
- **Exception Handling:** `CartServlet` chuyển hướng kèm thông báo lỗi sản phẩm không còn khả dụng để mua trực tuyến.
- **Related FR ID:** `FR-ECO-02`, `FR-ECO-03`
- **Related BRQ ID:** `BRQ-005`, `BRQ-026`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/CartServlet.java:125-145`
- **Confirmation Status:** `PARTIALLY IMPLEMENTED`

---

### BR-MED-020: Phân quyền Thao tác Dữ liệu Gốc Dược phẩm (Master Data Access Control)
- **Rule ID:** `BR-MED-020`
- **Rule Name:** Phân quyền Thao tác Dữ liệu Gốc Dược phẩm theo Vai trò
- **Description:** Chỉ duy nhất vai trò `CHU_QUAN_QUAN_TRI` mới có quyền thực hiện các thao tác Thêm mới, Chỉnh sửa, Thay đổi giá bán, Ngừng kinh doanh và Kích hoạt lại danh mục thuốc. Nhân viên bán hàng chỉ có quyền Đọc (Read-only) để phục vụ tra cứu và bán lẻ.
- **Business Rationale:** Bảo vệ tính toàn vẹn của dữ liệu gốc, ngăn chặn nhân viên tự ý điều chỉnh giá bán hoặc thông tin thuốc gây thất thoát.
- **Preconditions:** Người dùng gửi request đến các URL quản trị `/admin?action=product-*`.
- **Rule Logic:** Bộ lọc `requireAdmin(req, resp)` kiểm tra quyền trong Session:
  $$\text{session.user.role\_id} = 1 \quad (\text{CHU\_QUAN\_QUAN\_TRI})$$
- **Expected Outcome:** Nếu là Admin, cho phép xử lý tiếp. Nếu không phải Admin, chặn và chuyển hướng về trang đăng nhập hoặc báo lỗi 403 Forbidden.
- **Exception Handling:** Trả về mã lỗi HTTP 403 hoặc chuyển hướng về trang chủ.
- **Related FR ID:** `FR-SYS-05`, `FR-CAT-02`
- **Related BRQ ID:** `BRQ-001`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:528`
- **Confirmation Status:** `VERIFIED`

---

### BR-MED-021: Xử lý Thuốc Bị Đình chỉ Lưu hành hoặc Thu hồi Khẩn cấp (Emergency Recall Handling)
- **Rule ID:** `BR-MED-021`
- **Rule Name:** Xử lý Thuốc Bị Đình chỉ Lưu hành hoặc Thu hồi Khẩn cấp
- **Description:** Khi nhận công văn thu hồi thuốc từ cơ quan chức năng, hệ thống hỗ trợ cơ chế khóa tức thời: Đưa sản phẩm về `NGUNG_HOAT_DONG` và tự động đánh dấu toàn bộ các lô tồn kho hiện tại của sản phẩm đó về trạng thái `BI_KHOA`.
- **Business Rationale:** Ngăn ngừa phát tán thuốc không đạt chất lượng hoặc có nguy cơ gây hại cho sức khỏe cộng đồng; đáp ứng quy chuẩn thu hồi thuốc GPP.
- **Preconditions:** Chủ quán nhận công văn thu hồi từ Cục Quản lý Dược / Sở Y tế.
- **Rule Logic:** Cập nhật đồng thời:
  $$p.\text{status} \leftarrow \text{'NGUNG\_HOAT\_DONG'}$$
  $$\forall b \in \text{inventory\_batches WHERE product\_id} = p.\text{product\_id}: b.\text{status} \leftarrow \text{'BI\_KHOA'}$$
- **Expected Outcome:** Ngay lập tức không thể xuất bán sản phẩm dưới mọi hình thức (Quầy POS, Online, Xuất kho).
- **Exception Handling:** Ghi nhận sự kiện vào nhật ký kiểm toán với lý do "Thu hồi theo công văn Bộ Y tế".
- **Related FR ID:** `FR-CAT-02`, `FR-INV-02`
- **Related BRQ ID:** `BRQ-007`, `BRQ-015`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:232`
- **Confirmation Status:** `PARTIALLY IMPLEMENTED`

---

### BR-MED-022: Quản lý Hình ảnh & Dữ liệu Tra cứu Y tế Mở rộng (Catalog Details Management)
- **Rule ID:** `BR-MED-022`
- **Rule Name:** Quản lý Hình ảnh & Dữ liệu Tra cứu Y tế Mở rộng
- **Description:** Sản phẩm hiển thị trên Storefront tra cứu được bổ sung ảnh bao bì chuẩn và các trường thông tin y tế mở rộng (`short_description`, `indication`, `usage_instruction`, `warnings`, `contraindications`, `product_catalog_details`).
- **Business Rationale:** Cung cấp thông tin hướng dẫn sử dụng chính xác cho người bệnh, nâng cao uy tín chuyên môn của nhà thuốc và hỗ trợ tra cứu bệnh học.
- **Preconditions:** Sản phẩm ở trạng thái `HOAT_DONG` và có cấu hình hiển thị catalog (`catalog_visible = 1` hoặc `online_sale_allowed = 1`).
- **Rule Logic:** Đường dẫn ảnh được lưu trữ tương đối (`/images/products/{sku}.webp`) hoặc link verified trong bảng `product_catalog_details`. Nếu chưa có ảnh, sử dụng ảnh placeholder mặc định.
- **Expected Outcome:** Khách hàng tra cứu xem được đầy đủ tờ hướng dẫn sử dụng thuốc chuẩn.
- **Exception Handling:** Nếu file ảnh vật lý bị thiếu, giao diện JSP kích hoạt `onerror="this.style.display='none';"` để tránh lỗi vỡ layout.
- **Related FR ID:** `FR-ECO-01`
- **Related BRQ ID:** `BRQ-004`
- **Source Reference:** `05_Development/Pharma_Flow-main/src/java/model/Product.java:204`, `docs/catalog-products-20261028.md`
- **Confirmation Status:** `PARTIALLY IMPLEMENTED`

---

### BR-MED-023: Cơ chế Quy đổi Đơn vị Bán lẻ Đa tầng Cắt liều (Multi-tier Unit Conversion Mechanism - Đề xuất v2.0)
- **Rule ID:** `BR-MED-023`
- **Rule Name:** Cơ chế Quy đổi Đơn vị Bán lẻ Đa tầng Cắt liều
- **Description:** Hệ thống hỗ trợ bảng quy đổi đơn vị bán lẻ đa tầng (ví dụ: 1 Hộp = 10 Vỉ = 100 Viên) cho phép nhân viên quầy POS bán lẻ cắt liều (Viên lẻ, Vỉ lẻ) từ một hộp thuốc nguyên mà vẫn tự động trừ chính xác tồn kho theo đơn vị cơ sở nhỏ nhất.
- **Business Rationale:** Giải quyết nhu cầu thực tế rất phổ biến của nhà thuốc tư nhân Việt Nam là bán thuốc theo liều điều trị vài ngày cho bệnh nhân mà không bắt buộc mua cả hộp nguyên.
- **Preconditions:** Sản phẩm có cấu hình bảng quy đổi đơn vị tính phụ trợ (`medicine_units` table).
- **Rule Logic:** Tồn kho lưu theo đơn vị nhỏ nhất (`base_unit` = Viên). Khi bán 1 Vỉ (hệ số 10), hệ thống tự động trừ $1 \times 10 = 10$ Viên trong lô được FEFO nhặt.
- **Expected Outcome:** Tồn kho không bị lệch; khách hàng mua được số lượng lẻ theo đơn thuốc.
- **Exception Handling:** Nếu tỷ lệ quy đổi chia có dư hoặc không đồng nhất, yêu cầu làm tròn hoặc từ chối cấu hình.
- **Related FR ID:** `FR-CAT-04` (Quy đổi đơn vị bán lẻ - UC27)
- **Related BRQ ID:** `BRQ-017`, `OQ-BRQ-03`
- **Source Reference:** `02_Requirement/05_BUSINESS_REQUIREMENTS.md` (Mục OQ-BRQ-03)
- **Confirmation Status:** `PENDING CONFIRMATION` (Đề xuất phát triển Phase 2)

---

### BR-MED-024: Đồng bộ Thông tin Dược phẩm với Cổng Dược Quốc Gia (National Drug Database Sync - Đề xuất v2.0)
- **Rule ID:** `BR-MED-024`
- **Rule Name:** Đồng bộ Thông tin Dược phẩm với Cổng Dược Quốc Gia (DAV API Sync)
- **Description:** Hệ thống định kỳ kết nối hoặc xuất dữ liệu danh mục thuốc, số đăng ký và số lô tồn kho theo định dạng chuẩn XML/JSON của Cục Quản lý Dược để đồng bộ lên Cơ sở Dữ liệu Dược Quốc gia.
- **Business Rationale:** Đáp ứng yêu cầu pháp lý bắt buộc của Bộ Y tế về việc liên thông cơ sở dữ liệu nhà thuốc toàn quốc theo Quyết định 540/QĐ-BYT.
- **Preconditions:** Nhà thuốc được cấp mã định danh cơ sở và tài khoản API từ Cục Quản lý Dược.
- **Rule Logic:** Tự động đối soát mã thuốc quốc gia và gửi gói tin đồng bộ danh mục mỗi khi có thuốc mới được phê duyệt lưu hành.
- **Expected Outcome:** Toàn bộ danh mục thuốc của nhà thuốc được chứng nhận hợp lệ trên hệ thống quốc gia.
- **Exception Handling:** Trong môi trường thử nghiệm học thuật ISP392, chức năng này được triển khai dưới dạng mô phỏng kỹ thuật xuất file dữ liệu kiểm tra.
- **Related FR ID:** `FR-EXT-03` (Đồng bộ Cổng Dược QG - UC32)
- **Related BRQ ID:** `BRQ-034`, `OQ-BRQ-05`
- **Source Reference:** `02_Requirement/05_BUSINESS_REQUIREMENTS.md` (Mục BRQ-034, OQ-BRQ-05)
- **Confirmation Status:** `PENDING CONFIRMATION` (Đề xuất phát triển Phase 2)

---

## 15. MA TRẬN TRUY VẾT YÊU CẦU (TRACEABILITY MATRIX)

Bảng ma trận đối chiếu 1-1 giữa 24 Quy tắc nghiệp vụ Thuốc (`BR-MED`) với Yêu cầu Nghiệp vụ (`BRQ`), Yêu cầu Chức năng (`FR`), User Stories (`US`) và Thành phần Mã nguồn thực tế:

| Mã Quy tắc (Rule ID) | Tên Quy tắc Nghiệp vụ | BRQ ID | FR ID | User Story ID | Mã nguồn thực tế (`Pharma_Flow-main`) | Trạng thái Xác minh |
| :--- | :--- | :--- | :--- | :--- | :--- | :---: |
| `BR-MED-001` | Phân loại Pháp lý Dược phẩm Bắt buộc | `BRQ-004` | `FR-CAT-02` | `US-CAT-01` | `ProductType.java`, `db_vi_full.sql:608` | 🟢 `VERIFIED` |
| `BR-MED-002` | Mã Quản lý Nội bộ SKU Duy nhất | `BRQ-006` | `FR-CAT-02` | `US-CAT-01` | `ProductDAO.existsBySku()`, `AdminServlet.java:504` | 🟢 `VERIFIED` |
| `BR-MED-003` | Mã Vạch Barcode Không Trùng lặp | `BRQ-006` | `FR-CAT-02` | `US-CAT-01` | `ProductDAO.existsByBarcode()`, `AdminServlet.java:509`| 🟢 `VERIFIED` |
| `BR-MED-004` | Quản lý Số Đăng ký Lưu hành Hợp pháp | `BRQ-004` | `FR-CAT-02` | `US-CAT-01` | `Product.java:152`, `db_vi_full.sql:602` | 🟢 `VERIFIED` |
| `BR-MED-005` | Khai báo Hoạt chất Chính & Hàm lượng | `BRQ-004` | `FR-CAT-02` | `US-CAT-01` | `ProductDAO.java:242`, `products.jsp` | 🟢 `VERIFIED` |
| `BR-MED-006` | Liên kết Nhóm Dược lý Đang Hoạt động | `BRQ-004` | `FR-CAT-01` | `US-CAT-03` | `AdminServlet.java:498`, `CategoryDAO.java` | 🟢 `VERIFIED` |
| `BR-MED-007` | Cấm Bán Online Thuốc Kê đơn (Rx) & Hạn chế | `BRQ-005` | `FR-ECO-01` | `US-ECO-01` | `CartServlet.java:130-140`, `Product.java:231` | 🟢 `VERIFIED` |
| `BR-MED-008` | Đơn vị Bán lẻ Cơ bản & Quy cách Cố định | `BRQ-006` | `FR-CAT-02` | `US-CAT-01` | `db_vi_full.sql:609`, `AdminServlet.java:512` | 🟢 `VERIFIED` |
| `BR-MED-009` | Khóa Niêm yết Giá Bán Lẻ tại Quầy POS | `BRQ-022` | `FR-POS-01` | `US-POS-01` | `PosDAO.java:235`, `db_vi_full.sql:623` | 🟢 `VERIFIED` |
| `BR-MED-010` | Tách biệt Danh mục và Tồn kho Ban đầu | `BRQ-011` | `FR-PUR-02` | `US-PUR-02` | `products` schema (no stock col), `GoodsReceiptDAO` | 🟢 `VERIFIED` |
| `BR-MED-011` | Tính toán Tồn kho Khả dụng Động | `BRQ-017` | `FR-INV-01` | `US-INV-01` | `ProductDAO.BASE_COLS`, `InventoryDAO.ALLOCATABLE` | 🟢 `VERIFIED` |
| `BR-MED-012` | Phân định Trạng thái Vòng đời Dược phẩm | `BRQ-007` | `FR-CAT-02` | `US-CAT-02` | `products.status`, `Product.java` | 🟢 `VERIFIED` |
| `BR-MED-013` | Điều kiện Ngừng kinh doanh (Soft Delete)| `BRQ-007` | `FR-CAT-02` | `US-CAT-02` | `AdminServlet.java:464`, `ProductDAO.deactivate()` | 🟢 `VERIFIED` |
| `BR-MED-014` | Khôi phục Trạng thái Kinh doanh | `BRQ-007` | `FR-CAT-02` | `US-CAT-02` | `AdminServlet.java:472`, `ProductDAO.activate()` | 🟢 `VERIFIED` |
| `BR-MED-015` | Nghiêm cấm Xóa Cứng Vĩnh viễn Dược phẩm | `BRQ-007` | `FR-CAT-02` | `US-CAT-02` | `FOREIGN KEY ... ON DELETE RESTRICT` | 🟢 `VERIFIED` |
| `BR-MED-016` | Kiểm thực Toàn vẹn Dữ liệu Đầu vào | `BRQ-006` | `FR-CAT-02` | `US-CAT-01` | `AdminServlet.validateProduct()` | 🟢 `VERIFIED` |
| `BR-MED-017` | Ràng buộc Bán Thuốc Kê đơn tại Quầy POS | `BRQ-023` | `FR-POS-03` | `US-POS-03` | `PosDAO.java:160, 245-255`, `prescriptions` | 🟢 `VERIFIED` |
| `BR-MED-018` | Chặn Bán Thuốc Hạn chế tại POS Tiêu chuẩn| `BRQ-004` | `FR-POS-01` | `US-POS-01` | `PosDAO.java:231 (RESTRICTED_NOT_ALLOWED)` | 🟡 `PARTIAL` |
| `BR-MED-019` | Tự động Thu hồi Thuốc Khỏi Giỏ hàng | `BRQ-005` | `FR-ECO-02` | `US-ECO-02` | `CartServlet.java:125-145` | 🟡 `PARTIAL` |
| `BR-MED-020` | Phân quyền Thao tác Dữ liệu Gốc Dược phẩm | `BRQ-001` | `FR-SYS-05` | `US-CAT-01` | `AdminServlet.requireAdmin()`, `04_ROLES...` | 🟢 `VERIFIED` |
| `BR-MED-021` | Xử lý Thu hồi Thuốc Khẩn cấp | `BRQ-015` | `FR-INV-02` | `US-INV-02` | `InventoryDAO.java:232` (Khóa batch `BI_KHOA`) | 🟡 `PARTIAL` |
| `BR-MED-022` | Quản lý Hình ảnh & Tra cứu Y tế Mở rộng | `BRQ-004` | `FR-ECO-01` | `US-ECO-01` | `Product.getImagePath()`, `product_catalog_details`| 🟡 `PARTIAL` |
| `BR-MED-023` | Cơ chế Quy đổi Đơn vị Bán lẻ Đa tầng | `BRQ-017` | `FR-CAT-04` | N/A | `OQ-BRQ-03` (Chưa có UI POS đa đơn vị) | ⚪ `PENDING` |
| `BR-MED-024` | Đồng bộ Cơ sở Dữ liệu Dược Quốc gia | `BRQ-034` | `FR-EXT-03` | N/A | `OQ-BRQ-05` (Mô phỏng XML/JSON) | ⚪ `PENDING` |

---

## 16. CÂU HỎI MỞ & LỊCH SỬ THAY ĐỔI (OPEN QUESTIONS & CHANGE HISTORY)

### 16.1. Bảng Theo dõi Câu hỏi Nghiệp vụ Mở (Open Questions)

| Mã câu hỏi | Nội dung câu hỏi nghiệp vụ | Hiện trạng mã nguồn & Đề xuất giải pháp | Trạng thái |
| :--- | :--- | :--- | :---: |
| **OQ-MED-01** | **Bán lẻ cắt liều (Hộp sang Vỉ/Viên):** Nhà thuốc có nhu cầu cấu hình bảng tỷ lệ quy đổi tự động giữa Hộp, Vỉ và Viên trên cùng một SKU hay không? | Hiện tại hệ thống yêu cầu khai báo 2 SKU khác nhau nếu bán cả Hộp và Vỉ. Đề xuất: Giữ nguyên cơ chế này trong v1.0 để đảm bảo số liệu kho FEFO đơn giản, chính xác. Bổ sung bảng phụ `product_units` trong Phase 2. | `PENDING CONFIRMATION` |
| **OQ-MED-02** | **Xác thực hình ảnh Đơn thuốc tại Quầy POS:** Khi bán thuốc Rx, có bắt buộc Dược sĩ phải chụp ảnh đơn thuốc bằng camera máy tính/điện thoại để đính kèm vào hóa đơn hay không? | Hiện tại `PosDAO` chỉ ghi nhận text: Họ tên Bác sĩ và Cơ sở khám chữa bệnh. Đề xuất: Trong v1.0 chấp nhận nhập text để tối ưu tốc độ bán hàng tại quầy; bổ sung tính năng upload ảnh đơn thuốc trong Phase 2. | `PENDING CONFIRMATION` |
| **OQ-MED-03** | **Thuốc hạn chế / Kiểm soát đặc biệt (`HAN_CHE`):** Nhà thuốc tư nhân trong dự án có được cấp phép kinh doanh thuốc gây nghiện, hướng thần không? | `PosDAO` đang từ chối bán thẳng nhóm này (`RESTRICTED_NOT_ALLOWED`). Đề xuất: Tiếp tục chặn nhóm này tại POS quầy thường cho đến khi xây dựng xong phân hệ Sổ theo dõi thuốc kiểm soát đặc biệt riêng biệt. | `APPROVED BY ARCHITECT` |
| **OQ-MED-04** | **Cập nhật giá bán hàng loạt (Bulk Price Update):** Chủ quán có cần chức năng import file Excel để cập nhật lại giá bán lẻ hàng loạt cho hàng ngàn mặt hàng thuốc không? | Hiện tại cập nhật từng sản phẩm qua form `/admin?action=product-edit`. Đề xuất: Bổ sung tính năng Import/Export Excel qua thư viện Apache POI trong Phase 2. | `PENDING CONFIRMATION` |

### 16.2. Lịch sử Thay đổi Tài liệu (Revision History)

| Phiên bản | Ngày cập nhật | Người thực hiện | Nội dung thay đổi chi tiết | Trạng thái phê duyệt |
| :---: | :---: | :--- | :--- | :---: |
| **v1.0** | 31/10/2026 | Senior Business Analyst, Pharmacy Domain Analyst & Software Architect | Khởi tạo hoàn chỉnh tài liệu `07_MEDICINE_RULES.md` theo chuẩn cấu trúc 15 phần; ban hành 24 Quy tắc nghiệp vụ chuyên sâu `BR-MED-001` $\rightarrow$ `BR-MED-024`; thiết lập ma trận truy vết RTM đối chiếu với mã nguồn `Pharma_Flow-main`, CSDL `db_vi_full.sql` và các văn bản pháp luật Y tế Việt Nam. | `APPROVED` |

