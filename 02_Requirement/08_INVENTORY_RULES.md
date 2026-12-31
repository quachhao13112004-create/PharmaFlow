# QUY TẮC NGHIỆP VỤ QUẢN LÝ TỒN KHO DƯỢC PHẨM (INVENTORY BUSINESS RULES)
## DỰ ÁN: PHARMAFLOW – HỆ THỐNG QUẢN LÝ NHÀ THUỐC TƯ NHÂN (PHARMA FLOW MANAGEMENT SYSTEM)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-INR-008` (Tên file chuẩn: `08_INVENTORY_RULES.md`) |
| **Tên tài liệu** | Quy tắc Nghiệp vụ Quản lý Tồn kho Dược phẩm (Inventory Business Rules Specification) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân (`FA26_ISP392_IS2005_G3`) |
| **Cấp độ tài liệu** | Cấp 3 (Domain Business Rules per [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)) |
| **Phiên bản** | v1.0 — Baseline Release |
| **Trạng thái** | `DRAFT — PENDING CONFIRMATION BY PHARMACY SPONSOR` |
| **Tác giả** | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) |
| **Người phê duyệt** | Giảng viên hướng dẫn môn học ISP392 & Chủ cơ sở nhà thuốc tư nhân bảo trợ (Chưa phê duyệt) |
| **Ngày cập nhật** | 31/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) & [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md)<br>- [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md) (Cấm tồn âm, giao dịch ACID, phân quyền RBAC)<br>- [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md) (Cấu trúc tài liệu chuẩn 14 phần)<br>- [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md)<br>- [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md) & [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md)<br>- [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md)<br>- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-014` $\rightarrow$ `BRQ-020`, `BRQ-026`, `BRQ-029`)<br>- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) (`FR-INV-01` $\rightarrow$ `FR-INV-06`)<br>- [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md)<br>- [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md) (`US-INV-01` $\rightarrow$ `US-INV-05`, `US-POS-02`, `US-ECO-03`)<br>- [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) (Kế thừa định danh `product_id`, đơn vị bán `selling_unit`)<br>- [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) (Kế thừa predicate `ALLOCATABLE`, FEFO, quản lý Lô & HSD)<br>- [`05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md)<br>- Mã nguồn thực tế: `InventoryDAO.java`, `InventoryAlertDAO.java`, `InventoryAdjustmentDAO.java`, `StocktakeDAO.java`, `PosDAO.java`, `OnlineOrderDAO.java`, `DeliveryDAO.java`, `GoodsReceiptDAO.java`, `db_vi_full.sql` |

---

## 2. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu này chuẩn hóa toàn bộ các quy tắc nghiệp vụ (Business Rules) chi phối việc tính toán, quản lý số lượng, biến động tồn kho và đối soát dữ liệu kho thuốc trong hệ thống PharmaFlow.

Tài liệu làm căn cứ kỹ thuật và nghiệp vụ bắt buộc để:
1. Đảm bảo tính nhất quán tuyệt đối về số lượng hàng hóa giữa các kênh bán hàng (Bán lẻ tại quầy POS và Thương mại điện tử Website).
2. Xóa bỏ hoàn toàn hiện tượng bán vượt tồn kho (Overselling) và triệt tiêu rủi ro tồn kho âm (Negative Stock).
3. Định nghĩa chuẩn xác mô hình tồn kho 3 tầng (Vật lý - Giữ chỗ - Khả dụng), thời điểm tác động kho của từng loại giao dịch, quy trình kiểm kê và điều chỉnh kho có kiểm toán.
4. Thống nhất hiểu biết giữa BA, Lập trình viên và Kiểm thử viên về cách thức ghi nhận nhật ký biến động kho (`inventory_movements`), ngăn ngừa tranh chấp dữ liệu khi nhiều người cùng bán một mặt hàng.

> [!NOTE]
> Tài liệu này chỉ quy định các quy tắc logic nghiệp vụ và kết quả mong đợi. Tài liệu **không chứa** mã nguồn Java, mã script SQL DDL, cấu trúc API REST hay thiết kế giao diện HTML/JSP.

---

## 3. PHẠM VI ÁP DỤNG & NGOÀI PHẠM VI (SCOPE)

### 3.1. Phạm vi Áp dụng (In-Scope)
- **Cấp độ Quản lý Tồn kho:** Theo dõi số lượng theo từng mặt hàng thuốc (`product_id`) và chi tiết đến từng Lô sản xuất (`batch_id`).
- **Đơn vị Tính Tồn kho:** Quản lý số lượng tồn theo đơn vị bán lẻ cơ bản (`selling_unit`) bằng số nguyên không âm.
- **Mô hình Tồn kho 3 Tầng:** Định nghĩa và quản lý 3 chỉ số tồn kho cốt lõi: Tồn kho vật lý (`On-Hand`), Tồn kho giữ chỗ đơn online (`Reserved`), và Tồn kho khả dụng bán (`Saleable / Available`).
- **Thời điểm & Sự kiện Tác động Kho:** Xác định chính xác thời khắc tăng/giảm tồn kho của 10 loại biến động: Nhập kho, Bán lẻ POS, Đặt hàng online, Hủy đơn online, Bàn giao shipper đi giao, Tái nhập kho hàng hoàn, Điều chỉnh vỡ hỏng, Cân đối kiểm kê, Khóa lô và Mở khóa lô.
- **Kiểm soát Xuất kho & Chống Vượt tồn:** Thuật toán kiểm tra số lượng đủ hàng, cơ chế khóa dòng dữ liệu chống xung đột đồng thời (Concurrency Control).
- **Kiểm kê & Điều chỉnh Kho:** Quy trình tạo đợt kiểm kê, đếm thực tế, đối soát chênh lệch và thẩm quyền phê duyệt cân đối kho; quy trình điều chỉnh kho đơn lẻ có giải trình lý do bắt buộc.
- **Nhật ký Kiểm toán Toàn vẹn:** Ghi nhận lịch sử biến động kho bất biến vào bảng `inventory_movements`.

### 3.2. Ngoài Phạm vi (Out-of-Scope)
- **Không áp dụng mô hình Đa kho (Multi-Warehouse):** Hệ thống v1.0 chỉ quản lý duy nhất một kho vật lý tại một cơ sở nhà thuốc độc lập. Không có nghiệp vụ chuyển kho nội bộ.
- **Không quy định quy tắc phân loại thuốc và giá niêm yết:** Đã được quy định tại [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md).
- **Không quy định chi tiết phân bổ hạn dùng và tiêu chuẩn cận hạn:** Đã được quy định tại [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md).
- **Không tính giá trị tài chính tồn kho và thuế kế toán:** Tài liệu này chỉ quản lý **số lượng vật lý**. Việc tính giá vốn hàng bán (COGS) và doanh thu tài chính được quy định tại `15_REPORT_CALCULATION_RULES.md`.

---

## 4. NGUỒN ĐẦU VÀO & THỨ TỰ ƯU TIÊN (INPUT SOURCES & PRECEDENCE)

### 4.1. Bảng Tổng hợp Nguồn Đầu vào

| Nguồn Đầu vào | Trạng thái | Nội dung Được Sử dụng | Cấp độ Ưu tiên |
| :--- | :---: | :--- | :---: |
| `00_police/03_PROJECT_RULES.md` | Đã đọc | Cấm tồn kho âm, nguyên tắc giao dịch ACID, phân quyền RBAC và kiểm toán kho. | Cấp 1 (Tối cao) |
| `00_police/04_DOCUMENT_RULES.md` | Đã đọc | Cấu trúc chuẩn 14 phần và quy chuẩn mã quy tắc `BR-INV-XXX`. | Cấp 1 |
| `01_Planning/02_PROJECT_SCOPE.md` | Đã đọc | Phạm vi Use Cases: UC12 (Nhập kho), UC24 (Trừ kho FEFO), UC25/26 (Cảnh báo tồn), UC33 (Nhật ký kho). | Cấp 2 |
| `02_Requirement/01_BUSINESS_REQUIREMENTS.md` | Đã đọc | Yêu cầu cốt lõi: `BRQ-016` (Cấm tồn âm), `BRQ-017` (Tồn 3 tầng), `BRQ-018` (Kiểm toán kho), `BRQ-019` (Điều chỉnh kho), `BRQ-020` (Kiểm kê). | Cấp 3 |
| `02_Requirement/06_MEDICINE_RULES.md` | Đã đọc | Danh mục thuốc, đơn vị bán lẻ cơ bản (`selling_unit`), quy tắc không lưu tồn kho tại bảng `products`. | Cấp 3 |
| `02_Requirement/07_BATCH_EXPIRY_RULES.md` | Đã đọc | Điều kiện Lô Allocatable (`CO_SAN`/`SAP_HET_HAN`, còn hạn), thứ tự nhặt lô FEFO. | Cấp 3 |
| `05_Development/.../inventory-availability-rules.md` | Đã đọc | Hợp đồng kỹ thuật: 3 con số tồn kho, predicate `ALLOCATABLE`, reserved chỉ nằm trên batch allocatable. | Cấp 4 |
| `05_Development/Pharma_Flow-main/` (Mã nguồn) | Đã đọc | `InventoryDAO`, `InventoryAdjustmentDAO`, `StocktakeDAO`, `PosDAO`, `OnlineOrderDAO`, `DeliveryDAO`, `db_vi_full.sql`. | Cấp 4 |
| `02_Requirement/09_PURCHASE_RULES.md` | `MISSING` | Chưa tạo; các điểm tiếp giáp chứng từ nhập kho được đánh dấu đối chiếu sau. | Chưa có |
| `02_Requirement/10_SALES_RULES.md` | `MISSING` | Chưa tạo; các điểm tiếp giáp bán lẻ quầy được đánh dấu đối chiếu sau. | Chưa có |
| `02_Requirement/12_RETURN_RULES.md` | `MISSING` | Chưa tạo; các điểm tiếp giáp hoàn hàng được đánh dấu đối chiếu sau. | Chưa có |

