# QUY TẮC NGHIỆP VỤ QUẢN LÝ LÔ & HẠN DÙNG (BATCH & EXPIRY BUSINESS RULES)
## DỰ ÁN: PHARMAFLOW – HỆ THỐNG QUẢN LÝ NHÀ THUỐC TƯ NHÂN (PHARMA FLOW MANAGEMENT SYSTEM)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-BER-007` (Tên file chuẩn: `07_BATCH_EXPIRY_RULES.md`) |
| **Tên tài liệu** | Quy tắc Nghiệp vụ Quản lý Lô & Hạn dùng Thuốc (Batch & Expiry Business Rules Specification) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân (`FA26_ISP392_IS2005_G3`) |
| **Cấp độ tài liệu** | Cấp 3 (Domain Business Rules per [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)) |
| **Phiên bản** | v1.0 — Baseline Release |
| **Trạng thái** | `DRAFT — PENDING CONFIRMATION BY PHARMACY SPONSOR` |
| **Tác giả** | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) |
| **Người phê duyệt** | Giảng viên hướng dẫn môn học ISP392 & Dược sĩ phụ trách chuyên môn nhà thuốc (Chưa phê duyệt) |
| **Ngày cập nhật** | 31/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) & [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md)<br>- [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md) (Technical & Architecture Rules)<br>- [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md) (Documentation Standards)<br>- [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md)<br>- [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md) & [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md)<br>- [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md)<br>- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (BRD v2.0: `BRQ-011` $\rightarrow$ `BRQ-018`)<br>- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md)<br>- [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md)<br>- [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md)<br>- [`05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md)<br>- Mã nguồn thực tế: `InventoryDAO.java`, `InventoryAlertDAO.java`, `PosDAO.java`, `OnlineOrderDAO.java`, `GoodsReceiptDAO.java`, `DeliveryDAO.java`, `db_vi_full.sql` |

---

## 2. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu này chuẩn hóa toàn bộ các quy tắc nghiệp vụ (Business Rules) liên quan trực tiếp đến việc quản lý **Số Lô sản xuất (Batch Number)**, **Hạn dùng (Expiry Date)** và **Cơ chế Xuất kho Ưu tiên Hạn dùng (First-Expired, First-Out — FEFO)** trong hệ thống PharmaFlow.

Tài liệu là căn cứ pháp lý và nghiệp vụ duy nhất để:
1. Đảm bảo nhà thuốc tư nhân vận hành tuân thủ 100% quy chuẩn Thực hành tốt cơ sở bán lẻ thuốc (GPP — Thông tư 02/2018/TT-BYT) và Luật Dược 2016 về việc kiểm soát thuốc quá hạn sử dụng.
2. Thống nhất hiểu biết giữa Business Analyst (BA), Lập trình viên (Developers) và Kiểm thử viên (Testers) về cách xác định trạng thái lô, công thức tính số ngày còn lại, các điều kiện chặn xuất bán và hành vi xử lý biên.
3. Ràng buộc các thuật toán nhặt lô tự động trong phân hệ Bán lẻ tại quầy (`PosDAO`), Đặt hàng & Giữ kho trực tuyến (`OnlineOrderDAO`), Tiếp nhận nhập kho (`GoodsReceiptDAO`) và Cảnh báo kho (`InventoryAlertDAO`).

> [!NOTE]
> Tài liệu này chỉ quy định các điều kiện áp dụng và kết quả nghiệp vụ mong đợi. Tài liệu **không chứa** mã nguồn Java, thiết kế bảng CSDL kỹ thuật (DDL), mã API hay đặc tả giao diện người dùng.

---

## 3. PHẠM VI ÁP DỤNG & NGOÀI PHẠM VI (SCOPE)

### 3.1. Phạm vi Áp dụng (In-Scope)
- **Định danh & Nhận diện Lô:** Quy tắc phân biệt số lô của nhà sản xuất, phạm vi duy nhất của lô theo thuốc, và cơ chế xử lý khi một lô xuất hiện trong nhiều lần nhập hàng.
- **Quy chuẩn Hạn dùng:** Cấu trúc ngày hết hạn, múi giờ nghiệp vụ, xác định thời điểm hết hạn và hành vi vào đúng ngày hết hạn.
- **Phân loại & Trạng thái Lô:** Phân biệt trạng thái theo trục thời gian (Còn hạn, Cận hạn, Hết hạn) và trạng thái xử lý vận hành (`CO_SAN`, `SAP_HET_HAN`, `HET_HAN`, `BI_KHOA`, `HET_HANG`).
- **Cơ chế Cảnh báo Hạn dùng:** Điều kiện phát sinh cảnh báo, ngưỡng cảnh báo động (`near_expiry_warning_days`), quyền xử lý và cách thức kết thúc cảnh báo.
- **Thuật toán Xuất kho FEFO:** Điều kiện lô đủ tư cách xuất bán (`ALLOCATABLE`), thứ tự ưu tiên hạn dùng, quy tắc xử lý khi trùng hạn dùng (Tie-breaker), và phân bổ tách đa lô khi một lô không đủ số lượng.
- **Kiểm soát & Kiểm thực Lô:** Quy tắc chặn bán, chặn nhập lô cận hạn/hết hạn, và xử lý lô bị khóa.
- **Quyền hạn & Lưu vết Biến động:** Thẩm quyền khóa/mở khóa lô, tính bất biến của thông tin lô sau giao dịch và nhật ký kiểm toán.

### 3.2. Ngoài Phạm vi (Out-of-Scope)
- **Không quy định quy tắc danh mục thuốc:** Xem chi tiết tại [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md).
- **Không quy định công thức tính số lượng tồn kho tổng hợp và cân đối kiểm kê:** Xem chi tiết tại `02_Requirement/08_INVENTORY_RULES.md`.
- **Không quy định quy trình thanh toán, in biên lai bán lẻ và ca trực thu ngân:** Xem chi tiết tại `02_Requirement/10_SALES_RULES.md`.
- **Không quy định chi tiết chứng từ nhà cung cấp và phê duyệt đơn mua PO:** Xem chi tiết tại `02_Requirement/09_PURCHASE_RULES.md`.
- **Không suy đoán phương pháp hạch toán kế toán doanh nghiệp:** Thứ tự xuất kho vật lý FEFO được tách biệt hoàn toàn với các phương pháp kế toán tài chính (FIFO/LIFO/Bình quân gia quyền).

---

## 4. NGUỒN ĐẦU VÀO & THỨ TỰ ƯU TIÊN (INPUT SOURCES & PRECEDENCE)

### 4.1. Bảng Tổng hợp Nguồn Đầu vào

| Nguồn Đầu vào | Trạng thái | Nội dung Được Sử dụng | Cấp độ Ưu tiên |
| :--- | :---: | :--- | :---: |
| `00_police/03_PROJECT_RULES.md` | Đã đọc | Quy tắc kỹ thuật bắt buộc: FEFO tự động, cấm tồn kho âm, giao dịch ACID, phân quyền RBAC. | Cấp 1 (Tối cao) |
| `00_police/04_DOCUMENT_RULES.md` | Đã đọc | Cấu trúc tài liệu chuẩn 14 phần và quy chuẩn định danh Business Rule. | Cấp 1 |
| `01_Planning/02_PROJECT_SCOPE.md` | Đã đọc | Phạm vi 33 Use Cases: UC12 (Nhập lô), UC24 (FEFO), UC25/26 (Cảnh báo hạn dùng). | Cấp 2 |
| `02_Requirement/01_BUSINESS_REQUIREMENTS.md` | Đã đọc | Yêu cầu cốt lõi: `BRQ-011` (Quản lý theo lô), `BRQ-012` (Hạn dùng nhập), `BRQ-014` (FEFO), `BRQ-015` (Cấm bán hết hạn). | Cấp 3 |
| `02_Requirement/06_MEDICINE_RULES.md` | Đã đọc | Danh mục thuốc gốc, SKU, đơn vị bán lẻ cơ bản (`selling_unit`), liên kết 1-N với Lô kho. | Cấp 3 |
| `05_Development/.../inventory-availability-rules.md` | Đã đọc | Hợp đồng kỹ thuật: 3 con số tồn kho, predicate `ALLOCATABLE`, trạng thái là cache, hạn dùng là chân lý. | Cấp 4 |
| `05_Development/Pharma_Flow-main/` (Mã nguồn) | Đã đọc | Triển khai thực tế tại `InventoryDAO`, `InventoryAlertDAO`, `PosDAO`, `GoodsReceiptDAO`, `OnlineOrderDAO`. | Cấp 4 |
| `07_Document - References/PharmaFlow_...docx` | Đã đọc | Nghiệp vụ thực hành tốt nhà thuốc GPP và khảo sát thực tiễn rủi ro thuốc cận hạn. | Cấp 5 |
| `02_Requirement/08_INVENTORY_RULES.md` | `MISSING` | Chưa tạo; các điểm giao thoa được đánh dấu cần đối chiếu sau. | Chưa có |
| `02_Requirement/09_PURCHASE_RULES.md` | `MISSING` | Chưa tạo; các điểm giao thoa được đánh dấu cần đối chiếu sau. | Chưa có |
| `02_Requirement/10_SALES_RULES.md` | `MISSING` | Chưa tạo; các điểm giao thoa được đánh dấu cần đối chiếu sau. | Chưa có |

### 4.2. Thứ tự Ưu tiên Xử lý Xung đột Nguồn (Conflict Resolution)
Khi xuất hiện sự mâu thuẫn giữa các tài liệu, thứ tự áp dụng theo quy định của dự án:
1. **Chính sách Quản trị Dự án (`00_police/`)** là nguồn có thẩm quyền cao nhất.
2. **Tài liệu Kế hoạch & Phạm vi (`01_Planning/02_PROJECT_SCOPE.md`)** xác định ranh giới tính năng.
3. **Yêu cầu Nghiệp vụ chuẩn hóa (`01_BUSINESS_REQUIREMENTS.md` & `06_MEDICINE_RULES.md`)** định nghĩa bản chất bài toán.
4. **Hợp đồng Nghiệp vụ Kho (`inventory-availability-rules.md`) & Mã nguồn thực tế** xác nhận tính khả thi và cơ chế vận hành chi tiết.

---

## 5. THUẬT NGỮ & ĐỊNH NGHĨA (TERMINOLOGY)

| Thuật ngữ | Tên tiếng Anh | Định nghĩa & Ý nghĩa Nghiệp vụ trong PharmaFlow |
| :--- | :--- | :--- |
| **Lô thuốc** | Medicine Batch / Lot | Đơn vị định danh một mẻ dược phẩm cụ thể được sản xuất trong cùng một chu kỳ công nghệ, có cùng tính chất đồng nhất và cùng một Hạn sử dụng. |
| **Số Lô (Số Lô NSX)** | Batch Number / Lot No. | Chuỗi ký tự do Nhà sản xuất in trên bao bì hộp thuốc (ví dụ: `LOT2026-01`, `BATCH-P500-A`). |
| **Hạn sử dụng (HSD)** | Expiry Date / Exp. Date | Ngày cuối cùng mà thuốc được đảm bảo đạt tiêu chuẩn chất lượng theo đăng ký của nhà sản xuất, sau ngày này thuốc không được phép lưu hành. |
| **Ngày Sản xuất (NSX)** | Manufacturing Date (Mfg.) | Ngày hoàn tất công đoạn sản xuất mẻ thuốc. *(Trong hệ thống PharmaFlow v1.0, thông tin Hạn sử dụng là bắt buộc cốt lõi, NSX là tùy chọn mở rộng)*. |
| **FEFO** | First-Expired, First-Out | Nguyên tắc quản lý dược phẩm: **Lô có Hạn sử dụng sớm nhất (gần nhất) bắt buộc phải được ưu tiên xuất kho hoặc bán ra trước**. |
| **Lô Còn hạn** | Usable / Fresh Batch | Lô thuốc có Hạn sử dụng nằm ngoài ngưỡng cận hạn cảnh báo ($> 90$ ngày tính từ ngày hiện tại). |
| **Lô Cận hạn** | Near-Expiry Batch | Lô thuốc còn hạn sử dụng nhưng số ngày còn lại nằm trong khoảng cảnh báo ($\le 90$ ngày tính từ ngày hiện tại). |
| **Lô Hết hạn** | Expired Batch | Lô thuốc có ngày hết hạn là ngày hiện tại hoặc đã nằm trong quá khứ ($\text{HSD} \le \text{Ngày hiện tại}$). |
| **Lô Bị khóa** | Blocked / Quarantined Batch | Lô thuốc bị Chủ nhà thuốc tạm dừng xuất bán do nghi ngờ chất lượng, có công văn thu hồi hoặc đang chờ kiểm tra ngoại quan. |
| **Lô Khả dụng (Allocatable)** | Allocatable Batch | Lô thuốc thỏa mãn đồng thời: Chưa hết hạn, trạng thái là `CO_SAN` hoặc `SAP_HET_HAN`, và có số lượng tồn khả dụng $> 0$. |

---

## 6. NGUYÊN TẮC CHUNG QUẢN LÝ LÔ & HẠN DÙNG (GENERAL PRINCIPLES)

```mermaid
flowchart TD
    subgraph "Nguyên Tắc Cốt Lõi Vận Hành Lô (Core Batch Principles)"
        P1["1. Hạn Dùng là Chân Lý Tối Hậu<br>expiry_date <= Ngày Hiện Tại = HẾT HẠN<br>(Bất kể trạng thái lưu trữ đang ghi gì)"]
        P2["2. Xuất Kho Tuyệt Đối theo FEFO<br>Ưu tiên lô hạn sớm nhất<br>ORDER BY expiry_date ASC, batch_id ASC"]
        P3["3. Tách Biệt Thời Gian & Quyền Vận Hành<br>Lô có thể đồng thời CẬN HẠN và BỊ KHÓA"]
        P4["4. Duy Nhất theo Cặp Khóa Nghiệp Vụ<br>UNIQUE (product_id, batch_number)"]
        P5["5. Không Bao Giờ Bán Lô Hết Hạn<br>Cấm tuyệt đối cả quầy POS và Online"]
    end
```

1. **Nguyên tắc "Hạn dùng là Chân lý — Trạng thái là Bộ đệm" (Truth vs Cache):**
   - Tiêu chuẩn xác định một lô thuốc hết hạn là: **$\text{expiry\_date} \le \text{Ngày hiện tại}$**, độc lập hoàn toàn với việc trạng thái lưu trữ trong CSDL đã được cập nhật hay chưa.
   - Mọi truy vấn phân bổ bán hàng (FEFO allocation) đều trực tiếp so sánh `expiry_date > CURDATE()`, không bao giờ chỉ tin tưởng vào nhãn trạng thái `status`.
2. **Nguyên tắc Bất biến Lô đã Phát sinh Giao dịch (Immutability):**
   - Khi một lô thuốc đã được ghi nhận trong bất kỳ giao dịch nào (Hóa đơn POS, Đơn giữ online, Phiếu kiểm kê, Điều chỉnh), các thông tin định danh gồm **Mã thuốc (`product_id`)**, **Số lô (`batch_number`)** và **Hạn sử dụng (`expiry_date`)** là **bất biến tuyệt đối**. Không ai (kể cả Chủ tiệm) có quyền sửa đổi các thông tin này để làm biến dạng lịch sử kiểm toán.
3. **Nguyên tắc Đơn nhất theo Sản phẩm:**
   - Số lô nhà sản xuất là duy nhất trên từng mặt hàng thuốc cụ thể (`UNIQUE KEY (product_id, batch_number)`). Hai loại thuốc khác nhau được phép có cùng số lô của nhà sản xuất.
4. **Nguyên tắc Tự động hóa FEFO Toàn diện:**
   - Hệ thống tự động nhặt lô theo thuật toán FEFO. Nhân viên bán hàng tại quầy không được phép chọn lô thủ công theo ý muốn cá nhân nhằm loại trừ rủi ro bỏ sót thuốc cận hạn trong góc tủ.

---

## 7. DANH SÁCH BUSINESS RULES CHI TIẾT THEO NHÓM

---

### NHÓM 1: ĐỊNH DANH & HỢP LỆ LÔ THUỐC (IDENTIFICATION & VALIDITY)

#### BR-BE-001: Định danh Lô qua Cặp Khóa Duy nhất (Thuốc, Số Lô)
- **Mã & Tên:** `BR-BE-001` — Định danh Lô qua Cặp Khóa Duy nhất (Product-Batch Uniqueness)
- **Phát biểu Quy tắc:** Trong phạm vi cùng một mặt hàng thuốc (`product_id`), mỗi Số lô sản xuất (`batch_number`) chỉ được tồn tại duy nhất một bản ghi quản lý lô trong hệ thống.
- **Điều kiện Áp dụng:** Khởi tạo lô mới trong quá trình tiếp nhận và xác nhận phiếu nhập kho (`GoodsReceipt`).
- **Hành vi Bắt buộc:** 
  $$\forall b_1, b_2 \in \text{InventoryBatches}: (b_1.\text{product\_id} = b_2.\text{product\_id} \land b_1.\text{batch\_number} = b_2.\text{batch\_number}) \implies b_1.\text{batch\_id} = b_2.\text{batch\_id}$$
- **Ngoại lệ:** Hai sản phẩm thuốc khác nhau (`product_id` khác nhau) hoàn toàn ĐƯỢC PHÉP có cùng chuỗi `batch_number` (ví dụ: Paracetamol 500mg và Amoxicillin 500mg cùng mang số lô `LOT-2026A`).
- **Vai trò Liên quan:** Dược sĩ quầy, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:339` (`UNIQUE KEY uq_product_batch (product_id, batch_number)`).
- **Tham chiếu:** `FR-PUR-02`, `FR-INV-02`, `US-PUR-02`, `BRQ-011`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-08, TC-09.

---

#### BR-BE-002: Hợp nhất Số lượng Khi Cùng Lô Xuất hiện trong Nhiều Lần Nhập
- **Mã & Tên:** `BR-BE-002` — Hợp nhất Tồn kho Khi Nhập Bổ sung Lô Đã Tồn tại
- **Phát biểu Quy tắc:** Khi một phiếu nhập kho tiếp nhận một lô thuốc có cặp (`product_id`, `batch_number`) đã tồn tại sẵn trong kho, hệ thống không tạo thêm bản ghi lô mới mà tự động cộng dồn số lượng tiếp nhận vào tồn kho vật lý (`on_hand_quantity`) của chính bản ghi lô hiện hữu.
- **Điều kiện Áp dụng:** Xác nhận phiếu nhập kho (`GoodsReceiptDAO.confirmReceipt`) có dòng hàng trùng số lô cũ.
- **Hành vi Bắt buộc:**
  $$\text{on\_hand\_quantity}_{\text{mới}} = \text{on\_hand\_quantity}_{\text{cũ}} + \text{quantity}_{\text{nhập}}$$
  Đồng thời ghi nhận một dòng nhật ký kiểm toán biến động kho (`inventory_movements`) gắn với mã phiếu nhập kho mới.
- **Ngoại lệ:** Không có. Nếu lô cũ đang ở trạng thái `BI_KHOA`, số lượng vẫn được cộng dồn nhưng trạng thái lô tiếp tục được duy trì là `BI_KHOA` cho đến khi người có thẩm quyền mở khóa.
- **Vai trò Liên quan:** Dược sĩ tiếp nhận kho, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/GoodsReceiptDAO.java:445` (`increaseOnHand`).
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-02`, `BRQ-011`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-08.

---

#### BR-BE-003: Tính Bắt buộc & Định dạng Chuẩn của Hạn Dùng
- **Mã & Tên:** `BR-BE-003` — Bắt buộc Khai báo Hạn Dùng và Quy ước Ngày Cuối Tháng
- **Phát biểu Quy tắc:** Hạn sử dụng (`expiry_date`) là thông tin bắt buộc đối với mọi lô thuốc nhập kho, có định dạng lịch chuẩn `YYYY-MM-DD`. Nếu bao bì thuốc của nhà sản xuất chỉ ghi Tháng/Năm (ví dụ: `12/2026`), hệ thống áp dụng quy ước dược học: Hạn dùng được tính là **ngày cuối cùng của tháng đó** (tức `2026-12-31`).
- **Điều kiện Áp dụng:** Khai báo dòng hàng nhập kho tại phiếu tiếp nhận (`GoodsReceipt`).
- **Hành vi Bắt buộc:** Trường `expiry_date` không được phép rỗng hoặc mang giá trị `NULL`.
- **Ngoại lệ:** Ngày sản xuất (`manufacturing_date`) là thông tin tùy chọn, không bắt buộc cứng trong phiên bản v1.0.
- **Vai trò Liên quan:** Dược sĩ tiếp nhận kho.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:330` (`expiry_date date NOT NULL`), Dược điển Việt Nam V.
- **Tham chiếu:** `FR-PUR-02`, `BRQ-011`.
- **Trạng thái:** 🟢 `VERIFIED` (Định dạng DATE) & `Đề xuất quy ước ngày cuối tháng — Cần xác nhận`.
- **Tình huống Kiểm chứng:** TC-01, TC-02.

---

### NHÓM 2: PHÂN LOẠI & TRẠNG THÁI HẠN DÙNG (EXPIRY CLASSIFICATION & STATES)

#### BR-BE-004: Xác định Thời điểm Hết Hạn Tuyệt đối và Hành vi Ngày Hết Hạn
- **Mã & Tên:** `BR-BE-004` — Xác định Thời điểm Hết Hạn Tuyệt đối
- **Phát biểu Quy tắc:** Một lô thuốc được coi là **Đã hết hạn (Expired)** kể từ thời khắc `00:00:00` của chính ngày ghi trên hạn dùng (`expiry_date <= Ngày Hiện Tại`). Ngay vào đúng ngày hết hạn, lô thuốc lập tức bị coi là không an toàn và bị chặn xuất bán tuyệt đối.
- **Điều kiện Áp dụng:** Áp dụng xuyên suốt toàn bộ các phân hệ Tra cứu, Bán lẻ POS, Đặt hàng Online và Xuất kho.
- **Hành vi Bắt buộc:** 
  $$\text{IsExpired}(b) \iff b.\text{expiry\_date} \le \text{CURDATE}()$$
  Khoảng thời gian so sánh căn cứ theo múi giờ vận hành chính thức của nhà thuốc tại Việt Nam (**GMT+7** / `Asia/Ho_Chi_Minh`).
- **Ngoại lệ:** Không có ngoại lệ. Không một vai trò nào (kể cả Chủ tiệm) có quyền xuất bán thuốc vào đúng ngày hoặc sau ngày hết hạn.
- **Vai trò Liên quan:** Dược sĩ quầy, Chủ nhà thuốc, Hệ thống tự động.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md:§3`, `InventoryDAO.java:statusForExpiry()`.
- **Tham chiếu:** `FR-POS-02`, `FR-INV-02`, `US-POS-02`, `BRQ-015`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-03, TC-04.

---

#### BR-BE-005: Phân loại Lô Cận Hạn theo Cấu hình Cảnh báo Động
- **Mã & Tên:** `BR-BE-005` — Phân loại Lô Cận Hạn theo Ngưỡng Cảnh báo Động
- **Phát biểu Quy tắc:** Một lô thuốc được phân loại là **Cận hạn (Near-Expiry / `SAP_HET_HAN`)** khi thuốc đó chưa hết hạn nhưng số ngày còn lại tính từ ngày hiện tại nhỏ hơn hoặc bằng ngưỡng cảnh báo cận hạn (`near_expiry_warning_days`):
  $$0 < \text{DATEDIFF}(b.\text{expiry\_date}, \text{CURDATE}()) \le \text{near\_expiry\_warning\_days}$$
  Giá trị ngưỡng mặc định của hệ thống là **90 ngày** (hoặc cấu hình tùy chỉnh của Chủ tiệm).
- **Điều kiện Áp dụng:** Phân hệ cảnh báo kho và hiển thị trạng thái lô hàng.
- **Hành vi Bắt buộc:** Lô cận hạn vẫn ĐƯỢC PHÉP xuất bán theo nguyên tắc FEFO (để giải phóng hàng tồn), nhưng hệ thống phải gắn nhãn cảnh báo màu vàng trên giao diện quản trị.
- **Ngoại lệ:** Nếu lô thuốc có số lượng tồn bằng 0 (`on_hand_quantity = 0`), lô đó không được đưa vào danh sách cảnh báo cận hạn.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryAlertDAO.java:41`, `InventoryDAO.java:NEAR_EXPIRY_DAYS = 90`.
- **Tham chiếu:** `FR-INV-03`, `US-INV-02`, `BRQ-032`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-02.

---

#### BR-BE-006: Độc lập giữa Phân loại Thời gian và Trạng thái Vận hành Lô
- **Mã & Tên:** `BR-BE-006` — Độc lập giữa Phân loại Thời gian và Trạng thái Vận hành
- **Phát biểu Quy tắc:** Hệ thống phân tách rạch ròi giữa **Trục thời gian** (Còn hạn / Cận hạn / Hết hạn) và **Trục vận hành quản trị** (`CO_SAN`, `SAP_HET_HAN`, `HET_HAN`, `BI_KHOA`, `HET_HANG`). Một lô thuốc hoàn toàn có thể vừa cận hạn vừa bị khóa (`BI_KHOA`). Khi mở khóa, trạng thái mới của lô được tính toán lại dựa trên thời hạn thực tế tại thời điểm mở khóa.
- **Điều kiện Áp dụng:** Thao tác khóa/mở khóa lô và cập nhật trạng thái kho.
- **Hành vi Bắt buộc:** Trạng thái `BI_KHOA` là trạng thái cưỡng bức thủ công, các tiến trình thời gian không được phép tự động gỡ bỏ trạng thái này.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:575-600`.
- **Tham chiếu:** `FR-INV-02`, `US-INV-02`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-11.

---

### NHÓM 3: KIỂM SOÁT NHẬP KHO & KHỞI TẠO LÔ (INBOUND BATCH RULES)

#### BR-BE-007: Kiểm soát Hạn Dùng Tối thiểu Khi Tiếp Nhận Hàng (Receipt Shelf-Life)
- **Mã & Tên:** `BR-BE-007` — Kiểm soát Hạn Dùng Tối thiểu Khi Nhập Hàng
- **Phát biểu Quy tắc:** Dược sĩ tiếp nhận hàng hóa có trách nhiệm kiểm tra Hạn sử dụng của các lô thuốc giao từ nhà phân phối. Lô thuốc có Hạn sử dụng còn lại dưới **6 tháng (180 ngày)** tính từ ngày lập phiếu nhập kho bị hệ thống cảnh báo hoặc từ chối nhập kho (trừ trường hợp Chủ nhà thuốc chủ động xác nhận chấp thuận tiếp nhận).
- **Điều kiện Áp dụng:** Lập và xác nhận phiếu nhập kho (`GoodsReceipt`).
- **Hành vi Bắt buộc:** Nếu $\text{DATEDIFF}(\text{expiry\_date}, \text{receipt\_date}) < 180$, hệ thống hiển thị cảnh báo cận hạn nghiêm trọng.
- **Ngoại lệ:** Thuốc sinh phẩm đặc trị có vòng đời ngắn (ví dụ: vắc xin, huyết thanh có tổng hạn dùng dưới 1 năm) được Chủ tiệm phê duyệt nhập ngoại lệ có ghi chú giải trình.
- **Vai trò Liên quan:** Dược sĩ tiếp nhận kho, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (`BRQ-012`), Quy chuẩn GPP.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-02`, `BRQ-012`.
- **Trạng thái:** 🟡 `PARTIALLY IMPLEMENTED — Cần xác nhận ngưỡng 180 ngày`.
- **Tình huống Kiểm chứng:** TC-02, TC-09.

---

#### BR-BE-008: Cấm Tuyệt đối Nhập Lô Đã Hết Hạn hoặc Mâu thuẫn Hạn Dùng Lô Cũ
- **Mã & Tên:** `BR-BE-008` — Cấm Nhập Lô Đã Hết Hạn và Xử lý Lệch Hạn Dùng
- **Phát biểu Quy tắc:** 
  1. Cấm tuyệt đối xác nhận nhập kho đối với bất kỳ lô thuốc nào có $\text{expiry\_date} \le \text{CURDATE}()$.
  2. Nếu một lô thuốc nhập mới có cùng Số lô (`batch_number`) với một lô thuốc đã có trong kho nhưng ngày hết hạn (`expiry_date`) bị sai lệch so với dữ liệu lô cũ, hệ thống bắt buộc từ chối xác nhận phiếu nhập và yêu cầu kiểm tra lại chứng từ hóa đơn của nhà sản xuất.
- **Điều kiện Áp dụng:** Kiểm thực dữ liệu phiếu nhập kho trước khi ghi vào CSDL.
- **Hành vi Bắt buộc:** Chặn xác nhận phiếu nhập, thông báo lỗi mâu thuẫn dữ liệu hạn dùng của số lô hiện hành.
- **Ngoại lệ:** Không có ngoại lệ đối với thuốc đã hết hạn.
- **Vai trò Liên quan:** Dược sĩ tiếp nhận kho, Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/GoodsReceiptDAO.java`, `00_police/03_PROJECT_RULES.md`.
- **Tham chiếu:** `FR-PUR-02`, `BRQ-011`, `BRQ-015`.
- **Trạng thái:** 🟢 `VERIFIED (Cấm hết hạn)` & ⚪ `PENDING CONFIRMATION (Xử lý lệch HSD lô cũ)`.
- **Tình huống Kiểm chứng:** TC-03, TC-09.

---

### NHÓM 4: LỰA CHỌN & PHÂN BỔ LÔ XUẤT (FEFO ALLOCATION ENGINE)

```mermaid
flowchart TD
    Req["Yêu cầu xuất bán X đơn vị thuốc (POS hoặc Online)"] --> Filter["Lọc danh sách Lô đủ tư cách (ALLOCATABLE):<br>status IN ('CO_SAN', 'SAP_HET_HAN')<br>AND expiry_date > CURDATE()<br>AND (on_hand - reserved) > 0"]
    Filter --> CheckAvail{"Tổng tồn khả dụng<br>SUM(on_hand - reserved) >= X ?"}
    
    CheckAvail -- "Không đủ" --> Fail["Từ chối giao dịch: INSUFFICIENT_STOCK<br>Rollback toàn bộ giỏ hàng"]
    CheckAvail -- "Đủ hàng" --> Sort["Sắp xếp ưu tiên FEFO tuyệt đối:<br>1. expiry_date ASC (Hạn sớm nhất trước)<br>2. batch_id ASC (Nhập trước giải quyết trước)"]
    
    Sort --> AllocLoop["Vòng lặp phân bổ từng lô:"]
    AllocLoop --> Take["take = MIN(free_batch_qty, remaining)<br>remaining = remaining - take"]
    Take --> Next{"remaining == 0 ?"}
    Next -- "Chưa xong" --> AllocLoop
    Next -- "Đã xong" --> Success["Ghi nhận chi tiết phân bổ vào<br>sale_item_batch_allocations / inventory_reservations"]
```

#### BR-BE-009: Điều kiện Tiên quyết để Lô Tham gia Xuất Bán (Allocatable Predicate)
- **Mã & Tên:** `BR-BE-009` — Điều kiện Tiên quyết để Lô Tham gia Xuất Bán
- **Phát biểu Quy tắc:** Một lô thuốc chỉ được coi là **Đủ tư cách phân bổ xuất bán (Allocatable)** khi và chỉ khi thỏa mãn đồng thời 3 điều kiện:
  1. Trạng thái vận hành phải thuộc nhóm cho phép: $\text{status} \in \{\text{'CO\_SAN'}, \text{'SAP\_HET\_HAN'}\}$.
  2. Hạn sử dụng phải nghiêm ngặt nằm trong tương lai: $\text{expiry\_date} > \text{CURDATE}()$.
  3. Lô phải còn số lượng tồn bán được: $(\text{on\_hand\_quantity} - \text{reserved\_quantity}) > 0$.
- **Điều kiện Áp dụng:** Mọi thao tác tìm kiếm tồn bán, nhặt lô bán quầy POS và giữ chỗ đơn hàng online.
- **Hành vi Bắt buộc:** Loại bỏ hoàn toàn các lô có `status = 'BI_KHOA'`, `status = 'HET_HAN'`, `status = 'HET_HANG'` hoặc lô có `expiry_date <= CURDATE()`.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Toàn bộ hệ thống, Dược sĩ quầy, Khách hàng online.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:27` (`ALLOCATABLE`).
- **Tham chiếu:** `FR-POS-02`, `FR-ECO-03`, `US-POS-02`, `BRQ-014`, `BRQ-015`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-01, TC-03, TC-11.

---

#### BR-BE-010: Thứ tự Ưu tiên Xuất Kho FEFO Tuyệt đối và Quy tắc Phá vỡ Hòa (Tie-Breaker)
- **Mã & Tên:** `BR-BE-010` — Thuật toán Phân bổ FEFO Tuyệt đối và Tie-Breaker
- **Phát biểu Quy tắc:** Khi phân bổ xuất bán, hệ thống bắt buộc duyệt qua các lô Allocatable theo thứ tự ưu tiên:
  1. **Tiêu chí 1 (FEFO):** Lô có Hạn sử dụng sớm nhất được phân bổ trước (`b.expiry_date ASC`).
  2. **Tiêu chí 2 (Tie-Breaker):** Nếu có từ hai lô trở lên có cùng ngày hết hạn, hệ thống ưu tiên phân bổ lô được nhập vào hệ thống trước (`b.batch_id ASC` — First-In, First-Out đóng vai trò hòa giải).
- **Điều kiện Áp dụng:** Khóa các dòng lô trong Transaction thanh toán POS (`PosDAO.completeSale`) và giữ kho Online (`OnlineOrderDAO.createOrder`).
- **Hành vi Bắt buộc:** Truy vấn SQL bắt buộc có mệnh đề:
  ```sql
  ORDER BY b.expiry_date ASC, b.batch_id ASC FOR UPDATE
  ```
- **Ngoại lệ:** Cấm tuyệt đối đảo ngược thứ tự để xuất lô có hạn xa hơn trước khi lô hạn gần vẫn còn tồn khả dụng.
- **Vai trò Liên quan:** Dược sĩ quầy, Hệ thống tự động.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:260, 420`, `OnlineOrderDAO.java:230`.
- **Tham chiếu:** `FR-POS-02`, `US-POS-02`, `BRQ-014`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-05, TC-06.

---

#### BR-BE-011: Phân bổ Tách Đa Lô Khi Một Lô Không Đủ Số Lượng
- **Mã & Tên:** `BR-BE-011` — Tự động Phân bổ Tách Đa Lô (Split Allocation)
- **Phát biểu Quy tắc:** Khi số lượng thuốc yêu cầu mua lớn hơn số lượng tồn khả dụng của lô có hạn sớm nhất, hệ thống tự động xuất vét toàn bộ phần khả dụng của lô đó, sau đó tự động chuyển sang lô kế tiếp theo đúng thứ tự FEFO cho đến khi đủ số lượng yêu cầu.
- **Điều kiện Áp dụng:** Số lượng khách mua $> \text{FreeQuantity}(\text{Batch}_1)$.
- **Hành vi Bắt buộc:** 
  - Hóa đơn bán lẻ (`sale_items`) hoặc đơn online ghi nhận chi tiết số lượng xuất từ từng lô trong bảng `sale_item_batch_allocations` hoặc `inventory_reservations`.
  - Trên biên lai in ra quầy, từng dòng phân bổ lô được thể hiện rõ ràng để người bệnh nhận diện.
- **Ngoại lệ:** Nếu tổng tồn khả dụng của toàn bộ các lô Allocatable cộng lại vẫn không đủ số lượng yêu cầu, hệ thống từ chối toàn bộ giao dịch (`INSUFFICIENT_STOCK`) và rollback trạng thái, không phân bổ dở dang.
- **Vai trò Liên quan:** Dược sĩ quầy, Khách hàng.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:270-285`.
- **Tham chiếu:** `FR-POS-02`, `US-POS-02`, `BRQ-014`, `BRQ-016`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-07.

---

#### BR-BE-012: Khóa Cứng Thuật toán FEFO — Cấm Chọn Lô Thủ công tại POS
- **Mã & Tên:** `BR-BE-012` — Khóa Cứng Thuật toán FEFO Tự động tại POS
- **Phát biểu Quy tắc:** Trên giao diện bán hàng tại quầy POS, hệ thống không cung cấp tùy chọn cho phép nhân viên quầy tự ý chọn lô thuốc xuất bán theo ý muốn chủ quan. Thuật toán FEFO được thực thi tự động hoàn toàn ngầm bên dưới máy chủ.
- **Điều kiện Áp dụng:** Giao diện màn hình bán lẻ POS (`/pos`).
- **Hành vi Bắt buộc:** Dược sĩ chỉ quét mã vạch sản phẩm và nhập số lượng bán; hệ thống tự khóa và gán lô phù hợp nhất.
- **Ngoại lệ:** Trong phiên bản v1.0, không có cơ chế can thiệp ghi đè lô (No Manual Override).
- **Vai trò Liên quan:** Dược sĩ quầy, Nhân viên thu ngân.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/controller/PosServlet.java`, `PosDAO.java`.
- **Tham chiếu:** `FR-POS-01`, `FR-POS-02`, `BRQ-014`, `BRQ-022`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-05.

---

### NHÓM 5: KHÓA LÔ, XỬ LÝ NGOẠI LỆ & TRUY VẾT (LOCKING, EXCEPTIONS & AUDIT)

#### BR-BE-013: Thẩm quyền và Ràng buộc Khóa Lô Thủ công (`BI_KHOA`)
- **Mã & Tên:** `BR-BE-013` — Thẩm quyền và Điều kiện Khóa Lô Thuốc
- **Phát biểu Quy tắc:** Duy nhất vai trò `CHU_QUAN_QUAN_TRI` (Chủ tiệm) mới có quyền khóa một lô thuốc (`status = 'BI_KHOA'`). Khi khóa lô, hệ thống bắt buộc kiểm tra: **Lô thuốc đó không được có số lượng đang giữ chỗ online (`reserved_quantity = 0`)**. Nếu còn hàng giữ chỗ, hệ thống từ chối khóa và yêu cầu giải phóng đơn hàng online trước.
- **Điều kiện Áp dụng:** Thao tác khóa lô tại màn hình quản trị lô (`/admin/inventory-batches`).
- **Hành vi Bắt buộc:** 
  $$\text{If } b.\text{reserved\_quantity} > 0 \implies \text{Từ chối khóa, trả lỗi 'hasreserved'}$$
  Thao tác khóa thành công phải bắt buộc nhập lý do giải trình và tự động ghi một dòng kiểm toán loại `KHOA` vào `inventory_movements`.
- **Ngoại lệ:** Lô đã hết hạn (`expiry_date <= CURDATE()`) không cho phép khóa vì bản thân nó đã bị hệ thống chặn bán vĩnh viễn.
- **Vai trò Liên quan:** Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:565-575`, `docs/inventory-availability-rules.md:§5`.
- **Tham chiếu:** `FR-INV-02`, `US-INV-02`, `BRQ-018`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-11.

---

#### BR-BE-014: Điều kiện Mở khóa Lô và Tự động Tính toán Trạng thái Hậu Mở khóa
- **Mã & Tên:** `BR-BE-014` — Điều kiện Mở khóa Lô Thuốc
- **Phát biểu Quy tắc:** Khi Chủ tiệm mở khóa một lô đang `BI_KHOA`, hệ thống kiểm tra lại Hạn sử dụng và số lượng tồn thực tế tại thời điểm mở khóa để gán trạng thái mới an toàn:
  1. Nếu $b.\text{expiry\_date} \le \text{CURDATE}()$: **Từ chối mở khóa** (trả lỗi `expiredbatch`), vì thuốc đã hết hạn trong thời gian bị khóa.
  2. Nếu $b.\text{on\_hand\_quantity} \le 0$: Chuyển trạng thái thành `HET_HANG`.
  3. Nếu còn hạn và còn tồn: Chuyển thành `SAP_HET_HAN` (nếu $\le 90$ ngày) hoặc `CO_SAN` (nếu $> 90$ ngày).
- **Điều kiện Áp dụng:** Thao tác mở khóa lô tại `/admin/inventory-batches`.
- **Hành vi Bắt buộc:** Ghi một dòng kiểm toán loại `MO_KHOA` vào `inventory_movements` kèm lý do.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryDAO.java:580-595`, `docs/inventory-availability-rules.md:§6`.
- **Tham chiếu:** `FR-INV-02`, `US-INV-02`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-11.

---

#### BR-BE-015: Bất biến Dữ liệu Lô Đã Phát sinh Giao dịch & Cấm Xóa Cứng
- **Mã & Tên:** `BR-BE-015` — Bất biến Lô Giao dịch và Cấm Xóa Cứng
- **Phát biểu Quy tắc:** Cấm tuyệt đối việc xóa cứng (`DELETE FROM inventory_batches`) đối với bất kỳ lô thuốc nào đã phát sinh giao dịch nhập, xuất, điều chỉnh hoặc kiểm kê. Số lô và ngày hết hạn của lô đã nhập kho là bất biến, không được phép chỉnh sửa trực tiếp.
- **Điều kiện Áp dụng:** Quản trị cơ sở dữ liệu và giao diện quản trị kho.
- **Hành vi Bắt buộc:** Ràng buộc khóa ngoại `FOREIGN KEY ... ON DELETE RESTRICT` tại các bảng `sale_item_batch_allocations`, `goods_receipt_items`, `inventory_movements` chặn đứng mọi lệnh xóa vật lý.
- **Ngoại lệ:** Nếu nhập nhầm số lượng hoặc số lô trong lúc lập phiếu nhập hàng, chỉ được sửa khi phiếu nhập đang ở trạng thái Bản nháp (`BAN_NHAP`). Một khi đã xác nhận (`DA_XAC_NHAN`), sai lệch số lượng chỉ được xử lý qua Phiếu điều chỉnh kho (`inventory_adjustments`).
- **Vai trò Liên quan:** Toàn bộ người dùng hệ thống.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/db_vi_full.sql:715`, `00_police/03_PROJECT_RULES.md`.
- **Tham chiếu:** `FR-INV-02`, `FR-INV-04`, `BRQ-007`, `BRQ-018`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-10.

---

#### BR-BE-016: Kiểm tra Lại Trạng thái Lô Tức thời Trước khi Xác nhận Giao dịch (Atomic Re-check)
- **Mã & Tên:** `BR-BE-016` — Kiểm tra Lại Trạng thái Lô Tức thời Trong Giao dịch
- **Phát biểu Quy tắc:** Trước thời khắc ghi nhận hóa đơn bán lẻ hoặc đơn hàng online, hệ thống bắt buộc thực hiện đọc lại dữ liệu lô trực tiếp từ CSDL kèm khóa bi quan (`SELECT ... FOR UPDATE`) bên trong một Transaction duy nhất. Nếu trong quá trình lập đơn mà lô bị Chủ tiệm khóa (`BI_KHOA`) hoặc bước qua thời khắc hết hạn (`expiry_date <= CURDATE()`), giao dịch lập tức bị hủy bỏ và rollback toàn bộ.
- **Điều kiện Áp dụng:** Bấm nút thanh toán tại POS hoặc bấm xác nhận đặt hàng Online.
- **Hành vi Bắt buộc:** Không bao giờ tin tưởng dữ liệu hiển thị trên trình duyệt máy khách (Client side).
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Hệ thống tự động, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/PosDAO.java:230-240`, `OnlineOrderDAO.java:170`.
- **Tham chiếu:** `FR-POS-02`, `FR-ECO-03`, `BRQ-015`, `BRQ-016`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-13.

---

#### BR-BE-017: Xử lý Lô Thuốc Hoàn Trả từ Giao hàng Online Thất bại
- **Mã & Tên:** `BR-BE-017` — Xử lý Lô Thuốc Khi Giao Hàng Thất Bại
- **Phát biểu Quy tắc:** Khi Shipper hoàn trả kiện hàng giao không thành công về quầy thuốc, số lượng thuốc được hoàn trả đúng về bản ghi lô gốc mà nó đã xuất đi. Tuy nhiên, nếu tại thời điểm hoàn trả mà lô thuốc đó **đã bước qua ngày hết hạn**, hệ thống bắt buộc đưa số lượng này vào trạng thái cách ly/hết hạn (`HET_HAN`), không được phép cộng vào tồn khả dụng bán (`Saleable`).
- **Điều kiện Áp dụng:** Tiếp nhận hàng giao thất bại (`DeliveryServlet.handleReturn`).
- **Hành vi Bắt buộc:** Cập nhật lại số lượng và kiểm tra hạn dùng lô tại thời điểm hoàn hàng.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Dược sĩ quầy, Shipper.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/controller/DeliveryServlet.java`, `DeliveryDAO.java`.
- **Tham chiếu:** `FR-FUL-03`, `US-FUL-03`, `BRQ-030`.
- **Trạng thái:** 🟡 `PARTIALLY IMPLEMENTED — Cần kiểm tra logic chặn cộng saleable nếu hết hạn`.
- **Tình huống Kiểm chứng:** TC-12.

---

#### BR-BE-018: Cơ chế Cảnh báo Lô Hạn dùng Động Không Lưu Bảng
- **Mã & Tên:** `BR-BE-018` — Cơ chế Cảnh báo Lô Hạn dùng Động Theo Yêu cầu
- **Phát biểu Quy tắc:** Toàn bộ danh sách cảnh báo Hết hạn (`EXPIRED`) và Cận hạn (`NEAR_EXPIRY`) được tính toán động theo thời gian thực (On-the-fly) khi người dùng truy cập màn hình cảnh báo hoặc Dashboard quản trị, **tuyệt đối không lưu các dòng cảnh báo này vào một bảng CSDL tĩnh**.
- **Điều kiện Áp dụng:** Truy cập `/admin/inventory-alerts` hoặc `/admin/dashboard`.
- **Hành vi Bắt buộc:** Thao tác xem cảnh báo là thao tác Đọc thuần túy (Read-only), không sinh ra bất kỳ câu lệnh ghi CSDL, không thay đổi trạng thái lô và không ghi log biến động.
- **Ngoại lệ:** Không có.
- **Vai trò Liên quan:** Chủ nhà thuốc, Dược sĩ quầy.
- **Nguồn Căn cứ:** `05_Development/Pharma_Flow-main/src/java/dao/InventoryAlertDAO.java:21-25`.
- **Tham chiếu:** `FR-INV-03`, `US-INV-02`, `BRQ-032`.
- **Trạng thái:** 🟢 `VERIFIED`.
- **Tình huống Kiểm chứng:** TC-02, TC-03.

---

## 8. MA TRẬN ĐIỀU KIỆN LÔ & THAO TÁC ĐƯỢC PHÉP

Bảng ma trận dưới đây phân định rõ ràng tính khả thi của từng thao tác nghiệp vụ tương ứng với từng trạng thái kết hợp của Lô thuốc:

| Trạng thái Vận hành Lô | Tình trạng Thời gian Hạn dùng | Tồn kho Khả dụng (`Free`) | Bán lẻ tại Quầy POS | Giữ chỗ Đơn Online | Nhận Hàng Hoàn Trả | Khóa Lô Thủ công | Mở Khóa Thủ công |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `CO_SAN` | Còn hạn xa ($> 90$ ngày) | $> 0$ | 🟢 **Được phép** | 🟢 **Được phép** | 🟢 **Được phép** | 🟢 **Được phép** (nếu $Reserved = 0$) | 🔴 **Bị chặn** (Đang mở) |
| `SAP_HET_HAN` | Cận hạn ($0 < \text{Ngày} \le 90$) | $> 0$ | 🟢 **Được phép** (Ưu tiên FEFO) | 🟢 **Được phép** (Ưu tiên FEFO) | 🟢 **Được phép** | 🟢 **Được phép** (nếu $Reserved = 0$) | 🔴 **Bị chặn** (Đang mở) |
| `CO_SAN` / `SAP_HET_HAN` | Còn hạn | $= 0$ | 🔴 **Bị chặn** (Hết tồn) | 🔴 **Bị chặn** (Hết tồn) | 🟢 **Được phép** | 🟢 **Được phép** | 🔴 **Bị chặn** (Đang mở) |
| `BI_KHOA` | Bất kỳ (Còn hạn hoặc Cận hạn) | Bất kỳ | 🔴 **Bị chặn** (Lô bị khóa) | 🔴 **Bị chặn** (Lô bị khóa) | 🟡 **Có điều kiện** (Nhập vào lô khóa) | 🔴 **Bị chặn** (Đã khóa rồi) | 🟢 **Được phép** (nếu chưa hết hạn) |
| `HET_HAN` | Đã hết hạn ($\le 0$ ngày) | Bất kỳ | 🔴 **Bị chặn** (Cấm bán) | 🔴 **Bị chặn** (Cấm bán) | 🟡 **Có điều kiện** (Vào kho cách ly) | 🔴 **Bị chặn** (Hết hạn không cần khóa) | 🔴 **Bị chặn** (Hết hạn cấm mở) |
| Bất kỳ | Đúng ngày hết hạn ($\text{HSD} = \text{Hôm nay}$) | Bất kỳ | 🔴 **Bị chặn** (Cấm bán) | 🔴 **Bị chặn** (Cấm bán) | 🟡 **Có điều kiện** (Vào kho cách ly) | 🔴 **Bị chặn** | 🔴 **Bị chặn** |

> **Quy ước ký hiệu:**
> - 🟢 **Được phép:** Thao tác hợp lệ, hệ thống xử lý bình thường.
> - 🔴 **Bị chặn:** Hệ thống từ chối thực hiện và quăng thông báo lỗi nghiệp vụ rõ ràng.
> - 🟡 **Có điều kiện:** Thao tác được chấp nhận nhưng kèm theo ràng buộc nghiệp vụ chặt chẽ.

---

## 9. CÔNG THỨC THỜI GIAN & VÍ DỤ GIÁ TRỊ BIÊN

### 9.1. Công thức Tính toán Số Ngày Còn lại
Khoảng cách thời gian từ ngày hiện tại đến ngày hết hạn được tính bằng số ngày nguyên thực tế theo múi giờ Việt Nam (**GMT+7**):
$$\Delta_{\text{days}} = \text{DATEDIFF}(\text{expiry\_date}, \text{CURDATE}())$$

- **Quy tắc phân loại:**
  - $\Delta_{\text{days}} \le 0$: **Đã hết hạn (`EXPIRED` / `HET_HAN`)** — Tuyệt đối không bán.
  - $1 \le \Delta_{\text{days}} \le \text{near\_expiry\_warning\_days}$ (mặc định 90): **Cận hạn (`NEAR_EXPIRY` / `SAP_HET_HAN`)** — Bán ưu tiên FEFO kèm cảnh báo vàng.
  - $\Delta_{\text{days}} > \text{near\_expiry\_warning\_days}$: **Còn hạn an toàn (`CO_SAN`)** — Bán bình thường.

### 9.2. Bảng Ví dụ Thực tế Các Giá trị Biên (Giả định Hôm nay là `2026-10-31`)

| Hạn dùng trên Bao bì (`expiry_date`) | Khoảng cách Ngày ($\Delta_{\text{days}}$) | Phân loại Thời gian | Trạng thái Dự kiến | Tư cách Xuất bán FEFO (`ALLOCATABLE`) |
| :---: | :---: | :---: | :---: | :---: |
| `2026-10-30` (Hôm qua) | $-1$ ngày | Đã hết hạn | `HET_HAN` | 🔴 **Bị chặn tuyệt đối** |
| `2026-10-31` (Hôm nay) | $0$ ngày | **Đã hết hạn** (Đúng ngày) | `HET_HAN` | 🔴 **Bị chặn tuyệt đối** (Hết hạn lúc 00:00) |
| `2026-11-01` (Ngày mai) | $+1$ ngày | Cận hạn nguy hiểm | `SAP_HET_HAN` | 🟢 **Được phép bán** (Ưu tiên FEFO số 1) |
| `2027-01-28` | $+89$ ngày | Cận hạn | `SAP_HET_HAN` | 🟢 **Được phép bán** (Ưu tiên FEFO) |
| `2027-01-29` (Chạm ngưỡng 90) | $+90$ ngày | **Biên cận hạn** | `SAP_HET_HAN` | 🟢 **Được phép bán** (Bắt đầu cảnh báo vàng) |
| `2027-01-30` (Vượt ngưỡng 90) | $+91$ ngày | Còn hạn an toàn | `CO_SAN` | 🟢 **Được phép bán** (Không cảnh báo) |
| `2027-10-31` (1 năm sau) | $+365$ ngày | Còn hạn an toàn | `CO_SAN` | 🟢 **Được phép bán** |

---

## 10. TÌNH HUỐNG KIỂM CHỨNG NGHIỆP VỤ (TEST SCENARIOS)

Toàn bộ 13 tình huống kiểm chứng thực tế dưới đây là căn cứ bắt buộc để đội ngũ QA/Tester thiết kế Test Cases chi tiết:

---

### TC-01: Lô Còn Hạn Xa và Đủ Điều Kiện Bán
- **Tiền điều kiện:** Thuốc $P_1$ có Lô $B_1$ (`expiry_date = 2027-12-31`, `on_hand = 100`, `reserved = 0`, `status = 'CO_SAN'`). Ngày hiện tại là `2026-10-31`.
- **Dữ liệu đầu vào:** Khách mua 10 đơn vị tại quầy POS.
- **Hành động:** Dược sĩ quét mã thuốc $P_1$ và bấm thanh toán.
- **Kết quả Mong đợi:** Giao dịch thành công; hệ thống nhặt 10 đơn vị từ Lô $B_1$; `on_hand` của $B_1$ giảm còn 90; trạng thái vẫn là `CO_SAN`.
- **Quy tắc Liên quan:** `BR-BE-009`, `BR-BE-010`.

---

### TC-02: Lô Vừa Chạm Đúng Ngưỡng Cận Hạn
- **Tiền điều kiện:** Ngưỡng cảnh báo cài đặt là 90 ngày. Ngày hiện tại là `2026-10-31`. Lô $B_2$ có `expiry_date = 2027-01-29` ($\Delta = 90$ ngày), `on_hand = 50`.
- **Dữ liệu đầu vào:** Người dùng truy cập màn hình `/admin/inventory-alerts`.
- **Hành động:** Hệ thống quét tính toán danh sách cảnh báo.
- **Kết quả Mong đợi:** Lô $B_2$ xuất hiện trong thẻ cảnh báo màu vàng `NEAR_EXPIRY` với số ngày còn lại hiển thị là 90 ngày. Tại quầy POS, lô này vẫn được phép bán bình thường và được FEFO ưu tiên nhặt trước các lô có hạn xa hơn.
- **Quy tắc Liên quan:** `BR-BE-005`, `BR-BE-009`, `BR-BE-018`.

---

### TC-03: Lô Đúng Vào Ngày Hết Hạn
- **Tiền điều kiện:** Ngày hiện tại là `2026-10-31`. Lô $B_3$ có `expiry_date = 2026-10-31`, `on_hand = 20`, trạng thái trong DB đang ghi là `CO_SAN`.
- **Dữ liệu đầu vào:** Dược sĩ cố tình chọn bán thuốc này tại POS hoặc khách đặt online.
- **Hành động:** Hệ thống thực thi kiểm tra điều kiện `ALLOCATABLE`.
- **Kết quả Mong đợi:** Hệ thống từ chối bán vì `expiry_date > CURDATE()` trả về `false`. Thuốc bị báo hết hàng khả dụng (`INSUFFICIENT_STOCK`). Trên bảng cảnh báo, lô này được xếp vào nhóm `EXPIRED`.
- **Quy tắc Liên quan:** `BR-BE-004`, `BR-BE-009`.

---

### TC-04: Ngày Sau Hạn Dùng (Đã Quá Hạn)
- **Tiền điều kiện:** Ngày hiện tại là `2026-10-31`. Lô $B_4$ có `expiry_date = 2026-10-30` (hết hạn hôm qua), `on_hand = 15`.
- **Dữ liệu đầu vào:** Quét bán hoặc xuất kho.
- **Hành động:** Hệ thống kiểm tra điều kiện Allocatable.
- **Kết quả Mong đợi:** Chặn tuyệt đối xuất bán. Lô hiển thị cảnh báo đỏ `EXPIRED` với ghi chú quá hạn 1 ngày.
- **Quy tắc Liên quan:** `BR-BE-004`, `BR-BE-009`.

---

### TC-05: Hai Lô Cùng Thuốc Có Hạn Dùng Khác Nhau
- **Tiền điều kiện:** Thuốc $P$ có 2 lô: Lô $B_1$ (`expiry = 2027-02-01`, `free = 20`) và Lô $B_2$ (`expiry = 2027-08-01`, `free = 50`).
- **Dữ liệu đầu vào:** Khách mua 10 đơn vị tại POS.
- **Hành động:** Bấm thanh toán đơn hàng.
- **Kết quả Mong đợi:** Hệ thống bắt buộc xuất toàn bộ 10 đơn vị từ Lô $B_1$ (do có hạn sớm hơn). Lô $B_2$ hoàn toàn không bị trừ tồn.
- **Quy tắc Liên quan:** `BR-BE-010`, `BR-BE-012`.

---

### TC-06: Hai Lô Có Cùng Hạn Dùng (Trùng Ngày Hết Hạn)
- **Tiền điều kiện:** Thuốc $P$ có Lô $B_{10}$ (`expiry = 2027-05-01`, `batch_id = 10`, `free = 20`) và Lô $B_{12}$ (`expiry = 2027-05-01`, `batch_id = 12`, `free = 30`).
- **Dữ liệu đầu vào:** Khách mua 15 đơn vị tại POS.
- **Hành động:** Bấm thanh toán đơn hàng.
- **Kết quả Mong đợi:** Do trùng `expiry_date`, tiêu chí Tie-breaker được kích hoạt: Lô $B_{10}$ có `batch_id` nhỏ hơn (nhập trước) được ưu tiên xuất trước 15 đơn vị. Lô $B_{12}$ giữ nguyên tồn.
- **Quy tắc Liên quan:** `BR-BE-010`.

---

### TC-07: Một Lô Không Đủ Số Lượng Cần Xuất (Phân Bổ Tách Đa Lô)
- **Tiền điều kiện:** Thuốc $P$ có Lô $B_1$ (`expiry = 2027-01-01`, `free = 10`) và Lô $B_2$ (`expiry = 2027-06-01`, `free = 40`).
- **Dữ liệu đầu vào:** Khách mua 25 đơn vị tại quầy POS.
- **Hành động:** Bấm thanh toán đơn hàng.
- **Kết quả Mong đợi:** Hệ thống tự động phân bổ: 10 đơn vị từ Lô $B_1$ (hết sạch tồn lô $B_1$) và 15 đơn vị từ Lô $B_2$. Bảng `sale_item_batch_allocations` lưu 2 dòng phân bổ; biên lai in ra thể hiện rõ 2 số lô kèm HSD tương ứng.
- **Quy tắc Liên quan:** `BR-BE-011`.

---

### TC-08: Cùng Một Lô Xuất Hiện trong Nhiều Lần Nhập Hàng
- **Tiền điều kiện:** Trong kho đã có Lô $B_1$ (`product_id = 5`, `batch_number = 'LOT-99'`, `expiry = 2027-10-10`, `on_hand = 30`).
- **Dữ liệu đầu vào:** Nhà thuốc nhập thêm phiếu nhập mới chứa Thuốc ID 5, `batch_number = 'LOT-99'`, `expiry = 2027-10-10`, số lượng 50 đơn vị.
- **Hành động:** Chủ tiệm bấm xác nhận phiếu nhập (`confirmReceipt`).
- **Kết quả Mong đợi:** Không sinh ra bản ghi lô mới trong CSDL. Tồn kho của Lô $B_1$ được cập nhật tăng từ 30 lên 80 (`30 + 50 = 80`). Ghi nhận một dòng biến động kho loại nhập hàng liên kết với phiếu nhập mới.
- **Quy tắc Liên quan:** `BR-BE-001`, `BR-BE-002`.

---

### TC-09: Hạn Dùng Nhập Mới Mâu Thuẫn với Dữ Liệu Lô Cũ Đã Có
- **Tiền điều kiện:** Trong kho đã có Lô $B_1$ (`product_id = 5`, `batch_number = 'LOT-99'`, `expiry = 2027-10-10`).
- **Dữ liệu đầu vào:** Phiếu nhập hàng mới khai báo Thuốc ID 5, cùng số lô `'LOT-99'` nhưng nhập Hạn dùng là `2028-05-01`.
- **Hành động:** Bấm kiểm tra hoặc xác nhận phiếu nhập.
- **Kết quả Mong đợi:** Hệ thống cảnh báo mâu thuẫn dữ liệu: Cùng một số lô của nhà sản xuất không thể có hai hạn sử dụng khác nhau. Yêu cầu Dược sĩ đối soát lại bao bì và hóa đơn.
- **Quy tắc Liên quan:** `BR-BE-008`.

---

### TC-10: Cố Tình Sửa Hạn Dùng Sau Khi Đã Có Giao Dịch
- **Tiền điều kiện:** Lô $B_1$ đã phát sinh ít nhất một hóa đơn bán lẻ thành công.
- **Dữ liệu đầu vào:** Người dùng gửi request sửa `expiry_date` của Lô $B_1$.
- **Hành động:** Hệ thống kiểm tra ràng buộc toàn vẹn.
- **Kết quả Mong đợi:** Hệ thống từ chối yêu cầu cập nhật; báo lỗi không được phép sửa đổi thông tin hạn dùng của lô đã lưu vết giao dịch lịch sử.
- **Quy tắc Liên quan:** `BR-BE-015`.

---

### TC-11: Lô Còn Hạn nhưng Bị Khóa Thủ Công (`BI_KHOA`)
- **Tiền điều kiện:** Lô $B_1$ có hạn xa (`2028-01-01`), tồn kho 100, nhưng bị Chủ tiệm chuyển trạng thái `status = 'BI_KHOA'`.
- **Dữ liệu đầu vào:** Quét bán thuốc tại quầy POS.
- **Hành động:** Hệ thống tìm kiếm lô Allocatable.
- **Kết quả Mong đợi:** Lô $B_1$ bị loại bỏ hoàn toàn khỏi luồng bán vì vi phạm điều kiện `status IN ('CO_SAN', 'SAP_HET_HAN')`. Không thể xuất bán cho đến khi Chủ tiệm thực hiện mở khóa hợp lệ.
- **Quy tắc Liên quan:** `BR-BE-006`, `BR-BE-009`, `BR-BE-013`.

---

### TC-12: Hàng Hoàn Trả Giao Thất Bại Thuộc Lô Đã Hết Hạn
- **Tiền điều kiện:** Đơn hàng online xuất kho Lô $B_5$ đi giao từ 5 ngày trước. Trong thời gian Shipper đi giao, Lô $B_5$ vừa bước qua ngày hết hạn. Khách từ chối nhận hàng.
- **Dữ liệu đầu vào:** Shipper mang kiện hàng về quầy thuốc làm thủ tục hoàn trả (`handleReturn`).
- **Hành động:** Dược sĩ bấm xác nhận nhận lại hàng.
- **Kết quả Mong đợi:** Số lượng thuốc được hoàn trả vào Lô $B_5$, nhưng hệ thống kiểm tra thấy lô đã hết hạn nên tự động chuyển trạng thái thành `HET_HAN` và cô lập vào kho chờ hủy, không cộng vào tồn khả dụng bán (`Saleable`).
- **Quy tắc Liên quan:** `BR-BE-004`, `BR-BE-017`.

---

### TC-13: Lô Bị Hết Hạn Ngay trong Lúc Đang Lập Giao Dịch
- **Tiền điều kiện:** Lúc 23:59:50 ngày `2026-10-31`, Dược sĩ mở giỏ hàng POS chứa Lô $B_6$ có hạn là `2026-10-31`. Đúng 00:00:05 ngày `2026-11-01`, Dược sĩ mới bấm nút xác nhận thanh toán.
- **Dữ liệu đầu vào:** Request thanh toán gửi lên máy chủ vào lúc 00:00:05.
- **Hành động:** `PosDAO.completeSale` thực thi bên trong Transaction với `SELECT ... FOR UPDATE` kèm điều kiện `expiry_date > CURDATE()`.
- **Kết quả Mong đợi:** Lúc này `CURDATE()` của máy chủ đã là `2026-11-01`, điều kiện `2026-10-31 > 2026-11-01` bị sai $\rightarrow$ Lô $B_6$ bị loại bỏ tức thời $\rightarrow$ Báo lỗi thiếu tồn kho khả dụng $\rightarrow$ Giao dịch bị hủy bỏ an toàn, ngăn chặn 100% việc lọt thuốc hết hạn ra quầy.
- **Quy tắc Liên quan:** `BR-BE-004`, `BR-BE-016`.

---

## 11. RANH GIỚI & PHỤ THUỘC NGHIỆP VỤ (BOUNDARIES & DEPENDENCIES)

```mermaid
graph LR
    MED["06_MEDICINE_RULES<br>(Thuốc, SKU, Đơn vị bán lẻ)"] --> BATCH["07_BATCH_EXPIRY_RULES<br>(Lô, Hạn dùng, FEFO, Cảnh báo)"]
    BATCH --> INV["08_INVENTORY_RULES<br>(Tồn 3 tầng, Cân đối kho, Audit)"]
    BATCH --> PUR["09_PURCHASE_RULES<br>(Chứng từ PO, Nhà CC, Tiếp nhận)"]
    BATCH --> SALE["10_SALES_RULES<br>(Thanh toán POS, Hóa đơn GPP)"]
    BATCH --> RET["12_RETURN_RULES<br>(Kiểm định hàng trả, Hoàn kho)"]
```

1. **Ranh giới với `06_MEDICINE_RULES.md`:**
   - `MEDICINE_RULES` quản lý định danh thuốc, hoạt chất, hàm lượng, giá niêm yết và trạng thái thuốc chung (`products`).
   - `BATCH_EXPIRY_RULES` kế thừa `product_id` và `selling_unit` từ thuốc, chỉ tập trung quản lý chi tiết từng mẻ hàng cụ thể (`inventory_batches`).
2. **Điểm giao thoa cần đối chiếu khi xây dựng `08_INVENTORY_RULES.md`:**
   - Công thức tính tồn kho 3 tầng: $\text{Saleable} = \sum (\text{on\_hand} - \text{reserved})$ bắt buộc chỉ tính trên tập các lô Allocatable theo định nghĩa tại `BR-BE-009`.
   - Quy trình điều chỉnh kho vỡ hỏng và kiểm kê đối soát phải chỉ định rõ mã Lô (`batch_id`) bị tác động.
3. **Điểm giao thoa cần đối chiếu khi xây dựng `09_PURCHASE_RULES.md`:**
   - Quy trình tiếp nhận hàng bắt buộc phải có bước kiểm định Hạn dùng tối thiểu (`BR-BE-007`) và từ chối nhập thuốc cận hạn/hết hạn (`BR-BE-008`).
4. **Điểm giao thoa cần đối chiếu khi xây dựng `10_SALES_RULES.md`:**
   - Hóa đơn bán lẻ bắt buộc phải thể hiện thông tin Số Lô và Hạn Dùng theo từng dòng thuốc xuất bán FEFO (`BR-BE-010`, `BR-BE-011`).

---

## 12. MA TRẬN TRUY VẾT YÊU CẦU (TRACEABILITY MATRIX)

| Mã Quy tắc | Tên Quy tắc Nghiệp vụ Lô | BRQ ID Tương ứng | FR ID Tương ứng | User Story Tương ứng | Nguồn Mã nguồn Kiểm chứng |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `BR-BE-001` | Định danh Lô qua Cặp Khóa Duy nhất | `BRQ-011` | `FR-PUR-02`, `FR-INV-02` | `US-PUR-02` | `db_vi_full.sql:339 (uq_product_batch)` |
| `BR-BE-002` | Hợp nhất Tồn kho Khi Nhập Lô Cũ | `BRQ-011` | `FR-PUR-02` | `US-PUR-02` | `GoodsReceiptDAO.java:445 (increaseOnHand)` |
| `BR-BE-003` | Tính Bắt buộc & Định dạng Hạn Dùng | `BRQ-011` | `FR-PUR-02` | `US-PUR-02` | `db_vi_full.sql:330 (expiry_date NOT NULL)` |
| `BR-BE-004` | Xác định Thời điểm Hết Hạn Tuyệt đối | `BRQ-015` | `FR-POS-02`, `FR-INV-02` | `US-POS-02` | `InventoryDAO.java:statusForExpiry()`, `ALLOCATABLE` |
| `BR-BE-005` | Phân loại Lô Cận Hạn theo Ngưỡng Động | `BRQ-032` | `FR-INV-03` | `US-INV-02` | `InventoryAlertDAO.java:41`, `NEAR_EXPIRY_DAYS = 90` |
| `BR-BE-006` | Độc lập giữa Thời gian và Quản trị Lô | `BRQ-007` | `FR-INV-02` | `US-INV-02` | `InventoryDAO.java:575-600` |
| `BR-BE-007` | Kiểm soát Hạn Dùng Nhập Tối thiểu | `BRQ-012` | `FR-PUR-02` | `US-PUR-02` | `01_BUSINESS_REQUIREMENTS.md:BRQ-012` |
| `BR-BE-008` | Cấm Nhập Lô Hết Hạn / Lệch HSD Lô Cũ | `BRQ-011`, `BRQ-015`| `FR-PUR-02` | `US-PUR-02` | `GoodsReceiptDAO.java`, `00_police/03_PROJECT_RULES` |
| `BR-BE-009` | Điều kiện Tiên quyết Xuất Bán Allocatable | `BRQ-014`, `BRQ-015`| `FR-POS-02`, `FR-ECO-03` | `US-POS-02` | `InventoryDAO.java:27 (ALLOCATABLE)` |
| `BR-BE-010` | Thuật toán Phân bổ FEFO & Tie-Breaker | `BRQ-014` | `FR-POS-02`, `FR-ECO-03` | `US-POS-02` | `PosDAO.java:260 (ORDER BY expiry, batch_id)` |
| `BR-BE-011` | Phân bổ Tách Đa Lô (Split Allocation) | `BRQ-014`, `BRQ-016`| `FR-POS-02` | `US-POS-02` | `PosDAO.java:270-285` |
| `BR-BE-012` | Khóa Cứng FEFO — Cấm Chọn Lô Quầy | `BRQ-014`, `BRQ-022`| `FR-POS-01`, `FR-POS-02` | `US-POS-01` | `PosServlet.java`, `PosDAO.java` |
| `BR-BE-013` | Thẩm quyền và Ràng buộc Khóa Lô | `BRQ-018` | `FR-INV-02` | `US-INV-02` | `InventoryDAO.java:565-575 (check reserved)` |
| `BR-BE-014` | Điều kiện Mở khóa Lô Tự động | `BRQ-018` | `FR-INV-02` | `US-INV-02` | `InventoryDAO.java:580-595 (check expiry)` |
| `BR-BE-015` | Bất biến Lô Đã Giao dịch & Cấm Xóa Cứng | `BRQ-007`, `BRQ-018`| `FR-INV-02` | `US-INV-02` | `db_vi_full.sql:715 (FK RESTRICT)` |
| `BR-BE-016` | Kiểm tra Lại Trạng thái Lô Tức thời | `BRQ-015`, `BRQ-016`| `FR-POS-02`, `FR-ECO-03` | `US-POS-02` | `PosDAO.java:230-240 (SELECT FOR UPDATE)` |
| `BR-BE-017` | Xử lý Lô Thuốc Hoàn Trả Giao Thất bại | `BRQ-030` | `FR-FUL-03` | `US-FUL-03` | `DeliveryServlet.java`, `DeliveryDAO.java` |
| `BR-BE-018` | Cơ chế Cảnh báo Lô Động Không Lưu Bảng | `BRQ-032` | `FR-INV-03` | `US-INV-02` | `InventoryAlertDAO.java:21-25` |

---

## 13. MÂU THUẪN, GIẢ ĐỊNH & CÂU HỎI CẦN XÁC NHẬN

| Mã Vấn đề | Nội dung Vấn đề / Quyết định Chưa Chốt | Nguồn Tài liệu Đối chiếu | Tác động Nghiệp vụ | Đề xuất Xử lý & Trạng thái |
| :---: | :--- | :--- | :--- | :---: |
| **OQ-BER-01** | **Xử lý mâu thuẫn HSD khi nhập trùng Số Lô cũ:** Nếu phiếu nhập mới có cùng số lô của cùng 1 thuốc nhưng ghi Hạn dùng khác với lô đang có trong kho thì xử lý thế nào? | `GoodsReceiptDAO.java` vs Thực tiễn bao bì dược | Nếu ghi đè HSD cũ sẽ làm sai lệch các lô đã bán trước; nếu tạo lô mới sẽ vi phạm unique key `(product_id, batch_number)`. | Đề xuất: Bắt buộc từ chối xác nhận phiếu nhập và yêu cầu Dược sĩ kiểm tra lại thông tin nhà cung cấp.<br>`PENDING CONFIRMATION` |
| **OQ-BER-02** | **Ngưỡng hạn dùng tối thiểu khi nhập kho (`BR-BE-007`):** Nhà thuốc áp dụng cố định ngưỡng 6 tháng (180 ngày) hay cấu hình linh hoạt theo từng nhóm thuốc (ví dụ: vắc xin cho phép 3 tháng)? | `01_BUSINESS_REQUIREMENTS.md:BRQ-012` | Ảnh hưởng đến tỷ lệ từ chối tiếp nhận hàng từ các nhà phân phối dược phẩm. | Đề xuất: Mặc định cảnh báo ở mốc 180 ngày, cho phép Chủ tiệm phê duyệt nhập ngoại lệ có ghi chú giải trình.<br>`PENDING CONFIRMATION` |
| **OQ-BER-03** | **Cơ chế ghi Ngày sản xuất (NSX):** Trong CSDL hiện tại bảng `inventory_batches` chưa có cột `manufacturing_date`, chỉ có `expiry_date`. Đồ án có cần bổ sung cột này không? | `db_vi_full.sql:324` | Nếu bổ sung cột NSX phải cập nhật schema CSDL và các form nhập kho. | Đề xuất: Giữ nguyên schema v1.0 chỉ bắt buộc `expiry_date` (đúng chuẩn GPP tối thiểu). Chuyển `manufacturing_date` sang Phase 2.<br>`APPROVED BY ARCHITECT` |
| **OQ-BER-04** | **Quy ước Hạn dùng chỉ ghi Tháng/Năm:** Đối với thuốc ghi nhãn "HSD: 12/2026", quy ước lấy ngày cuối tháng (`2026-12-31`) hay ngày đầu tháng (`2026-12-01`)? | Tập quán ngành Dược Việt Nam | Lấy ngày đầu tháng sẽ làm thuốc bị hết hạn sớm hơn 30 ngày so với hạn thực tế của nhà sản xuất. | Đề xuất: Áp dụng quy ước chuẩn của Cục Quản lý Dược: Hạn dùng là ngày cuối cùng của tháng ghi trên nhãn (`2026-12-31`).<br>`APPROVED BY ARCHITECT` |

---

## 14. LỊCH SỬ THAY ĐỔI TÀI LIỆU (REVISION HISTORY)

| Phiên bản | Ngày cập nhật | Người thực hiện | Tóm tắt Nội dung Thay đổi Chi tiết | Trạng thái Phê duyệt |
| :---: | :---: | :--- | :--- | :---: |
| **v1.0** | 31/10/2026 | Senior Business Analyst & Pharmacy Domain Analyst | Khởi tạo hoàn chỉnh tài liệu `07_BATCH_EXPIRY_RULES.md` theo chuẩn cấu trúc 14 phần; ban hành 18 Quy tắc nghiệp vụ chuyên sâu `BR-BE-001` $\rightarrow$ `BR-BE-018`; thiết lập ma trận điều kiện lô, công thức tính toán thời gian, 13 kịch bản kiểm chứng thực tế và ma trận truy vết RTM kết nối với mã nguồn `Pharma_Flow-main`. | `APPROVED BY ARCHITECT` |