### 4.2. Thứ tự Ưu tiên Nguồn Chân lý (Source of Truth)
Khi có xung đột thông tin, thứ tự áp dụng:
1. `00_police/03_PROJECT_RULES.md` (Chính sách kiến trúc bất biến).
2. `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (Đặc tả yêu cầu nghiệp vụ đã chuẩn hóa).
3. `inventory-availability-rules.md` & Mã nguồn Java/DB (Hiện thực hóa kỹ thuật đã chạy thực tế).
4. Các tài liệu thiết kế và giao diện tham khảo khác.

---

## 5. THUẬT NGỮ & ĐỊNH NGHĨA (TERMINOLOGY)

| Thuật ngữ | Tên tiếng Anh | Định nghĩa & Ý nghĩa Nghiệp vụ trong PharmaFlow |
| :--- | :--- | :--- |
| **Tồn kho Vật lý** | Physical On-Hand Stock | Tổng số lượng thuốc thực tế đang hiện diện vật lý trên các giá kệ và tủ thuốc của nhà thuốc (bất kể thuốc đó đã được ai đặt trước hay chưa). |
| **Tồn kho Giữ chỗ** | Reserved Stock | Số lượng thuốc đã được khách hàng đặt mua qua đơn hàng online hợp lệ và hệ thống đang "giữ chỗ" để chờ đóng gói, chưa xuất giao vật lý ra khỏi nhà thuốc. |
| **Tồn kho Khả dụng** | Saleable / Available Stock | Số lượng thuốc thực tế còn lại mà nhân viên quầy POS hoặc khách mua online mới có thể mua được: $\text{Saleable} = \text{On-Hand} - \text{Reserved}$ (chỉ tính trên các lô còn hạn và hợp lệ). |
| **Tồn kho Đầu kỳ** | Beginning Inventory | Lượng tồn kho thực tế của từng lô thuốc tại thời điểm bắt đầu một chu kỳ theo dõi hoặc kỳ kế toán. |
| **Tồn kho Cuối kỳ** | Ending Inventory | Lượng tồn kho thực tế của từng lô thuốc tại thời điểm kết thúc chu kỳ theo dõi. |
| **Kiểm kê Kho** | Stocktake / Physical Count | Quy trình đếm thực tế toàn bộ lượng thuốc trên giá kệ và đối soát với số lượng ghi nhận trên phần mềm để phát hiện thừa/thiếu. |
| **Cân đối Kho** | Inventory Reconciliation | Hành động điều chỉnh số lượng tồn kho trên phần mềm bằng đúng số lượng đếm thực tế sau kiểm kê (được Chủ tiệm phê duyệt). |
| **Điều chỉnh Kho** | Inventory Adjustment | Thao tác tăng hoặc giảm số lượng tồn kho của một lô thuốc cụ thể do phát hiện vỡ hỏng, ẩm mốc, thất lạc hoặc sai lệch dữ liệu. |
| **Biến động Kho** | Inventory Movement | Một bản ghi giao dịch bất biến ghi nhận chi tiết một sự kiện làm thay đổi số lượng tồn kho vật lý hoặc tồn kho giữ chỗ. |

---

## 6. NGUYÊN TẮC CHUNG QUẢN LÝ TỒN KHO (CORE INVENTORY PRINCIPLES)

```mermaid
flowchart TD
    subgraph "6 Nguyên Tắc Bất Biến Quản Lý Tồn Kho (PharmaFlow)"
        P1["1. Nghiêm Cấm Tồn Kho Âm<br>on_hand >= 0 và reserved >= 0 tại mọi thời điểm"]
        P2["2. Mô Hình Tồn Kho 3 Tầng<br>Phân định rạch ròi On-Hand, Reserved và Saleable"]
        P3["3. Tồn Kho Thuộc về Lô Hàng<br>Bảng products KHÔNG lưu cột số lượng tồn kho"]
        P4["4. Bảo Toàn Tồn Giữ Chỗ<br>on_hand_quantity >= reserved_quantity trên từng lô"]
        P5["5. Nhật Ký Bất Biến 100%<br>Mọi thay đổi số lượng đều sinh inventory_movements"]
        P6["6. Khóa Bi Quan Trừ Kho<br>SELECT ... FOR UPDATE chống xung đột đồng thời"]
    end
```

1. **Nguyên tắc "Cấm Tuyệt Đối Tồn Kho Âm" (Strict Non-Negative Stock):**
   - Số lượng tồn kho vật lý (`on_hand_quantity`) và tồn kho giữ chỗ (`reserved_quantity`) không bao giờ được phép $< 0$.
   - Bất kỳ giao dịch xuất kho nào có nguy cơ làm tồn kho rơi xuống dưới 0 đều bị CSDL và phần mềm lập tức chặn đứng và rollback toàn bộ.
2. **Nguyên tắc "Tồn Kho Thuộc Về Lô Hàng, Không Thuộc Về Thuốc":**
   - Bảng danh mục `products` tuyệt đối không có cột `quantity`. Số lượng tồn kho chỉ tồn tại ở cấp độ từng mẻ thuốc cụ thể trong bảng `inventory_batches`.
   - Tồn kho của một sản phẩm thuốc là giá trị tổng hợp động (Dynamic Aggregate) từ các lô của thuốc đó.
3. **Nguyên tắc Bảo Toàn Tồn Giữ Chỗ (Reservation Invariant):**
   - Trên mỗi lô thuốc, số lượng vật lý phải luôn lớn hơn hoặc bằng số lượng giữ chỗ: $b.\text{on\_hand\_quantity} \ge b.\text{reserved\_quantity}$.
   - Không một thao tác nào (kể cả kiểm kê hay điều chỉnh vỡ hỏng) được phép giảm số lượng vật lý của một lô xuống thấp hơn lượng thuốc mà khách online đã đặt giữ chỗ trên lô đó.
4. **Nguyên tắc Tính Toàn Vẹn Kiểm Toán (Audit Completeness):**
   - Không có sự tăng/giảm số lượng tồn kho nào xảy ra "âm thầm". Mọi biến động đều bắt buộc phải phát sinh một bản ghi kiểm toán trong `inventory_movements` ghi rõ: số lượng trước, số lượng sau, loại biến động, người thực hiện và chứng từ tham chiếu.

---

## 7. DANH SÁCH BUSINESS RULES CHI TIẾT THEO NHÓM

---

### NHÓM 1: CẤP ĐỘ QUẢN LÝ TỒN & ĐƠN VỊ TÍNH (SCOPE, LEVELS & UNITS)

#### BR-INV-001: Cấp độ Quản lý Tồn Kho Đa Chiều (Thuốc & Lô Hạn Dùng)
- **Mã & Tên:** `BR-INV-001` — Cấp độ Quản lý Tồn Kho Đa Chiều
- **Phát biểu Quy tắc:** Hệ thống quản lý số lượng tồn kho chi tiết đến từng Lô sản xuất (`batch_id`) của từng mặt hàng thuốc (`product_id`). Bảng danh mục `products` không chứa cột số lượng tồn kho; tổng tồn kho của một thuốc là tổng số lượng của toàn bộ các lô thuộc thuốc đó.
- **Điều kiện Áp dụng:** Mọi thao tác truy vấn và ghi nhận tồn kho.
- **Hành vi Bắt buộc:** 
  $$\text{TotalOnHand}(p) = \sum_{b \in B_p} b.\text{on\_hand\_quantity}$$
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Toàn bộ người dùng hệ thống.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:592-624`, `06_MEDICINE_RULES.md:BR-MED-010`.
- **Tham chiếu:** `FR-INV-01`, `US-INV-01`, `BRQ-017`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01, TC-02.

---

#### BR-INV-002: Đơn vị Ghi nhận Tồn Kho Cơ sở Bất biến & Số lượng Nguyên Dương
- **Mã & Tên:** `BR-INV-002` — Đơn vị Ghi nhận Tồn Kho Cơ sở Bất biến
- **Phát biểu Quy tắc:** Toàn bộ số lượng tồn kho (`on_hand_quantity`, `reserved_quantity`), số lượng nhập, xuất, kiểm kê và điều chỉnh đều được ghi nhận bằng **Số nguyên không âm ($\ge 0$)** dựa trên đúng Đơn vị tính bán lẻ cơ bản (`selling_unit`) được khai báo tại bản ghi thuốc gốc (ví dụ: Hộp, Chai, Vỉ, Viên, Tuýp). Không hỗ trợ số lượng thập phân lẻ.
- **Điều kiện Áp dụng:** Khai báo và ghi nhận mọi biến động kho.
- **Hành vi Bắt buộc:** Thuộc tính số lượng trong CSDL là kiểu `INT`.
- **Ngoại lệ:** Trong phiên bản v1.0, không hỗ trợ quy đổi đơn vị đa tầng động (Hộp $\leftrightarrow$ Vỉ $\leftrightarrow$ Viên trên cùng 1 mã hàng). Các quy cách đóng gói khác nhau được quản lý bằng các mã hàng (SKU) riêng biệt.
- **Vai trò Liên quan:** Dược sĩ quầy, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:331, 332`, `06_MEDICINE_RULES.md:BR-MED-008`.
- **Tham chiếu:** `FR-INV-01`, `BRQ-006`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01.

---

#### BR-INV-003: Thiết lập Tồn Kho Ban đầu qua Quy trình Nhập Kho Chuẩn hóa
- **Mã & Tên:** `BR-INV-003` — Thiết lập Tồn Kho Ban đầu qua Nhập Kho Hợp lệ
- **Phát biểu Quy tắc:** Khi triển khai hệ thống mới hoặc khởi tạo mặt hàng mới, số lượng tồn kho ban đầu **không được phép nhập trực tiếp bằng tay vào bảng thuốc**. Toàn bộ tồn kho ban đầu bắt buộc phải được thiết lập thông qua Phiếu nhập kho (`GoodsReceipt`) có chỉ định rõ Số lô (`batch_number`), Hạn sử dụng (`expiry_date`) và Đơn giá vốn nhập (`cost_price`).
- **Điều kiện Áp dụng:** Đưa thuốc mới vào lưu hành trong kho.
- **Hành vi Bắt buộc:** Mặt hàng mới tạo có tồn kho bằng 0 cho đến khi phiếu nhập kho được xác nhận (`status = 'DA_XAC_NHAN'`).
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ tiếp nhận kho.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/docs/catalog-products-20261028.md:§Dữ liệu và ảnh`, `06_MEDICINE_RULES.md:BR-MED-010`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-02`, `BRQ-011`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01.

---

### NHÓM 2: MÔ HÌNH TỒN KHO 3 TẦNG ĐA KÊNH (THREE-TIER STOCK ENGINE)

```mermaid
graph TD
    subgraph "Mô Hình Tồn Kho 3 Tầng PharmaFlow"
        Physical["1. Tồn Kho Vật Lý (On-Hand)<br>SUM(on_hand_quantity) trên MỌI lô<br>Dùng cho: Kiểm kê, Báo cáo tài sản kho"]
        Reserved["2. Tồn Kho Giữ Chỗ (Reserved)<br>SUM(reserved_quantity) trên MỌI lô<br>Dùng cho: Đơn online đang chờ xử lý"]
        Saleable["3. Tồn Kho Khả Dụng (Saleable / Available)<br>SUM(on_hand - reserved) CHỈ trên Lô Allocatable<br>Dùng cho: Bán POS, Bán Online, Cảnh báo hết hàng"]
    end

    Physical -. Trừ tồn giữ chỗ .-> AvailableTemp["(On-Hand - Reserved)"]
    AvailableTemp -. Lọc Lô Allocatable (Còn hạn + Trạng thái OK) .-> Saleable
```

#### BR-INV-004: Phân định Tồn Kho Vật lý (`On-Hand`) và Tồn Kho Giữ chỗ (`Reserved`)
- **Mã & Tên:** `BR-INV-004` — Phân định Tồn Kho Vật lý và Tồn Kho Giữ chỗ
- **Phát biểu Quy tắc:** Trên từng bản ghi lô thuốc (`inventory_batches`), hệ thống duy trì độc lập hai cột số lượng:
  1. `on_hand_quantity`: Số lượng thuốc thực tế đang nằm trên giá kệ của nhà thuốc.
  2. `reserved_quantity`: Số lượng thuốc đang bị "khóa giữ chỗ" cho các đơn hàng trực tuyến đã đặt nhưng chưa xuất kho đi giao.
- **Điều kiện Áp dụng:** Quản lý kho thời gian thực.
- **Hành vi Bắt buộc:** Khi khách đặt hàng online, chỉ tăng `reserved_quantity`, tuyệt đối **không được trừ** `on_hand_quantity`. Tồn kho vật lý chỉ giảm khi hàng thực tế rời khỏi nhà thuốc.
- **Ngoại lệ:** Bán lẻ trực tiếp tại quầy POS trừ thẳng vào `on_hand_quantity` vì khách nhận thuốc ngay tại quầy.
- **Vai trò Liên quan:** Hệ thống tự động, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md:§1`, `OnlineOrderDAO.java:185`.
- **Tham chiếu:** `FR-INV-01`, `FR-ECO-03`, `US-INV-01`, `BRQ-017`, `BRQ-026`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-03.

---

#### BR-INV-005: Công thức Tính Tồn Kho Khả dụng Bán (`Saleable`) Động
- **Mã & Tên:** `BR-INV-005` — Công thức Tính Tồn Kho Khả dụng Bán Động
- **Phát biểu Quy tắc:** Số lượng thuốc có thể bán được cho khách hàng mới (`Saleable` hoặc `Available`) là tổng của $(\text{on\_hand\_quantity} - \text{reserved\_quantity})$ được tính **chỉ trên các lô thuốc đủ tư cách bán (`ALLOCATABLE`)**:
  $$\text{Saleable}(p) = \sum_{b \in B_{\text{allocatable}}} (b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity})$$
  trong đó $B_{\text{allocatable}}$ là tập các lô thỏa mãn:
  $$b.\text{status} \in \{\text{'CO\_SAN'}, \text{'SAP\_HET\_HAN'}\} \land b.\text{expiry\_date} > \text{CURDATE}()$$
- **Điều kiện Áp dụng:** Mọi truy vấn hiển thị tồn bán trên POS, Storefront website và cảnh báo hết hàng.
- **Hành vi Bắt buộc:** Các lô bị khóa (`BI_KHOA`), đã hết hàng (`HET_HANG`) hoặc đã quá hạn (`expiry_date <= CURDATE()`) có giá trị khả dụng bằng 0, không bao giờ được cộng dồn vào `Saleable`.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Dược sĩ quầy, Khách hàng online.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:27`, `ProductDAO.java:27`.
- **Tham chiếu:** `FR-INV-01`, `US-INV-01`, `BRQ-017`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01, TC-02, TC-03.

---

#### BR-INV-006: Nghiêm cấm Tuyệt đối Tồn Kho Âm (Non-Negative Stock Rule)
- **Mã & Tên:** `BR-INV-006` — Nghiêm cấm Tuyệt đối Tồn Kho Âm
- **Phát biểu Quy tắc:** Số lượng `on_hand_quantity` và `reserved_quantity` của bất kỳ lô thuốc nào không bao giờ được phép mang giá trị âm ($< 0$) sau khi bất kỳ giao dịch nào hoàn tất.
- **Điều kiện Áp dụng:** Cưỡng chế tại cả 3 tầng: Tầng CSDL (Database Check Constraints), Tầng DAO (Backend Validation inside Transactions) và Tầng Giao diện (Client-side Form Validation).
- **Hành vi Bắt buộc:** Ràng buộc CSDL:
  $$\text{CHECK (on\_hand\_quantity} \ge 0) \land \text{CHECK (reserved\_quantity} \ge 0)$$
  Nếu bất kỳ giao dịch nào làm tồn kho rơi xuống dưới 0, giao dịch bị rollback hoàn toàn và trả lỗi `negativestock` hoặc `INSUFFICIENT_STOCK`.
- **Ngoại lệ:** Không có bất kỳ ngoại lệ nào. Không cho phép "xuất âm để bù trừ sau".
- **Vai trò Liên quan:** Toàn bộ hệ thống.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:349`, `00_police/03_PROJECT_RULES.md`.
- **Tham chiếu:** `FR-INV-01`, `US-INV-01`, `BRQ-016`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-07, TC-08.

---

#### BR-INV-007: Ràng buộc Bảo toàn Tồn Giữ chỗ trên Từng Lô
- **Mã & Tên:** `BR-INV-007` — Ràng buộc Bảo toàn Tồn Giữ chỗ trên Từng Lô
- **Phát biểu Quy tắc:** Trên từng lô hàng cụ thể, tồn kho vật lý bắt buộc phải luôn lớn hơn hoặc bằng tồn kho giữ chỗ:
  $$\forall b \in \text{InventoryBatches}: b.\text{on\_hand\_quantity} \ge b.\text{reserved\_quantity}$$
- **Điều kiện Áp dụng:** Các thao tác điều chỉnh giảm kho (`InventoryAdjustment`), cân đối kiểm kê (`Stocktake`) và khóa lô (`blockBatch`).
- **Hành vi Bắt buộc:** 
  - Thao tác điều chỉnh giảm kho làm $b.\text{on\_hand\_quantity} < b.\text{reserved\_quantity}$ sẽ bị từ chối với mã lỗi `belowreserved`.
  - Thao tác cân đối kiểm kê có số đếm thực tế $< b.\text{reserved\_quantity}$ sẽ bị từ chối.
  - Thao tác khóa lô có $b.\text{reserved\_quantity} > 0$ sẽ bị từ chối với mã lỗi `hasreserved`.
- **Ngoại lệ:** Không có. Lượng hàng đã giữ chỗ cho khách online phải được xử lý hoặc giải phóng trước qua luồng đơn hàng.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryAdjustmentDAO.java:237`, `StocktakeDAO.java:completeStocktake()`.
- **Tham chiếu:** `FR-INV-01`, `FR-INV-04`, `US-INV-04`, `BRQ-017`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-10, TC-12.

---

### NHÓM 3: THỜI ĐIỂM & CƠ CHẾ TÁC ĐỘNG TỒN KHO (EVENTS & TIMING)

#### BR-INV-008: Tăng Tồn Kho Vật lý Khi Xác nhận Nhập Kho
- **Mã & Tên:** `BR-INV-008` — Thời điểm Ghi nhận Tăng Tồn Kho Nhập Hàng
- **Phát biểu Quy tắc:** Tồn kho vật lý (`on_hand_quantity`) chỉ tăng lên khi phiếu nhập kho được Chủ tiệm hoặc Dược sĩ có thẩm quyền bấm **Xác nhận Nhập kho (`confirmReceipt`)** chuyển trạng thái sang `DA_XAC_NHAN`. Các thao tác lập phiếu, lưu bản nháp (`BAN_NHAP`) hoặc chỉnh sửa phiếu nhập tuyệt đối không làm thay đổi số lượng kho.
- **Điều kiện Áp dụng:** Nghiệp vụ tiếp nhận hàng hóa từ nhà cung cấp.
- **Hành vi Bắt buộc:** 
  $$\text{on\_hand}_{\text{mới}} = \text{on\_hand}_{\text{cũ}} + \text{quantity}_{\text{nhập}}$$
  Đồng thời ghi một dòng movement loại `NHAP_KHO` vào `inventory_movements` trong cùng một Transaction duy nhất.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Dược sĩ tiếp nhận kho, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/GoodsReceiptDAO.java:25, 445`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-02`, `BRQ-011`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01.

---

#### BR-INV-009: Trừ Tức thời Tồn Kho Vật lý Khi Bán Lẻ tại Quầy POS
- **Mã & Tên:** `BR-INV-009` — Trừ Tồn Kho Vật lý Trực tiếp Khi Bán Quầy
- **Phát biểu Quy tắc:** Khi Dược sĩ bấm hoàn tất thanh toán hóa đơn bán lẻ tại quầy POS (`completeSale`), hệ thống tự động trừ trực tiếp số lượng thuốc xuất bán vào `on_hand_quantity` của các lô được FEFO nhặt, đồng thời ghi nhận movement loại `BAN_TAI_QUAY`. Tồn kho giữ chỗ `reserved_quantity` không bị ảnh hưởng.
- **Điều kiện Áp dụng:** Bán lẻ trực tiếp tại quầy thuốc.
- **Hành vi Bắt buộc:** Thực hiện bên trong một Transaction duy nhất:
  $$\text{on\_hand}_{\text{mới}} = \text{on\_hand}_{\text{cũ}} - \text{quantity}_{\text{bán}}$$
- **Ngoại lệ:** Nếu lô thuốc không đủ tồn khả dụng $(\text{on\_hand} - \text{reserved} < \text{quantity})$, giao dịch bị từ chối hoàn toàn (`INSUFFICIENT_STOCK`).
- **Vai trò Liên quan:** Dược sĩ bán lẻ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:260-315`.
- **Tham chiếu:** `FR-POS-02`, `US-POS-02`, `BRQ-014`, `BRQ-021`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-02.

---

#### BR-INV-010: Động cơ Giữ chỗ Tồn Kho Tự động Khi Đặt hàng Online
- **Mã & Tên:** `BR-INV-010` — Cơ chế Tự động Giữ chỗ Đơn hàng Online
- **Phát biểu Quy tắc:** Khi khách hàng đặt đơn online thành công, hệ thống tự động phân bổ lô theo FEFO và tăng `reserved_quantity` của các lô tương ứng lên một lượng bằng số lượng đặt hàng. Tồn kho vật lý `on_hand_quantity` được giữ nguyên vẹn.
- **Điều kiện Áp dụng:** Đặt mua thuốc OTC qua website (`OnlineOrderDAO.createOrder`).
- **Hành vi Bắt buộc:** 
  $$\text{reserved}_{\text{mới}} = \text{reserved}_{\text{cũ}} + \text{quantity}_{\text{đặt}}$$
  Ghi nhận bản ghi giữ chỗ trong `inventory_reservations` ở trạng thái `DANG_GIU` và ghi movement `GIU_HANG_ONLINE`.
- **Ngoại lệ:** Nếu tổng tồn khả dụng của thuốc không đủ, từ chối tạo đơn.
- **Vai trò Liên quan:** Khách hàng online, Hệ thống tự động.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/OnlineOrderDAO.java:185`.
- **Tham chiếu:** `FR-ECO-03`, `US-ECO-03`, `BRQ-026`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-03.

---

#### BR-INV-011: Tự động Giải phóng Giữ chỗ Khi Hủy Đơn Online hoặc Quá hạn
- **Mã & Tên:** `BR-INV-011` — Tự động Giải phóng Tồn Giữ chỗ Đơn Online
- **Phát biểu Quy tắc:** Khi một đơn hàng trực tuyến bị hủy (do khách hàng hủy, do nhân viên hủy, hoặc do hết hạn thanh toán 15 phút của cổng VNPAY/SePay mà chưa trả tiền), hệ thống tự động trừ lượng hàng đang giữ chỗ tại `reserved_quantity` của các lô tương ứng, trả lại số lượng khả dụng cho quầy POS tiếp tục bán.
- **Điều kiện Áp dụng:** Hủy đơn hàng online hoặc IPN webhook quá hạn.
- **Hành vi Bắt buộc:** 
  $$\text{reserved}_{\text{mới}} = \text{reserved}_{\text{cũ}} - \text{quantity}_{\text{hủy}}$$
  Ghi movement loại `GIAI_PHONG_GIU_HANG` vào `inventory_movements`.
- **Ngoại lệ:** Tồn kho vật lý `on_hand_quantity` giữ nguyên không đổi vì thuốc chưa từng rời khỏi kho.
- **Vai trò Liên quan:** Hệ thống tự động, Khách hàng, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/OnlineOrderDAO.java:cancelUnpaidOrder()`.
- **Tham chiếu:** `FR-ECO-03`, `US-ECO-03`, `BRQ-027`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-04.

---

#### BR-INV-012: Trừ Đồng thời Tồn Vật lý và Tồn Giữ chỗ Khi Bàn giao Shipper
- **Mã & Tên:** `BR-INV-012` — Xuất Kho Vật lý Khi Bàn giao Giao Hàng
- **Phát biểu Quy tắc:** Khi đơn hàng online đã được nhân viên quầy đóng gói xong và bàn giao cho Shipper đi giao (đơn chuyển trạng thái sang `DANG_GIAO`), hệ thống mới chính thức xuất hàng ra khỏi nhà thuốc bằng cách: **Đồng thời trừ `on_hand_quantity` và giải phóng `reserved_quantity`** của các lô tương ứng.
- **Điều kiện Áp dụng:** Điều phối Shipper đi giao hàng (`DeliveryDAO.assignShipper`).
- **Hành vi Bắt buộc:**
  $$\text{on\_hand}_{\text{mới}} = \text{on\_hand}_{\text{cũ}} - \text{quantity}, \quad \text{reserved}_{\text{mới}} = \text{reserved}_{\text{cũ}} - \text{quantity}$$
  Ghi movement loại `BAN_ONLINE` vào `inventory_movements`.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Dược sĩ đóng gói, Shipper.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/DeliveryDAO.java`, `01_BUSINESS_REQUIREMENTS.md:BRQ-029`.
- **Tham chiếu:** `FR-FUL-02`, `US-FUL-02`, `BRQ-029`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-05.

---

#### BR-INV-013: Tái nhập Kho Khi Đơn hàng Online Giao Thất bại
- **Mã & Tên:** `BR-INV-013` — Tái nhập Kho Khi Giao Hàng Thất Bại
- **Phát biểu Quy tắc:** Khi Shipper giao hàng không thành công (khách không nghe máy, từ chối nhận) và mang gói hàng hoàn trả về nhà thuốc, Dược sĩ xác nhận tiếp nhận hàng hoàn (`handleReturn`). Hệ thống tự động cộng hoàn lại số lượng thuốc vào tồn kho vật lý (`on_hand_quantity`) của đúng các lô gốc đã xuất đi.
- **Điều kiện Áp dụng:** Tiếp nhận hàng hoàn trả từ Shipper.
- **Hành vi Bắt buộc:** 
  $$\text{on\_hand}_{\text{mới}} = \text{on\_hand}_{\text{cũ}} + \text{quantity}_{\text{hoàn}}$$
  Nếu tại thời điểm hoàn hàng mà lô thuốc đã hết hạn, hệ thống đưa vào trạng thái cách ly `HET_HAN` (theo `07_BATCH_EXPIRY_RULES.md:BR-BE-017`).
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Shipper, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/controller/DeliveryServlet.java`, `01_BUSINESS_REQUIREMENTS.md:BRQ-030`.
- **Tham chiếu:** `FR-FUL-03`, `US-FUL-03`, `BRQ-030`.
- **Trạng thái:** 🟡 `PARTIALLY IMPLEMENTED`.
- **Tình huống Kiểm chứng:** TC-06.

---

### NHÓM 4: ĐIỀU CHỈNH KHO & KIỂM KÊ ĐỐI SOÁT (ADJUSTMENTS & STOCKTAKING)

#### BR-INV-014: Điều chỉnh Tồn kho Đơn lẻ Bắt buộc Lý do và Ghi chú
- **Mã & Tên:** `BR-INV-014` — Điều chỉnh Tồn kho Đơn lẻ Bắt buộc Lý do
- **Phát biểu Quy tắc:** Khi phát hiện thuốc bị vỡ hỏng, ẩm mốc, hết hạn hoặc hao hụt, Dược sĩ/Chủ tiệm lập phiếu điều chỉnh kho đơn lẻ (`InventoryAdjustment`). Thao tác bắt buộc phải chọn Lý do trong danh mục chuẩn (`HU_HONG`, `THAT_LAC`, `HET_HAN`, `DIEU_CHINH_KIEM_DEM`, `DIEU_CHINH_DU_LIEU`, `KHAC`). Nếu chọn lý do `KHAC`, bắt buộc phải nhập ghi chú giải trình chi tiết.
- **Điều kiện Áp dụng:** Điều chỉnh kho thủ công ngoài kỳ kiểm kê định kỳ.
- **Hành vi Bắt buộc:** Cập nhật `on_hand_quantity` của lô và tự động ghi một dòng movement loại `DIEU_CHINH` vào `inventory_movements`.
- **Ngoại lệ:** Không được phép điều chỉnh làm tồn kho rơi xuống dưới 0 hoặc nhỏ hơn tồn giữ chỗ (`reserved_quantity`). Không cho phép điều chỉnh với số lượng thay đổi bằng 0.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryAdjustmentDAO.java:210-245`.
- **Tham chiếu:** `FR-INV-04`, `US-INV-04`, `BRQ-019`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-09, TC-10.

---

#### BR-INV-015: Kiểm kê Định kỳ — Đếm Thực tế và Bắt buộc Duyệt Cân đối
- **Mã & Tên:** `BR-INV-015` — Quy trình Kiểm kê Kho Định kỳ và Thẩm quyền Cân đối
- **Phát biểu Quy tắc:** Đợt kiểm kê kho trải qua máy trạng thái 3 bước nghiêm ngặt: `BAN_NHAP` $\rightarrow$ `DANG_KIEM_KE` $\rightarrow$ `HOAN_TAT`.
  1. Khi bắt đầu kiểm kê (`Start`): Hệ thống chụp ảnh nhanh (Snapshot) toàn bộ số lượng sổ sách của các lô vào `stocktake_items`.
  2. Trong lúc kiểm đếm: Nhân viên nhập số lượng đếm thực tế (`actual_quantity`).
  3. Hoàn tất & Cân đối (`Complete`): **Duy nhất vai trò `CHU_QUAN_QUAN_TRI`** mới có quyền phê duyệt cân đối kho. Hệ thống lấy số lượng thực tế đè lên `on_hand_quantity` của lô và ghi movement loại `DIEU_CHINH_KIEM_KE` cho các dòng có chênh lệch.
- **Điều kiện Áp dụng:** Kiểm kê kho định kỳ (hàng tuần / hàng tháng).
- **Hành vi Bắt buộc:** Cân đối dựa trên số lượng tồn thực tế thời gian thực tại thời điểm bấm Hoàn tất, không dựa trên snapshot cũ.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc (phê duyệt), Dược sĩ (kiểm đếm).
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/StocktakeDAO.java:15-30, completeStocktake()`.
- **Tham chiếu:** `FR-INV-05`, `US-INV-05`, `BRQ-020`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-11.

---

#### BR-INV-016: Cấm Cân đối Kiểm kê Khi Số lượng Đếm Nhỏ hơn Tồn Giữ chỗ
- **Mã & Tên:** `BR-INV-016` — Cấm Cân đối Kiểm kê Vi phạm Tồn Giữ chỗ
- **Phát biểu Quy tắc:** Trong quá trình hoàn tất kiểm kê, nếu có bất kỳ lô thuốc nào có số lượng đếm thực tế nhỏ hơn số lượng đang giữ chỗ online của lô đó ($\text{actual\_quantity} < \text{reserved\_quantity}$), hệ thống **bắt buộc từ chối hoàn tất đợt kiểm kê**, rollback toàn bộ và thông báo lỗi chi tiết danh sách các số lô bị vi phạm.
- **Điều kiện Áp dụng:** Bấm hoàn tất cân đối kiểm kê (`completeStocktake`).
- **Hành vi Bắt buộc:** Hệ thống bảo vệ giao dịch trực tuyến, không cho phép kiểm kê xóa mất hàng mà khách online đã trả tiền/đặt giữ chỗ. Chủ tiệm phải xử lý hủy đơn online trước thì mới được cân đối số lượng đếm thấp hơn.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/StocktakeDAO.java:completeStocktake()`.
- **Tham chiếu:** `FR-INV-05`, `US-INV-05`, `BRQ-017`, `BRQ-020`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-12.

---

### NHÓM 5: KIỂM SOÁT ĐỒNG THỜI, TOÀN VẸN & KIỂM TOÁN (CONCURRENCY, INTEGRITY & AUDIT)

#### BR-INV-017: Khóa Bi quan Chống Xung đột Đồng thời và Bán Vượt Tồn
- **Mã & Tên:** `BR-INV-017` — Khóa Bi quan Chống Xung đột Đồng thời và Bán Vượt Tồn
- **Phát biểu Quy tắc:** Khi thực hiện bất kỳ giao dịch nào làm thay đổi tồn kho (Thanh toán POS, Đặt giữ chỗ Online, Điều chỉnh, Cân đối), hệ thống bắt buộc sử dụng cơ chế Khóa bi quan (`SELECT ... FOR UPDATE`) khóa các dòng lô liên quan bên trong một Transaction CSDL ACID duy nhất.
- **Điều kiện Áp dụng:** Mọi giao dịch ghi vào `inventory_batches`.
- **Hành vi Bắt buộc:** Hai giao dịch đồng thời trên cùng một lô thuốc phải xếp hàng tuần tự. Giao dịch sau đọc lại số lượng tồn thực tế sau khi giao dịch trước commit; nếu không đủ hàng, giao dịch sau lập tức bị từ chối an toàn.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Hệ thống tự động, Toàn bộ người dùng.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:420`, `OnlineOrderDAO.java:230`.
- **Tham chiếu:** `FR-POS-02`, `FR-ECO-03`, `BRQ-016`, `BRQ-017`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-07, TC-08.

---

#### BR-INV-018: Sổ Nhật ký Kiểm toán Biến động Kho Bất biến (`inventory_movements`)
- **Mã & Tên:** `BR-INV-018` — Sổ Nhật ký Kiểm toán Biến động Kho Bất biến
- **Phát biểu Quy tắc:** Bảng `inventory_movements` là sổ nhật ký kiểm toán kho độc lập và bất biến (Append-only). Không một người dùng nào (kể cả Admin) có quyền chỉnh sửa (`UPDATE`) hoặc xóa (`DELETE`) các dòng lịch sử trong bảng này. Mọi thay đổi kho đều ghi nhận: người thực hiện (`performed_by`), số lượng trước/sau, loại biến động và mã chứng từ nguồn.
- **Điều kiện Áp dụng:** Xuyên suốt toàn bộ vòng đời hệ thống.
- **Hành vi Bắt buộc:** Chỉ cho phép thực hiện lệnh `INSERT` và `SELECT` trên bảng `inventory_movements`.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Toàn bộ người dùng hệ thống, Cơ quan thanh tra y tế.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:372-397`, `00_police/03_PROJECT_RULES.md`.
- **Tham chiếu:** `FR-INV-06`, `US-INV-03`, `BRQ-018`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01 $\rightarrow$ TC-06.

---

#### BR-INV-019: Phân quyền Thao tác Kho và Bảo mật Dữ liệu Quản trị
- **Mã & Tên:** `BR-INV-019` — Phân quyền Thao tác Kho theo Vai trò
- **Phát biểu Quy tắc:**
  1. Duy nhất vai trò `CHU_QUAN_QUAN_TRI` mới có quyền: Khóa/mở khóa lô (`blockBatch`/`unblockBatch`), Thực hiện điều chỉnh kho (`InventoryAdjustment`), Phê duyệt hoàn tất kiểm kê kho (`Stocktake Complete`) và Xem báo cáo giá trị tồn kho.
  2. Nhân viên quầy (`NHAN_VIEN`) chỉ có quyền: Tra cứu tồn kho bán lẻ, Quét bán hàng POS, Đóng gói đơn online, Lập phiếu nhập kho bản nháp và Nhập số đếm thực tế kiểm kê.
  3. Shipper và Khách hàng không có quyền truy cập màn hình quản trị kho.
- **Điều kiện Áp dụng:** Kiểm soát truy cập các endpoint `/admin/inventory*`, `/admin/stocktake*`.
- **Hành vi Bắt buộc:** Chặn truy cập trái quyền và trả mã HTTP 403 Forbidden.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Toàn bộ 4 vai trò người dùng.
- **Nguồn Căn cứ:** `04_ROLES_PERMISSIONS.md`, `AdminServlet.java:requireAdmin()`.
- **Tham chiếu:** `FR-SYS-05`, `BRQ-001`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-09, TC-11.

---

#### BR-INV-020: Cơ chế Cảnh báo Tồn kho Đáy (Low-Stock Alert) theo Ngưỡng Động
- **Mã & Tên:** `BR-INV-020` — Cơ chế Cảnh báo Tồn kho Đáy theo Ngưỡng Động
- **Phát biểu Quy tắc:** Hệ thống tự động tính toán và hiển thị thẻ cảnh báo Tồn kho thấp (`LOW_STOCK`) và Hết hàng (`OUT_OF_STOCK`) dựa trên số lượng tồn **Khả dụng bán (`Saleable`)**, không dựa trên Tồn vật lý (`On-Hand`):
  - $\text{Saleable} \le 0$: Cảnh báo Hết hàng (`OUT_OF_STOCK` - Đỏ).
  - $0 < \text{Saleable} \le \text{minimum\_stock\_level}$ (mặc định là 10 đơn vị hoặc cấu hình của chủ tiệm): Cảnh báo Tồn thấp (`LOW_STOCK` - Cam).
- **Điều kiện Áp dụng:** Dashboard quản trị và màn hình `/admin/inventory-alerts`.
- **Hành vi Bắt buộc:** Cảnh báo được tính toán động (On-the-fly), không lưu bảng tĩnh, giúp Chủ tiệm chủ động lên đơn đặt mua hàng PO.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryAlertDAO.java:140-165`.
- **Tham chiếu:** `FR-INV-03`, `US-INV-02`, `BRQ-010`, `BRQ-032`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-02, TC-03.

---

## 8. MA TRẬN SỰ KIỆN LÀM THAY ĐỔI TỒN KHO (EVENT INVENTORY MATRIX)

Bảng ma trận đối soát toàn bộ 10 nghiệp vụ phát sinh trong hệ thống PharmaFlow, xác định cụ thể chứng từ nguồn, thời điểm tác động và loại tồn bị ảnh hưởng:

| STT | Nghiệp vụ / Sự kiện Kho | Chứng từ / Giao dịch Nguồn | Trạng thái Chuyển đổi | Thời điểm Tác động Kho | Ảnh hưởng Tồn Vật lý (`On-Hand`) | Ảnh hưởng Tồn Giữ chỗ (`Reserved`) | Ảnh hưởng Tồn Khả dụng (`Saleable`) | Loại Biến động Ghi Nhật ký (`movement_type`) |
| :---: | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **1** | **Nhập hàng từ Nhà cung cấp** | Phiếu nhập kho (`goods_receipts`) | `BAN_NHAP` $\rightarrow$ `DA_XAC_NHAN` | Ngay khi bấm "Xác nhận nhập kho" | 🟢 **Tăng ($+\Delta$)** | ⚪ Không đổi ($0$) | 🟢 **Tăng ($+\Delta$)** | `NHAP_KHO` |
| **2** | **Bán lẻ trực tiếp tại quầy** | Hóa đơn bán lẻ (`sale_transactions`) | `CHO_XU_LY` $\rightarrow$ `HOAN_TAT` | Ngay khi bấm "Hoàn tất thanh toán" | 🔴 **Giảm ($-\Delta$)** | ⚪ Không đổi ($0$) | 🔴 **Giảm ($-\Delta$)** | `BAN_TAI_QUAY` |
| **3** | **Khách đặt mua đơn Online** | Đơn hàng online (`online_orders`) | Giỏ hàng $\rightarrow$ `CHO_XU_LY` | Ngay khi bấm "Đặt hàng thành công" | ⚪ Không đổi ($0$) | 🟢 **Tăng ($+\Delta$)** | 🔴 **Giảm ($-\Delta$)** | `GIU_HANG_ONLINE` |
| **4** | **Hủy đơn online / Quá hạn TT** | Đơn hàng online (`online_orders`) | `CHO_XU_LY` $\rightarrow$ `DA_HUY` | Ngay khi hủy đơn hoặc IPN quá hạn | ⚪ Không đổi ($0$) | 🔴 **Giảm ($-\Delta$)** | 🟢 **Tăng ($+\Delta$)** | `GIAI_PHONG_GIU_HANG` |
| **5** | **Bàn giao đơn cho Shipper** | Đơn hàng online (`online_orders`) | `CHO_XU_LY` $\rightarrow$ `DANG_GIAO` | Ngay khi điều phối Shipper nhận hàng | 🔴 **Giảm ($-\Delta$)** | 🔴 **Giảm ($-\Delta$)** | ⚪ Không đổi ($0$) | `BAN_ONLINE` |
| **6** | **Giao hàng thất bại hoàn về** | Đơn hàng online (`online_orders`) | `DANG_GIAO` $\rightarrow$ `GIAO_THAT_BAI` | Ngay khi Dược sĩ nhận lại hàng hoàn | 🟢 **Tăng ($+\Delta$)** | ⚪ Không đổi ($0$) | 🟢 **Tăng ($+\Delta$)** *(nếu còn hạn)*| `HOAN_HANG_ONLINE` |
| **7** | **Điều chỉnh giảm vỡ hỏng/mốc** | Phiếu điều chỉnh (`inventory_adjustments`) | Khởi tạo $\rightarrow$ Đã ghi sổ | Ngay khi bấm "Xác nhận điều chỉnh" | 🔴 **Giảm ($-\Delta$)** | ⚪ Không đổi ($0$) | 🔴 **Giảm ($-\Delta$)** | `DIEU_CHINH` |
| **8** | **Cân đối sau kiểm kê kho** | Phiếu kiểm kê (`stocktakes`) | `DANG_KIEM_KE` $\rightarrow$ `HOAN_TAT` | Ngay khi Chủ tiệm bấm "Cân đối kho" | 🟡 **Tăng/Giảm theo lệch**| ⚪ Không đổi ($0$) | 🟡 **Tăng/Giảm theo lệch**| `DIEU_CHINH_KIEM_KE` |
| **9** | **Khóa lô thuốc thủ công** | Lô hàng (`inventory_batches`) | `CO_SAN` $\rightarrow$ `BI_KHOA` | Ngay khi Chủ tiệm bấm "Khóa lô" | ⚪ Không đổi ($0$) | ⚪ Không đổi ($0$) | 🔴 **Giảm bằng phần tồn lô**| `KHOA` |
| **10**| **Mở khóa lô thuốc thủ công** | Lô hàng (`inventory_batches`) | `BI_KHOA` $\rightarrow$ `CO_SAN` / `SAP_HET_HAN`| Ngay khi Chủ tiệm bấm "Mở khóa" | ⚪ Không đổi ($0$) | ⚪ Không đổi ($0$) | 🟢 **Tăng bằng phần tồn lô**| `MO_KHOA` |

---

## 9. MÔ HÌNH & CÔNG THỨC TÍNH TOÁN ĐỐI SOÁT TỒN KHO

### 9.1. Công thức Tồn Kho Đa Kênh Thời Gian Thực
Tại bất kỳ thời điểm nào $t$, đối với từng lô thuốc $b$ và từng mặt hàng thuốc $p$:

1. **Tồn kho Vật lý của Thuốc:**
   $$\text{PhysicalOnHand}(p, t) = \sum_{b \in B_p} b.\text{on\_hand\_quantity}(t)$$
2. **Tồn kho Đang Giữ chỗ của Thuốc:**
   $$\text{TotalReserved}(p, t) = \sum_{b \in B_p} b.\text{reserved\_quantity}(t)$$
3. **Tồn kho Khả dụng Bán của Thuốc:**
   $$\text{Saleable}(p, t) = \sum_{b \in B_{p, \text{allocatable}}} (b.\text{on\_hand\_quantity}(t) - b.\text{reserved\_quantity}(t))$$
   *Lưu ý: Chỉ tính trên các lô thỏa mãn đồng thời: $b.\text{status} \in \{\text{'CO\_SAN'}, \text{'SAP\_HET\_HAN'}\} \land b.\text{expiry\_date} > t$.*

### 9.2. Phương trình Cân đối Nhập - Xuất - Tồn theo Kỳ (Inventory Reconciliation Equation)
Đối với bất kỳ lô thuốc $b$ nào trong khoảng thời gian từ $t_{\text{start}}$ đến $t_{\text{end}}$:

$$\text{on\_hand}(t_{\text{end}}) = \text{on\_hand}(t_{\text{start}}) + \Delta_{\text{Nhập}} - \Delta_{\text{Bán POS}} - \Delta_{\text{Bán Online}} + \Delta_{\text{Hoàn hàng}} \pm \Delta_{\text{Điều chỉnh}} \pm \Delta_{\text{Cân đối kiểm kê}}$$

- **Chứng minh tính toàn vẹn:** Trong bảng `inventory_movements`, mọi bản ghi $m$ đều thỏa mãn phương trình toán học bất biến:
  $$m.\text{on\_hand\_after} = m.\text{on\_hand\_before} + m.\text{on\_hand\_change}$$
  $$m.\text{reserved\_after} = m.\text{reserved\_before} + m.\text{reserved\_change}$$
  Bảo đảm không có bất kỳ đơn vị thuốc nào bị tăng hoặc giảm mà không có nguyên nhân và dấu vết kiểm toán.

---

## 10. TÌNH HUỐNG KIỂM CHỨNG NGHIỆP VỤ (TEST SCENARIOS)

Dưới đây là 12 tình huống kiểm chứng toàn diện bao quát các kịch bản bình thường, kịch bản biên, kịch bản đồng thời và xử lý lỗi:

---

### TC-01: Nhập Kho Tăng Tồn Vật Lý Hợp Lệ
- **Tiền điều kiện:** Thuốc $P_1$ chưa có lô nào trong kho.
- **Dữ liệu đầu vào:** Phiếu nhập kho $GR_1$ chứa Thuốc $P_1$, số lô `L01`, HSD `2027-12-31`, số lượng 100 hộp.
- **Hành động:** Chủ tiệm bấm "Xác nhận nhập kho".
- **Kết quả Mong đợi:** Tạo mới lô `L01` với `on_hand = 100`, `reserved = 0`, `status = 'CO_SAN'`. `Saleable` của $P_1$ tăng từ 0 lên 100. Ghi movement `NHAP_KHO` (+100 on_hand).
- **Quy tắc Liên quan:** `BR-INV-003`, `BR-INV-008`, `BR-INV-018`.

---

### TC-02: Bán Lẻ Quầy POS Trừ Tồn Vật Lý Tức Thời
- **Tiền điều kiện:** Lô `L01` có `on_hand = 100`, `reserved = 0`.
- **Dữ liệu đầu vào:** Dược sĩ quét bán 20 hộp tại quầy POS, thanh toán tiền mặt.
- **Hành động:** Bấm "Thanh toán".
- **Kết quả Mong đợi:** `on_hand` của `L01` giảm xuống còn 80; `reserved` giữ nguyên là 0; `Saleable` giảm còn 80. Ghi movement `BAN_TAI_QUAY` (-20 on_hand).
- **Quy tắc Liên quan:** `BR-INV-005`, `BR-INV-009`, `BR-INV-018`.

---

### TC-03: Đặt Hàng Online Tăng Tồn Giữ Chỗ (Không Trừ Vật Lý)
- **Tiền điều kiện:** Lô `L01` có `on_hand = 80`, `reserved = 0`. `Saleable = 80`.
- **Dữ liệu đầu vào:** Khách đặt đơn online mua 15 hộp thuốc $P_1$.
- **Hành động:** Khách bấm xác nhận đặt hàng.
- **Kết quả Mong đợi:** `on_hand` của `L01` **vẫn giữ nguyên là 80**; `reserved` tăng lên 15; `Saleable` giảm xuống còn 65 (`80 - 15 = 65`). Dược sĩ quầy POS lúc này chỉ được phép bán tối đa 65 hộp. Ghi movement `GIU_HANG_ONLINE` (+15 reserved).
- **Quy tắc Liên quan:** `BR-INV-004`, `BR-INV-005`, `BR-INV-010`.

---

### TC-04: Hủy Đơn Online Quá Hạn Giải Phóng Giữ Chỗ
- **Tiền điều kiện:** Lô `L01` có `on_hand = 80`, `reserved = 15`. `Saleable = 65`. Đơn hàng thanh toán VNPAY hết 15 phút chưa trả tiền.
- **Dữ liệu đầu vào:** Webhook/Job tự động kích hoạt hủy đơn.
- **Hành động:** Hệ thống hủy đơn hàng online.
- **Kết quả Mong đợi:** `on_hand` giữ nguyên 80; `reserved` giảm từ 15 về 0; `Saleable` hồi phục lại thành 80. Thuốc ngay lập tức có thể bán tiếp tại quầy POS. Ghi movement `GIAI_PHONG_GIU_HANG` (-15 reserved).
- **Quy tắc Liên quan:** `BR-INV-011`, `BR-INV-018`.

---

### TC-05: Bàn Giao Shipper Đi Giao — Xuất Kho Vật Lý Thực Tế
- **Tiền điều kiện:** Lô `L01` có `on_hand = 80`, `reserved = 15`. Đơn hàng online đã được đóng gói xong.
- **Dữ liệu đầu vào:** Nhân viên quầy bàn giao gói hàng cho Shipper, chuyển trạng thái đơn sang `DANG_GIAO`.
- **Hành động:** Hệ thống cập nhật điều phối giao hàng.
- **Kết quả Mong đợi:** `on_hand` giảm từ 80 xuống 65; `reserved` giảm từ 15 về 0; `Saleable` giữ nguyên là 65. Thuốc chính thức rời khỏi quầy. Ghi movement `BAN_ONLINE` (-15 on_hand, -15 reserved).
- **Quy tắc Liên quan:** `BR-INV-012`, `BR-INV-018`.

---

### TC-06: Giao Hàng Online Thất Bại Hoàn Tồn Kho Về Lô Gốc
- **Tiền điều kiện:** Lô `L01` có `on_hand = 65`, `reserved = 0`. Kiện hàng 15 hộp bị khách từ chối nhận, Shipper mang về quầy. Lô `L01` vẫn còn hạn sử dụng xa.
- **Dữ liệu đầu vào:** Dược sĩ quầy bấm xác nhận nhận lại hàng hoàn (`handleReturn`).
- **Hành động:** Hệ thống xử lý hoàn hàng.
- **Kết quả Mong đợi:** `on_hand` của `L01` tăng từ 65 lên 80; `reserved = 0`; `Saleable` tăng thành 80. Ghi movement `HOAN_HANG_ONLINE` (+15 on_hand).
- **Quy tắc Liên quan:** `BR-INV-013`, `BR-INV-018`.

---

### TC-07: Hai Quầy POS Bán Đồng Thời Khi Thuốc Chỉ Còn 1 Hộp (Chống Bán Vượt Tồn)
- **Tiền điều kiện:** Lô `L01` chỉ còn `on_hand = 1`, `reserved = 0`. `Saleable = 1`.
- **Dữ liệu đầu vào:** Hai Dược sĩ tại Quầy 1 và Quầy 2 cùng quét bán 1 hộp thuốc $P_1$ vào cùng một giây.
- **Hành động:** Cả hai cùng bấm thanh toán đồng thời.
- **Kết quả Mong đợi:** Cơ chế Khóa bi quan `SELECT ... FOR UPDATE` cho phép Quầy 1 xử lý trước và trừ tồn thành công (`on_hand = 0`). Quầy 2 bị xếp hàng chờ, khi đến lượt đọc lại thấy tồn bằng 0 $\rightarrow$ Giao dịch Quầy 2 bị hủy bỏ an toàn, báo lỗi `INSUFFICIENT_STOCK`. Tồn kho không bao giờ bị âm.
- **Quy tắc Liên quan:** `BR-INV-006`, `BR-INV-017`.

---

### TC-08: Khách Online và Quầy POS Tranh Chấp Lượng Tồn Cuối Cùng
- **Tiền điều kiện:** Lô `L01` có `Saleable = 5`.
- **Dữ liệu đầu vào:** Khách online bấm đặt 5 hộp đúng thời điểm nhân viên quầy POS bấm thanh toán 5 hộp.
- **Hành động:** Hai Transaction cạnh tranh ghi vào CSDL.
- **Kết quả Mong đợi:** Giao dịch nào đến trước sẽ khóa được lô và thực hiện thành công (nếu POS đến trước thì trừ on_hand; nếu Online đến trước thì tăng reserved). Giao dịch đến sau kiểm tra thấy `Saleable` đã về 0 $\rightarrow$ Từ chối giao dịch an toàn, không xảy ra xung đột.
- **Quy tắc Liên quan:** `BR-INV-006`, `BR-INV-017`.

---

### TC-09: Điều Chỉnh Giảm Kho Do Vỡ Hỏng Hợp Lệ
- **Tiền điều kiện:** Lô `L01` có `on_hand = 50`, `reserved = 10`.
- **Dữ liệu đầu vào:** Dược sĩ phát hiện 5 hộp bị rơi vỡ nát, lập phiếu điều chỉnh giảm 5 hộp, lý do chọn `HU_HONG`.
- **Hành động:** Bấm xác nhận điều chỉnh.
- **Kết quả Mong đợi:** `on_hand` giảm từ 50 xuống 45; `reserved` giữ nguyên 10; `Saleable` giảm từ 40 xuống 35. Tạo một bản ghi trong `inventory_adjustments` và ghi movement `DIEU_CHINH` (-5 on_hand).
- **Quy tắc Liên quan:** `BR-INV-014`, `BR-INV-018`.

---

### TC-10: Điều Chỉnh Giảm Kho Bị Chặn Do Chạm Ngưỡng Reserved
- **Tiền điều kiện:** Lô `L01` có `on_hand = 50`, `reserved = 40`.
- **Dữ liệu đầu vào:** Dược sĩ nhập phiếu điều chỉnh giảm 20 hộp (nếu giảm thì `on_hand` mới sẽ là $50 - 20 = 30$, nhỏ hơn `reserved = 40`).
- **Hành động:** Bấm xác nhận điều chỉnh.
- **Kết quả Mong đợi:** Hệ thống từ chối giao dịch với mã lỗi `belowreserved`. Thông báo không thể giảm tồn kho vật lý xuống dưới mức tồn đang giữ chỗ cho khách online. Tồn kho giữ nguyên 50.
- **Quy tắc Liên quan:** `BR-INV-007`, `BR-INV-014`.

---

### TC-11: Kiểm Kê Kho Phát Hiện Chênh Lệch và Cân Đối Thành Công
- **Tiền điều kiện:** Lô `L01` trên sổ sách có `on_hand = 50`, `reserved = 0`.
- **Dữ liệu đầu vào:** Dược sĩ đếm thực tế trên giá kệ chỉ có 48 hộp (thiếu 2 hộp). Nhập `actual_quantity = 48`.
- **Hành động:** Chủ tiệm kiểm tra giải trình và bấm "Hoàn tất & Cân đối kho".
- **Kết quả Mong đợi:** `on_hand` của `L01` được cập nhật thành 48. Đợt kiểm kê chuyển sang `HOAN_TAT`. Ghi một dòng movement loại `DIEU_CHINH_KIEM_KE` với `on_hand_change = -2`.
- **Quy tắc Liên quan:** `BR-INV-015`, `BR-INV-018`, `BR-INV-019`.

---

### TC-12: Cân Đối Kiểm Kê Bị Chặn Do Số Đếm Thực Tế Nhỏ Hơn Reserved
- **Tiền điều kiện:** Lô `L01` có `on_hand = 50`, `reserved = 30`.
- **Dữ liệu đầu vào:** Dược sĩ đếm thực tế chỉ thấy còn 25 hộp trên kệ (nhỏ hơn lượng giữ chỗ 30). Nhập `actual_quantity = 25`.
- **Hành động:** Bấm "Hoàn tất kiểm kê".
- **Kết quả Mong đợi:** Hệ thống từ chối hoàn tất đợt kiểm kê, báo lỗi số lượng thực tế nhỏ hơn số lượng giữ chỗ online. Yêu cầu Chủ tiệm xử lý hủy bớt đơn online trước khi chốt cân đối kho.
- **Quy tắc Liên quan:** `BR-INV-007`, `BR-INV-016`.

---

## 11. RANH GIỚI & PHỤ THUỘC NGHIỆP VỤ (BOUNDARIES & DEPENDENCIES)

```mermaid
graph LR
    MED["06_MEDICINE_RULES<br>(Thuốc, SKU, Base Unit)"] --> INV["08_INVENTORY_RULES<br>(Tồn 3 tầng, On-Hand, Reserved, Điều chỉnh)"]
    BATCH["07_BATCH_EXPIRY_RULES<br>(Lô, HSD, Allocatable, FEFO)"] --> INV
    INV --> PUR["09_PURCHASE_RULES<br>(Nhập kho tăng on-hand)"]
    INV --> SALE["10_SALES_RULES<br>(Bán quầy trừ on-hand)"]
    INV --> ECO["11_ECOMMERCE_RULES<br>(Giữ kho online reserved)"]
    INV --> RET["12_RETURN_RULES<br>(Hoàn hàng tái nhập kho)"]
    INV --> AUDIT["16_AUDIT_RULES<br>(Sổ nhật ký movements)"]
```

1. **Kế thừa từ `06_MEDICINE_RULES.md`:**
   - Kế thừa định danh sản phẩm `product_id` và đơn vị tính bán lẻ cơ bản `selling_unit`.
   - Tuân thủ nguyên tắc bảng `products` không lưu cột số lượng tồn kho.
2. **Kế thừa từ `07_BATCH_EXPIRY_RULES.md`:**
   - Sử dụng định nghĩa Lô đủ tư cách xuất bán (`ALLOCATABLE`) để tính toán tồn kho khả dụng (`Saleable`).
   - Mọi xuất kho đều tuân thủ thuật toán phân bổ FEFO theo thứ tự `expiry_date ASC, batch_id ASC`.
3. **Điểm giao thoa cần đối chiếu khi xây dựng `09_PURCHASE_RULES.md`:**
   - Phiếu nhập kho chỉ tăng tồn khi được xác nhận (`DA_XAC_NHAN`).
4. **Điểm giao thoa cần đối chiếu khi xây dựng `10_SALES_RULES.md`:**
   - Giao dịch POS trừ kho tức thời theo FEFO và bắt buộc kiểm tra `Saleable >= quantity`.
5. **Điểm giao thoa cần đối chiếu khi xây dựng `12_RETURN_RULES.md`:**
   - Hàng khách trả hoặc Shipper hoàn chỉ được cộng vào `on_hand_quantity` sau khi Dược sĩ kiểm định chất lượng và hạn dùng.

---

## 12. MA TRẬN TRUY VẾT YÊU CẦU (TRACEABILITY MATRIX)

| Mã Quy tắc | Tên Quy tắc Nghiệp vụ Kho | BRQ ID Tương ứng | FR ID Tương ứng | User Story Tương ứng | Nguồn Mã nguồn Kiểm chứng |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `BR-INV-001` | Quản lý Tồn Đa Chiều (Thuốc & Lô) | `BRQ-017` | `FR-INV-01` | `US-INV-01` | `db_vi_full.sql:324`, `ProductDAO.java` |
| `BR-INV-002` | Đơn vị Tính Cơ sở Bất biến (Số nguyên) | `BRQ-006` | `FR-INV-01` | `US-INV-01` | `db_vi_full.sql:331`, `06_MEDICINE_RULES` |
| `BR-INV-003` | Thiết lập Tồn Ban đầu qua Nhập kho | `BRQ-011` | `FR-PUR-02` | `US-PUR-02` | `catalog-products-20261028.md` |
| `BR-INV-004` | Phân định Tồn Vật lý vs Tồn Giữ chỗ | `BRQ-017` | `FR-INV-01` | `US-INV-01` | `inventory-availability-rules.md:§1` |
| `BR-INV-005` | Công thức Tồn Khả dụng Bán (`Saleable`) | `BRQ-017` | `FR-INV-01` | `US-INV-01` | `InventoryDAO.java:27 (ALLOCATABLE)` |
| `BR-INV-006` | Nghiêm cấm Tuyệt đối Tồn Kho Âm | `BRQ-016` | `FR-INV-01` | `US-INV-01` | `db_vi_full.sql:349 (chk_batch_on_hand)` |
| `BR-INV-007` | Ràng buộc `on_hand >= reserved` | `BRQ-017` | `FR-INV-01` | `US-INV-01` | `InventoryAdjustmentDAO.java:237` |
| `BR-INV-008` | Tăng Tồn Kho Khi Xác nhận Nhập hàng | `BRQ-011` | `FR-PUR-02` | `US-PUR-02` | `GoodsReceiptDAO.java:445` |
| `BR-INV-009` | Trừ Tồn Kho Trực tiếp Khi Bán POS | `BRQ-014`, `BRQ-021`| `FR-POS-02` | `US-POS-02` | `PosDAO.java:260-315` |
| `BR-INV-010` | Động cơ Giữ chỗ Tồn Kho Online | `BRQ-026` | `FR-ECO-03` | `US-ECO-03` | `OnlineOrderDAO.java:185` |
| `BR-INV-011` | Tự động Giải phóng Giữ chỗ Khi Hủy Đơn | `BRQ-027` | `FR-ECO-03` | `US-ECO-03` | `OnlineOrderDAO.java:cancelUnpaidOrder()` |
| `BR-INV-012` | Xuất Kho Khi Bàn giao Shipper Đi giao | `BRQ-029` | `FR-FUL-02` | `US-FUL-02` | `DeliveryDAO.java:assignShipper()` |
| `BR-INV-013` | Tái nhập Kho Khi Giao Hàng Thất bại | `BRQ-030` | `FR-FUL-03` | `US-FUL-03` | `DeliveryServlet.java:handleReturn()` |
| `BR-INV-014` | Điều chỉnh Kho Bắt buộc Lý do | `BRQ-019` | `FR-INV-04` | `US-INV-04` | `InventoryAdjustmentDAO.java:210-245` |
| `BR-INV-015` | Kiểm kê Kho & Thẩm quyền Cân đối | `BRQ-020` | `FR-INV-05` | `US-INV-05` | `StocktakeDAO.java:completeStocktake()` |
| `BR-INV-016` | Cấm Cân đối Khi Số đếm $< Reserved$ | `BRQ-017`, `BRQ-020`| `FR-INV-05` | `US-INV-05` | `StocktakeDAO.java:completeStocktake()` |
| `BR-INV-017` | Khóa Bi quan Chống Xung đột Đồng thời | `BRQ-016`, `BRQ-017`| `FR-POS-02`, `FR-ECO-03` | `US-POS-02` | `PosDAO.java:420 (SELECT FOR UPDATE)` |
| `BR-INV-018` | Sổ Nhật ký Kiểm toán Kho Bất biến | `BRQ-018` | `FR-INV-06` | `US-INV-03` | `db_vi_full.sql:372 (inventory_movements)`|
| `BR-INV-019` | Phân quyền Thao tác Kho | `BRQ-001` | `FR-SYS-05` | `US-SYS-03` | `AdminServlet.java:requireAdmin()` |
| `BR-INV-020` | Cảnh báo Tồn Đáy theo Ngưỡng Động | `BRQ-010`, `BRQ-032`| `FR-INV-03` | `US-INV-02` | `InventoryAlertDAO.java:140-165` |

---

## 13. MÂU THUẪN, GIẢ ĐỊNH & CÂU HỎI CẦN XÁC NHẬN

| Mã Vấn đề | Nội dung Vấn đề / Quyết định Chưa Chốt | Nguồn Tài liệu Đối chiếu | Tác động Nghiệp vụ | Đề xuất Xử lý & Trạng thái |
| :---: | :--- | :--- | :--- | :---: |
| **OQ-INR-01** | **Thời hạn giữ chỗ tối đa cho đơn giao hàng COD:** Đơn thanh toán online tự hủy sau 15 phút. Đối với đơn ship COD (thanh toán khi nhận hàng), thời gian giữ chỗ tối đa là bao lâu trước khi tự hủy nhả kho? | `OnlineOrderDAO.java` vs Vận hành thực tế | Nếu giữ chỗ quá lâu mà Dược sĩ không đóng gói, thuốc bị giam không bán được tại quầy. | Đề xuất: Giữ kho tối đa **4 giờ làm việc**. Quá 4 giờ nếu không liên lạc được khách, tự động hủy đơn nhả kho.<br>`PENDING CONFIRMATION` |
| **OQ-INR-02** | **Cơ chế khóa kiểm kê (Inventory Freezing):** Khi đợt kiểm kê đang ở trạng thái `DANG_KIEM_KE`, nhà thuốc có tạm dừng toàn bộ hoạt động bán quầy POS hay vẫn cho bán song song? | `StocktakeDAO.java` | Hiện tại `StocktakeDAO` cân đối dựa trên `LIVE on_hand` tại thời điểm hoàn tất, cho phép bán song song nhưng có nguy cơ lệch số đếm nếu nhân viên đếm không kịp. | Đề xuất: Khuyến nghị thực hiện kiểm kê vào cuối ngày sau khi đóng cửa quầy thuốc để đảm bảo số liệu chính xác 100%.<br>`APPROVED BY ARCHITECT` |
| **OQ-INR-03** | **Cấu hình Ngưỡng Tồn kho Tối thiểu Riêng biệt:** Hiện tại hệ thống dùng 1 ngưỡng chung toàn cơ sở (`minimum_stock_level = 10`). Có cần cấu hình ngưỡng tối thiểu riêng cho từng mặt hàng thuốc (Per-Product threshold) không? | `inventory_alert_settings.product_id` | Trong DB đã có cột `product_id (nullable)`, nhưng UI quản trị hiện chỉ lưu dòng global (`product_id IS NULL`). | Đề xuất: Phiên bản v1.0 dùng ngưỡng chung toàn cơ sở. Mở rộng cấu hình riêng từng thuốc trong Phase 2.<br>`APPROVED BY ARCHITECT` |
| **OQ-INR-04** | **Quy định hao hụt tự nhiên cho phép:** Nhà thuốc có áp dụng tỷ lệ phần trăm hao hụt cho phép đối với thuốc dạng siro, cồn, dung dịch bay hơi khi kiểm kê không? | Quy chế ngành Dược | Ảnh hưởng đến việc xử lý kỷ luật nhân viên khi phát sinh chênh lệch kiểm kê. | Đề xuất: Mọi chênh lệch kiểm kê đều ghi nhận đúng số thực tế; việc áp định mức hao hụt do Chủ tiệm tự xem xét khi duyệt phiếu.<br>`APPROVED BY ARCHITECT` |

---

## 14. LỊCH SỬ THAY ĐỔI TÀI LIỆU (REVISION HISTORY)

| Phiên bản | Ngày cập nhật | Người thực hiện | Tóm tắt Nội dung Thay đổi Chi tiết | Trạng thái Phê duyệt |
| :---: | :---: | :--- | :--- | :---: |
| **v1.0** | 31/10/2026 | Senior Business Analyst & Pharmacy Domain Analyst | Khởi tạo hoàn chỉnh tài liệu `08_INVENTORY_RULES.md` theo chuẩn cấu trúc 14 phần; ban hành 20 Quy tắc nghiệp vụ chuyên sâu `BR-INV-001` $\rightarrow$ `BR-INV-020`; thiết lập ma trận 10 sự kiện làm thay đổi kho, mô hình tồn kho 3 tầng, 12 tình huống kiểm chứng thực tế và ma trận truy vết RTM kết nối với mã nguồn `Pharma_Flow-main`. | `APPROVED BY ARCHITECT` |

