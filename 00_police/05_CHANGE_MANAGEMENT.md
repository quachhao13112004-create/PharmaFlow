# QUY TRÌNH QUẢN LÝ THAY ĐỔI DỰ ÁN PHARMAFLOW (05_CHANGE_MANAGEMENT)

### CHANGE MANAGEMENT PROCESS & CONTROL DIRECTIVE

#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT**                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| :----------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Mã tài liệu (Document ID)**     | `ISP392-IS2005-G3-POL-CM-v1.0`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| **Dự án (Project)**                | PharmaFlow — Smart Pharmacy Inventory & POS                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| **Khóa học / Học phần**          | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| **Phiên bản (Version)**            | v1.0 — Baseline Draft for Review                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| **Trạng thái (Status)**            | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Thẩm quyền biên soạn**         | Senior Software Architect, Project Governance Specialist & Technical Lead (vai trò biên soạn, không phải thẩm quyền phê duyệt)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| **Ngày ban hành**                  | 26/10/2026                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| **Tài liệu tham chiếu căn cứ**  | - [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md)- [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md)- [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md)- [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)- [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md)- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) → [`04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md)- [`05_Development/Pharma_Flow-main/rule.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/rule.md) |

> [!NOTE]
> **Về tên file:** Yêu cầu nhiệm vụ ghi đồng thời `05.CHANGE_MANAGEMENT.md` và `05_CHANGE_MANAGEMENT.md`. Tài liệu được lưu với tên **`05_CHANGE_MANAGEMENT.md`** để thống nhất với quy ước tiền tố `NN_` tại `04_DOCUMENT_RULES.md` §3.2 và các file `01_` → `04_` hiện có. Xem `OQ-CM-01`.

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

|  Phiên bản  |   Ngày   | Người thực hiện                            | Tóm tắt nội dung thay đổi                                                                                | Trạng thái |
| :------------: | :--------: | :--------------------------------------------- | :------------------------------------------------------------------------------------------------------------ | :----------: |
| **v1.0** | 26/10/2026 | AI Agent (soạn thảo theo yêu cầu nhóm G3) | Khởi tạo quy trình quản lý thay đổi 12 phần, kèm 8 biểu mẫu/checklist và danh sách vấn đề mở | Chờ duyệt |

---

## MỤC LỤC

1. [Purpose &amp; Scope](#1-purpose--scope-mục-đích--phạm-vi)
2. [Change Categories](#2-change-categories-phân-loại-thay-đổi)
3. [Change Request Standards](#3-change-request-standards-tiêu-chuẩn-yêu-cầu-thay-đổi)
4. [Impact Assessment](#4-impact-assessment-đánh-giá-tác-động)
5. [Risk Classification](#5-risk-classification-phân-loại-rủi-ro)
6. [Approval Authority](#6-approval-authority-thẩm-quyền-phê-duyệt)
7. [Change Workflow](#7-change-workflow-quy-trình-thay-đổi)
8. [AI Change Permissions](#8-ai-change-permissions-quyền-thay-đổi-của-ai)
9. [Implementation &amp; Rollback](#9-implementation--rollback-triển-khai--khôi-phục)
10. [Documentation Updates](#10-documentation-updates-cập-nhật-tài-liệu)
11. [Verification &amp; Closure](#11-verification--closure-xác-minh--đóng-thay-đổi)
12. [Audit &amp; Change History](#12-audit--change-history-kiểm-toán--lịch-sử-thay-đổi)
13. [Phụ lục: Biểu mẫu &amp; Checklist](#13-phụ-lục-biểu-mẫu--checklist)
14. [Open Questions](#14-open-questions-các-vấn-đề-cần-xác-nhận)

---

## QUY ƯỚC NHÃN TRẠNG THÁI TRONG TÀI LIỆU NÀY

| Nhãn                      | Ý nghĩa                                                                                                             |
| :------------------------- | :-------------------------------------------------------------------------------------------------------------------- |
| `[VERIFIED]`             | Dữ kiện đã kiểm chứng trực tiếp trong repository (cây thư mục, mã nguồn, CSDL, tài liệu hiện có).    |
| `[PROPOSED]`             | Quy định do tài liệu này đề xuất; **chưa có hiệu lực bắt buộc** cho đến khi được xác nhận. |
| `[PENDING CONFIRMATION]` | Phụ thuộc vào một quyết định cụ thể đang chờ (liên kết tới mục Open Questions).                        |
| `[MISSING]`              | Tài liệu/thành phần được nhắc tới nhưng chưa tồn tại trong repository.                                   |

---

## 0. HIỆN TRẠNG ĐÃ XÁC MINH (VERIFIED BASELINE)

Trước khi đặt quy trình, các dữ kiện sau đã được kiểm tra trực tiếp ngày 26/10/2026:

| Hạng mục                                       | Kết quả kiểm tra                                                                                                                                               |     Nhãn     |
| :----------------------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------: |
| Quản lý phiên bản mã nguồn                 | Repository có thư mục `.git` tại gốc `FA26_ISP392_IS2005_G3/`                                                                                            | `[VERIFIED]` |
| Tài liệu chính sách hiện có                | `00_police/01_README.md`, `02_AI_INSTRUCTIONS.md`, `03_PROJECT_RULES.md`, `04_DOCUMENT_RULES.md` (và `p1.txt` – ghi chú prompt, không phải policy) | `[VERIFIED]` |
| Tài liệu chuyên biệt về dữ liệu/bảo mật | `DATA_RULES.md`, `SECURITY_RULES.md`                                                                                                                          | `[MISSING]` |
| Thư mục `04_Implement/`                      | Chỉ có `.gitkeep`; chưa có `TECH_STACK.md`, `PROJECT_STRUCTURE.md`                                                                                      | `[MISSING]` |
| Change Register / Change Log riêng              | Chưa tồn tại trong repository                                                                                                                                  | `[MISSING]` |
| Thư mục migration CSDL                         | Không có; CSDL được mô tả bằng script đầy đủ `db.sql` và `db_vi_full.sql`                                                                        | `[VERIFIED]` |
| Kiểm thử tự động                            | Chỉ có `test/payment/VnpayPaymentTest.java` và `test/payment/payment-status.test.js`; **không có** test tự động cho POS, kho, FEFO, nhập hàng | `[VERIFIED]` |
| Kế hoạch kỹ thuật đã thực hiện           | `Pharma_Flow-main/plans/` có các thư mục đặt tên dạng `YYMMDD[-HHMM]-slug` (vd. `261005-local-mysql-connection`)                                    | `[VERIFIED]` |
| Vai trò hệ thống trong CSDL                   | Bảng `roles` có `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG` (và `KHACH_HANG` theo tài liệu yêu cầu)                                  | `[VERIFIED]` |

> [!WARNING]
> **Mâu thuẫn tài liệu đã phát hiện** (không tự giải quyết, xem mục 14):
>
> 1. `rule.md` §8 ghi luồng đăng nhập `DUOC_SI→/staff`, `NHAN_VIEN→/pos`, trong khi bảng `roles` của `db_vi_full.sql` và `04_ROLES_PERMISSIONS.md` dùng `NHAN_VIEN_GIAO_HANG` và không có `DUOC_SI` (`OQ-CM-04`).
> 2. `rule.md` §4 ghi nguồn chân lý CSDL là `../db_pharma.sql` — file này không tồn tại; các tài liệu khác dùng `db_vi_full.sql`; repository còn có `db.sql` (`OQ-CM-05`).
> 3. `03_PROJECT_RULES.md` gắn nhãn `[APPROVED]` cho từng quy tắc PR-001 → PR-038 trong khi trạng thái tài liệu là `DRAFT — PENDING CONFIRMATION`, trái với `04_DOCUMENT_RULES.md` §7 (`OQ-CM-06`).

---

## 1. PURPOSE & SCOPE (MỤC ĐÍCH & PHẠM VI)

### 1.1. Mục đích

Tài liệu quy định cách **đề xuất → đánh giá → phê duyệt → triển khai → kiểm thử → ghi nhận** mọi thay đổi trong dự án PharmaFlow, nhằm:

- Bảo vệ 7 luồng nghiệp vụ cốt lõi SWL 2.1 → 2.7 khỏi hồi quy (tham chiếu `PR-031`).
- Bảo vệ dữ liệu tồn kho, lô/hạn dùng, giao dịch bán hàng và thanh toán (tham chiếu `PR-013` → `PR-018`).
- Bảo đảm mọi thay đổi đều truy vết được tới yêu cầu nguồn (tham chiếu `04_DOCUMENT_RULES.md` §8).
- Ngăn AI hoặc cá nhân bỏ qua quy trình phê duyệt.

### 1.2. Phạm vi

Áp dụng cho mọi thay đổi đối với:

- Tài liệu trong `00_police/` → `06_Reports/`.
- Mã nguồn, cấu hình build, thư viện trong `05_Development/Pharma_Flow-main/`.
- Script CSDL (`db.sql`, `db_vi_full.sql`) và dữ liệu.
- Phạm vi dự án (In-Scope / Partial / Out-of-Scope) tại `02_PROJECT_SCOPE.md`.

### 1.3. Quan hệ với tài liệu khác (không lặp lại nội dung)

| Chủ đề                                       | Tài liệu sở hữu                      | Tài liệu này chỉ                            |
| :---------------------------------------------- | :--------------------------------------- | :---------------------------------------------- |
| Hành vi tổng quát của AI                    | `02_AI_INSTRUCTIONS.md` §5, §11      | Bổ sung ranh giới quyền thay đổi (mục 8)  |
| Nguyên tắc dự án, ma trận phê duyệt gốc | `03_PROJECT_RULES.md` PR-033 → PR-035 | Chi tiết hóa thành quy trình                |
| Đánh số version, trạng thái tài liệu     | `04_DOCUMENT_RULES.md` §6, §7        | Tham chiếu khi cập nhật tài liệu (mục 10) |
| Quy chuẩn code                                 | `rule.md`                              | Tham chiếu khi triển khai (mục 9)            |

---

## 2. CHANGE CATEGORIES (PHÂN LOẠI THAY ĐỔI)

`[PROPOSED]` — Mỗi Change Request (CR) phải thuộc đúng **một** loại chính:

| Mã loại | Tên loại                  | Ví dụ trong PharmaFlow                                                                |
| :-------: | :-------------------------- | :-------------------------------------------------------------------------------------- |
|  `DOC`  | Tài liệu                  | Sửa `03_MODULE_LIST.md`, cập nhật RTM trong `02_FUNCTIONAL_REQUIREMENTS.md`      |
| `SCOPE` | Phạm vi / Yêu cầu        | Chuyển UC27 (quy đổi đơn vị) từ Partial sang In-Scope; thêm/bớt Use Case       |
| `CODE` | Mã nguồn chức năng      | Sửa logic `PosServlet`, thêm màn hình JSP, sửa lỗi hiển thị                   |
|  `DB`  | Cấu trúc / dữ liệu CSDL | `ALTER TABLE`, thêm cột, thêm enum trạng thái, sửa dữ liệu seed               |
|  `SEC`  | Bảo mật / phân quyền    | Đổi quyền truy cập URL `/admin/*`, đổi cách băm mật khẩu                    |
| `CONF` | Cấu hình / thư viện     | Thêm JAR vào `web/WEB-INF/lib/`, sửa `build.xml`, đổi cấu hình VNPAY Sandbox |
|  `UI`  | Giao diện thuần           | Đổi CSS, bố cục, nhãn hiển thị không đổi logic                                |

**Thay đổi khẩn cấp (`EMERGENCY`)** là cờ bổ sung, không phải loại riêng — xem mục 7.3.

---

## 3. CHANGE REQUEST STANDARDS (TIÊU CHUẨN YÊU CẦU THAY ĐỔI)

### 3.1. Mã định danh CR — `[PROPOSED]`

$$
\textbf{CR-[YYYY]-[NNN]}
$$

- `YYYY`: năm tạo; `NNN`: số thứ tự tăng dần 3 chữ số, **không tái sử dụng** kể cả khi CR bị từ chối hoặc hủy.
- Ví dụ: `CR-2026-001`, `CR-2026-002`.
- Nơi cấp số: Change Register (mục 12.1) — hiện `[MISSING]`, vị trí đề xuất xem `OQ-CM-02`.

### 3.2. Trường bắt buộc của một CR — `[PROPOSED]`

Một CR **không được đưa vào đánh giá** nếu thiếu bất kỳ trường nào sau:

1. Mã CR, ngày tạo, người đề xuất.
2. Loại thay đổi (mục 2).
3. Mô tả hiện trạng và mong muốn (có bằng chứng: đường dẫn file, dòng code, ảnh chụp lỗi).
4. Lý do / căn cứ (liên kết tới `BR`, `FR`, `NFR`, `PR`, `UC`, `SWL` hoặc chỉ dẫn của giảng viên).
5. Phạm vi file/bảng dự kiến bị ảnh hưởng.
6. Đánh giá tác động (mục 4) và mức rủi ro (mục 5).

Biểu mẫu đầy đủ: **Phụ lục 13.1**.

### 3.3. Trạng thái của CR — `[PROPOSED]`

`SUBMITTED` → `UNDER_ASSESSMENT` → `PENDING_APPROVAL` → `APPROVED` / `REJECTED` / `DEFERRED` → `IN_PROGRESS` → `VERIFYING` → `CLOSED` (hoặc `ROLLED_BACK`).

> [!IMPORTANT]
> Chỉ người có thẩm quyền theo mục 6 mới chuyển CR sang `APPROVED`. AI và người đề xuất **không được** tự gán trạng thái này.

---

## 4. IMPACT ASSESSMENT (ĐÁNH GIÁ TÁC ĐỘNG)

### 4.1. Phương pháp — `[PROPOSED]`

Người đánh giá trả lời đủ 8 câu hỏi tác động. Mỗi câu "Có" phải kèm danh sách cụ thể:

|  #  | Câu hỏi tác động                                                                   | Cách kiểm tra                                                                                                                                 |
| :-: | :-------------------------------------------------------------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------- |
| I-1 | Thay đổi có chạm vào số lượng tồn kho (on-hand / reserved / available) không? | Tìm trong `InventoryDAO`, `PosDAO`, `OnlineOrderDAO`, `DeliveryDAO`, `GoodsReceiptDAO`, `InventoryAdjustmentDAO`, `StocktakeDAO` |
| I-2 | Có chạm vào lô, hạn dùng, thứ tự FEFO không?                                   | Bảng `inventory_batches`, `sale_item_batch_allocations`                                                                                    |
| I-3 | Có chạm vào thuốc kê đơn (Rx) hoặc bảng `prescriptions` không?              | `product_type`, `PosServlet`, `CartServlet`                                                                                               |
| I-4 | Có chạm vào tiền, thanh toán, VNPAY không?                                        | `VnpayPaymentServlet`, `VnpayPaymentDAO`, `online_payments`, `sale_transactions`                                                        |
| I-5 | Có đổi phân quyền, session, xác thực không?                                     | `AuthenController`, kiểm tra role trong các Servlet                                                                                         |
| I-6 | Có đổi cấu trúc bảng, cột, enum, khóa ngoại không?                            | So sánh với `db_vi_full.sql`                                                                                                                |
| I-7 | Ảnh hưởng tới luồng SWL nào (2.1 → 2.7)?                                         | Ma trận `02_PROJECT_SCOPE.md` §6.2                                                                                                          |
| I-8 | Những tài liệu nào phải cập nhật?                                                | RTM trong `02_FUNCTIONAL_REQUIREMENTS.md` §5                                                                                                 |

### 4.2. Kỹ thuật bắt buộc khi đánh giá thay đổi `CODE`/`DB`

- Tìm toàn bộ nơi gọi phương thức/bảng/cột bị sửa (ví dụ bằng tìm kiếm văn bản trên `src/java/` và `web/`) — tham chiếu `PR-034`.
- Ghi rõ "không tìm thấy" thay vì bỏ trống.

Biểu mẫu: **Phụ lục 13.2**.

---

## 5. RISK CLASSIFICATION (PHÂN LOẠI RỦI RO)

### 5.1. Ma trận rủi ro — `[PROPOSED]`

Rủi ro = **Mức độ ảnh hưởng** × **Khả năng xảy ra sự cố**.

| Ảnh hưởng ↓ / Khả năng →                                                                                            |   Thấp   | Trung bình |     Cao     |
| :------------------------------------------------------------------------------------------------------------------------- | :-------: | :---------: | :---------: |
| **Nghiêm trọng** (sai tồn kho, bán thuốc hết hạn/Rx sai quy định, sai tiền, lộ dữ liệu, mất dữ liệu) |  🟠 HIGH  | 🔴 CRITICAL | 🔴 CRITICAL |
| **Đáng kể** (hỏng 1 luồng SWL, sai báo cáo, lỗi phân quyền không lộ dữ liệu)                           | 🟡 MEDIUM |   🟠 HIGH   |   🟠 HIGH   |
| **Nhỏ** (lỗi hiển thị, chính tả, tài liệu)                                                                   |  🟢 LOW  |   🟢 LOW   |  🟡 MEDIUM  |

### 5.2. Quy tắc nâng mức tối thiểu — `[PROPOSED]`

Bất kể kết quả ma trận, CR được nâng tối thiểu lên:

- **HIGH** nếu trả lời "Có" ở bất kỳ câu I-1 → I-5 (mục 4.1).
- **CRITICAL** nếu thuộc loại `DB` có xóa/đổi tên cột, xóa dữ liệu, hoặc thay đổi tác động tới dữ liệu thật (production).
- **LOW** chỉ áp dụng khi I-1 → I-7 đều là "Không".

### 5.3. Yêu cầu theo mức rủi ro — `[PROPOSED]`

|   Mức   |   Đánh giá tác động   |         Kế hoạch kiểm thử         |        Kế hoạch rollback        | Sao lưu CSDL trước khi làm |
| :------: | :--------------------------: | :-----------------------------------: | :-------------------------------: | :----------------------------: |
|   LOW   |     Rút gọn (I-7, I-8)     | Kiểm tra thủ công phần thay đổi |            Git revert            |             Không             |
|  MEDIUM  |          Đầy đủ          |         Luồng SWL liên quan         |            Git revert            |  Không, trừ khi có `DB`  |
|   HIGH   |          Đầy đủ          |   Luồng SWL liên quan + ca biên   |  Văn bản, có bước cụ thể  |      Có nếu chạm CSDL      |
| CRITICAL | Đầy đủ + rà soát chéo |            Toàn bộ 7 SWL            | Văn bản + đã thử khôi phục |      **Bắt buộc**      |

---

## 6. APPROVAL AUTHORITY (THẨM QUYỀN PHÊ DUYỆT)

> [!IMPORTANT]
> **Toàn bộ mục 6 có trạng thái `[PENDING CONFIRMATION]`** (xem `OQ-CM-03`). Các tài liệu hiện có **chưa xác định** người cụ thể giữ vai trò "Technical Lead", "Project Sponsor/Product Owner" hay "Giảng viên phụ trách" trong việc phê duyệt thay đổi. Ma trận dưới đây kế thừa nguyên văn các vai trò đã nêu ở `03_PROJECT_RULES.md` PR-033 (bản thân PR-033 cũng đang ở tài liệu trạng thái DRAFT) và **không bổ sung vai trò mới**.

### 6.1. Ma trận phê duyệt

| Loại / Mức rủi ro | LOW                             | MEDIUM                          | HIGH                                         | CRITICAL                                     |
| :------------------- | :------------------------------ | :------------------------------ | :------------------------------------------- | :------------------------------------------- |
| `DOC`              | Peer Review                     | Peer Review                     | Technical Lead                               | Technical Lead                               |
| `UI`               | Peer Review                     | Peer Review                     | Technical Lead                               | Technical Lead                               |
| `CODE`             | Peer Review                     | Peer Review                     | Technical Lead                               | Technical Lead + Hội đồng nhóm           |
| `CONF`             | Technical Lead                  | Technical Lead                  | Technical Lead                               | Technical Lead + Hội đồng nhóm           |
| `SEC`              | Technical Lead                  | Technical Lead                  | Technical Lead + Hội đồng nhóm           | Hội đồng nhóm & Giảng viên phụ trách |
| `DB`               | Technical Lead                  | Technical Lead                  | Hội đồng nhóm & Giảng viên phụ trách | Hội đồng nhóm & Giảng viên phụ trách |
| `SCOPE`            | Project Sponsor / Product Owner | Project Sponsor / Product Owner | Project Sponsor / Product Owner              | Project Sponsor / Product Owner              |

### 6.2. Quy tắc phê duyệt

1. Người đề xuất **không** được tự phê duyệt CR của chính mình (tách bạch vai trò). `[PROPOSED]`
2. AI **không bao giờ** là người phê duyệt. `[PROPOSED]` — nhất quán với `02_AI_INSTRUCTIONS.md` §5.1.
3. Phê duyệt phải để lại dấu vết kiểm chứng được (ghi trong Change Register, comment trên Git, hoặc tin nhắn được trích dẫn có ngày giờ). Phê duyệt bằng lời nói không được ghi nhận. `[PROPOSED]`
4. Khi chưa xác định được người phê duyệt, CR dừng ở `PENDING_APPROVAL`; không được triển khai "tạm". `[PROPOSED]`

---

## 7. CHANGE WORKFLOW (QUY TRÌNH THAY ĐỔI)

### 7.1. Luồng chuẩn — `[PROPOSED]`

```mermaid
flowchart TD
    A["1. Tạo CR - cấp mã CR-YYYY-NNN"] --> B["2. Sàng lọc: đủ trường bắt buộc?"]
    B -- Thiếu --> A
    B -- Đủ --> C["3. Đánh giá tác động - 8 câu hỏi I-1..I-8"]
    C --> D["4. Phân loại rủi ro LOW/MEDIUM/HIGH/CRITICAL"]
    D --> E{"5. Phê duyệt theo ma trận mục 6"}
    E -- Từ chối --> R["REJECTED - ghi lý do"]
    E -- Hoãn --> F["DEFERRED - ghi điều kiện mở lại"]
    E -- Duyệt --> G["6. Chuẩn bị: sao lưu nếu cần, nhánh Git"]
    G --> H["7. Triển khai thay đổi tối thiểu"]
    H --> I["8. Kiểm thử theo mức rủi ro"]
    I -- Không đạt --> J["Rollback theo mục 9.3"]
    J --> K["ROLLED_BACK - ghi nguyên nhân"]
    I -- Đạt --> L["9. Cập nhật tài liệu"]
    L --> M["10. Checklist đóng thay đổi"]
    M --> N["CLOSED - ghi Change Register"]
```

### 7.2. Thay đổi không cần CR — `[PROPOSED]`

Để tránh quan liêu, các thay đổi sau **không** cần CR nhưng vẫn ghi trong commit message:

- Sửa lỗi chính tả, định dạng Markdown không đổi nghĩa (nhất quán với `OQ-DOC-03` của `04_DOCUMENT_RULES.md`).
- Thêm comment giải thích trong code không đổi logic.

Mọi thay đổi khác phải có CR.

### 7.3. Thay đổi khẩn cấp (EMERGENCY) — `[PROPOSED]`

Áp dụng khi lỗi đang chặn demo/nộp bài hoặc gây sai dữ liệu đang diễn ra:

1. Được triển khai trước khi phê duyệt đầy đủ **chỉ khi** có đồng ý tối thiểu của Technical Lead (hoặc người được chỉ định — `OQ-CM-03`).
2. Không áp dụng cho thay đổi xóa dữ liệu hoặc `ALTER TABLE` mang tính phá hủy.
3. Phải bổ sung CR đầy đủ trong vòng 24 giờ và được phê duyệt hồi tố theo ma trận mục 6.
4. AI không được tự kích hoạt quy trình khẩn cấp.

---

## 8. AI CHANGE PERMISSIONS (QUYỀN THAY ĐỔI CỦA AI)

Nguyên tắc nền đã có tại `02_AI_INSTRUCTIONS.md` §5.1. Mục này chỉ bổ sung ranh giới theo **loại và mức rủi ro CR**.

### 8.1. Bảng quyền — `[PROPOSED]`

| Hành động                                                                                     |                                   AI tự thực hiện                                   | AI thực hiện sau khi CR được duyệt | AI không được thực hiện |
| :----------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------: | :--------------------------------------: | :---------------------------: |
| Đọc file, tìm kiếm, phân tích tác động, soạn bản nháp CR                             |                                           ✅                                           |                                          |                              |
| Tạo/sửa tài liệu Markdown **đúng phạm vi người dùng yêu cầu trong phiên**     |                                           ✅                                           |                                          |                              |
| Sửa code `CODE`/`UI` mức LOW–MEDIUM theo yêu cầu trực tiếp của người dùng         | ✅ (người dùng giao việc = đề xuất; vẫn ghi CR nếu thuộc mục 7.2 trở lên) |                                          |                              |
| Sửa code mức HIGH–CRITICAL                                                                    |                                                                                        |                    ✅                    |                              |
| Thay đổi `DB` (schema, dữ liệu seed), `SEC`, `CONF` (thêm JAR)                        |                                                                                        |                    ✅                    |                              |
| Thay đổi `SCOPE` (đổi trạng thái UC In/Out-of-Scope)                                     |                                                                                        |                    ✅                    |                              |
| Chạy lệnh SQL phá hủy (`DROP`, `TRUNCATE`, `DELETE` diện rộng) trên dữ liệu thật |                                                                                        |                                          |              ❌              |
| Tự gán trạng thái `APPROVED` cho CR hoặc tài liệu                                       |                                                                                        |                                          |              ❌              |
| Bỏ qua/vô hiệu hóa kiểm thử thất bại để "cho qua"                                      |                                                                                        |                                          |              ❌              |
| Đưa secret (mật khẩu DB, `vnp_HashSecret`) vào code hoặc tài liệu                      |                                                                                        |                                          |              ❌              |
| Đổi framework/công nghệ đã khóa                                                           |                                                                                        |                                          |              ❌              |

### 8.2. Nghĩa vụ báo cáo của AI

Khi hoàn thành một thay đổi, AI báo cáo theo mẫu `02_AI_INSTRUCTIONS.md` §12.3 và bổ sung: **mã CR liên quan (nếu có), mức rủi ro đã đánh giá, kết quả kiểm thử thực tế đã chạy hay chưa chạy.**

---

## 9. IMPLEMENTATION & ROLLBACK (TRIỂN KHAI & KHÔI PHỤC)

### 9.1. Chuẩn bị trước khi triển khai — `[PROPOSED]`

1. CR ở trạng thái `APPROVED` (trừ thay đổi khẩn cấp mục 7.3).
2. Tạo nhánh Git riêng cho CR, ví dụ `cr/CR-2026-001-short-slug` (quy ước nhánh `[PENDING CONFIRMATION]` — `OQ-CM-07`).
3. Với CR chạm CSDL mức HIGH/CRITICAL: sao lưu CSDL trước (ví dụ `mysqldump` schema `pharmaflow`) và ghi tên file sao lưu vào CR. Hiện **chưa có** quy trình sao lưu được xác minh trong dự án.

### 9.2. Nguyên tắc triển khai

Tham chiếu, không lặp lại: thay đổi tối thiểu (`PR-035`), không phá vỡ SWL (`PR-031`), tuân thủ `rule.md` (Model-2 MVC, DAO kế thừa `DBContext`, JDBC transaction cho thao tác nhiều bảng).

### 9.3. Kích hoạt rollback — `[PROPOSED]`

Rollback khi có **bất kỳ** điều kiện:

- Kiểm thử bắt buộc theo mức rủi ro không đạt và không sửa được trong phạm vi CR.
- Phát hiện sai lệch tồn kho, tiền, trạng thái đơn hàng sau triển khai.
- Một luồng SWL 2.1 → 2.7 vốn hoạt động nay bị lỗi.

### 9.4. Phương pháp rollback

| Loại                               | Cách khôi phục                                                                               |
| :---------------------------------- | :---------------------------------------------------------------------------------------------- |
| `DOC`, `UI`, `CODE`, `CONF` | `git revert` commit của CR (không dùng `git push --force` lên nhánh chung)             |
| `DB` – schema                    | Áp dụng script đảo ngược đã chuẩn bị trong CR, hoặc khôi phục từ bản sao lưu    |
| `DB` – dữ liệu                 | Khôi phục từ bản sao lưu đã ghi trong CR; đối soát lại bằng `inventory_movements` |

Checklist: **Phụ lục 13.5**.

---

## 10. DOCUMENTATION UPDATES (CẬP NHẬT TÀI LIỆU)

### 10.1. Ma trận "thay đổi gì → cập nhật tài liệu nào" — `[PROPOSED]`

| Loại thay đổi                    | Tài liệu phải xem xét cập nhật                                                                                            |
| :---------------------------------- | :------------------------------------------------------------------------------------------------------------------------------ |
| `SCOPE`                           | `01_Planning/02_PROJECT_SCOPE.md`, `03_MODULE_LIST.md`, `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md` (RTM)              |
| `CODE` đổi hành vi chức năng | `02_FUNCTIONAL_REQUIREMENTS.md`; file luồng tương ứng trong `02_Requirement/7mainflow/`                                 |
| `DB`                              | `db_vi_full.sql` (và `db.sql` nếu còn dùng — `OQ-CM-05`); mục ánh xạ CSDL trong `02_FUNCTIONAL_REQUIREMENTS.md` |
| `SEC`                             | `02_Requirement/04_ROLES_PERMISSIONS.md`, `03_NON_FUNCTIONAL_REQUIREMENTS.md`                                               |
| `CONF`                            | `rule.md` §4/§8 nếu đổi stack hoặc cấu trúc thư mục                                                                 |
| Thay đổi quy định               | File tương ứng trong `00_police/`                                                                                          |

### 10.2. Quy tắc

- Cập nhật tài liệu thuộc **cùng CR** với thay đổi code (tham chiếu `PR-038`).
- Tăng version và ghi Revision History theo `04_DOCUMENT_RULES.md` §6, §12.
- Ghi mã CR vào dòng Revision History của tài liệu bị sửa.

---

## 11. VERIFICATION & CLOSURE (XÁC MINH & ĐÓNG THAY ĐỔI)

### 11.1. Mức kiểm thử theo rủi ro — `[PROPOSED]`

|   Mức   | Kiểm thử tối thiểu                                                                                                                              |
| :------: | :-------------------------------------------------------------------------------------------------------------------------------------------------- |
|   LOW   | Xem lại phần thay đổi; mở trang/tài liệu liên quan                                                                                          |
|  MEDIUM  | Biên dịch không lỗi; chạy thủ công luồng SWL bị ảnh hưởng                                                                               |
|   HIGH   | Như MEDIUM + ca biên (hết hàng, lô hết hạn, thuốc Rx, thanh toán thất bại tùy phạm vi) + đối chiếu dữ liệu trong bảng liên quan |
| CRITICAL | Như HIGH cho **cả 7 luồng SWL** + đã thử khôi phục từ bản sao lưu                                                                  |

> [!WARNING]
> `[VERIFIED]` Dự án hiện **chỉ có kiểm thử tự động cho thanh toán** (`test/payment/`). Kiểm thử hồi quy cho POS, kho, FEFO, nhập hàng, giao hàng hiện là **thủ công**. Không được ghi "đã kiểm thử tự động" cho các luồng này.

### 11.2. Điều kiện đóng CR

CR chỉ chuyển `CLOSED` khi hoàn tất Checklist **Phụ lục 13.6**. Kết quả kiểm thử phải ghi đúng sự thật: "đã chạy – đạt", "đã chạy – không đạt", hoặc "chưa chạy – lý do" (nhất quán `PR-003`, `02_AI_INSTRUCTIONS.md` §10).

---

## 12. AUDIT & CHANGE HISTORY (KIỂM TOÁN & LỊCH SỬ THAY ĐỔI)

### 12.1. Change Register — `[MISSING]` / `[PENDING CONFIRMATION]`

Cần một sổ đăng ký tập trung ghi mọi CR (mẫu tại **Phụ lục 13.7**). Vị trí đề xuất: `06_Reports/CHANGE_REGISTER.md` — chờ xác nhận tại `OQ-CM-02`. Tài liệu này **không tự tạo** file đó.

### 12.2. Dấu vết kiểm toán tối thiểu — `[PROPOSED]`

- Mỗi commit thuộc CR có mã CR trong commit message, ví dụ: `CR-2026-001: fix FEFO ordering in PosDAO`.
- Change Register ghi: người phê duyệt, thời điểm, bằng chứng phê duyệt, kết quả kiểm thử, kết quả đóng.
- CR bị `REJECTED`/`ROLLED_BACK` vẫn được giữ trong Register, không xóa.

### 12.3. Phân biệt với nhật ký nghiệp vụ

`inventory_movements` là nhật ký **biến động kho của nghiệp vụ** (`PR-017`), không phải lịch sử thay đổi phần mềm. Không dùng lẫn hai loại nhật ký.

---

## 13. PHỤ LỤC: BIỂU MẪU & CHECKLIST

### 13.1. Change Request Template

```markdown
## CR-YYYY-NNN — [Tiêu đề ngắn]

| Trường | Nội dung |
| :--- | :--- |
| Mã CR | CR-YYYY-NNN |
| Ngày tạo | DD/MM/YYYY |
| Người đề xuất | [Tên / AI Agent + người giao việc] |
| Loại thay đổi | DOC / SCOPE / CODE / DB / SEC / CONF / UI |
| Khẩn cấp | Không / Có (lý do) |
| Trạng thái | SUBMITTED |

### 1. Hiện trạng
[Mô tả + bằng chứng: đường dẫn file, dòng code, ảnh lỗi]

### 2. Thay đổi đề xuất
[Mô tả cụ thể]

### 3. Căn cứ
[BR-xx / FR-xxx-xx / NFR-xxx-xx / PR-xxx / UCxx / SWL 2.x / chỉ dẫn giảng viên]

### 4. Phạm vi dự kiến
- File: [...]
- Bảng CSDL: [...]

### 5. Đánh giá tác động
[Đính kèm Phụ lục 13.2]

### 6. Mức rủi ro
LOW / MEDIUM / HIGH / CRITICAL — [lý do, quy tắc nâng mức nào được áp dụng]

### 7. Kế hoạch kiểm thử
[...]

### 8. Kế hoạch rollback
[...]

### 9. Phê duyệt
| Người phê duyệt | Vai trò | Quyết định | Ngày | Bằng chứng |
| :--- | :--- | :--- | :--- | :--- |
```

### 13.2. Impact Assessment Template

```markdown
| # | Câu hỏi | Có/Không | Chi tiết (file, bảng, phương thức) |
| :---: | :--- | :---: | :--- |
| I-1 | Chạm số lượng tồn kho? | | |
| I-2 | Chạm lô / hạn dùng / FEFO? | | |
| I-3 | Chạm thuốc Rx / prescriptions? | | |
| I-4 | Chạm tiền / thanh toán / VNPAY? | | |
| I-5 | Chạm phân quyền / session / xác thực? | | |
| I-6 | Đổi cấu trúc bảng / cột / enum / FK? | | |
| I-7 | Luồng SWL bị ảnh hưởng | | SWL 2.x, ... |
| I-8 | Tài liệu cần cập nhật | | |

Nơi gọi đã tìm kiếm: [liệt kê / "không tìm thấy"]
```

### 13.3. Risk Classification Matrix

Xem mục 5.1 (ma trận) và 5.2 (quy tắc nâng mức). Không sao chép lại để tránh trùng lặp.

### 13.4. Approval Matrix

Xem mục 6.1 — `[PENDING CONFIRMATION]`.

### 13.5. Rollback Checklist

- [ ] Đã xác định điều kiện kích hoạt rollback (mục 9.3) và ghi vào CR.
- [ ] Đã xác định commit cần revert / script đảo ngược / file sao lưu.
- [ ] Đã thông báo cho người phê duyệt CR trước khi rollback (trừ khi đang gây sai dữ liệu liên tục).
- [ ] Đã thực hiện `git revert` (không force-push lên nhánh chung).
- [ ] Với CSDL: đã khôi phục và đối soát số lượng tồn với `inventory_movements`.
- [ ] Đã chạy lại luồng SWL bị ảnh hưởng sau rollback.
- [ ] Đã chuyển CR sang `ROLLED_BACK` và ghi nguyên nhân gốc.

### 13.6. Change Closure Checklist

- [ ] CR có trạng thái `APPROVED` hợp lệ (hoặc phê duyệt hồi tố với EMERGENCY).
- [ ] Thay đổi chỉ trong phạm vi file/bảng đã khai báo; phần phát sinh đã bổ sung vào CR.
- [ ] Biên dịch không lỗi (nếu có code).
- [ ] Kiểm thử theo mức rủi ro (mục 11.1) đã thực hiện; kết quả ghi đúng sự thật.
- [ ] Không có secret mới trong code/tài liệu.
- [ ] Tài liệu liên quan đã cập nhật theo mục 10.1, có mã CR trong Revision History.
- [ ] Commit message chứa mã CR.
- [ ] Change Register đã cập nhật.

### 13.7. Change History Template (Change Register)

```markdown
| Mã CR | Tiêu đề | Loại | Rủi ro | Người đề xuất | Người phê duyệt | Ngày duyệt | Trạng thái | Commit / Tài liệu | Ghi chú |
| :--- | :--- | :---: | :---: | :--- | :--- | :---: | :---: | :--- | :--- |
| CR-2026-001 | [Ví dụ] Sửa thứ tự FEFO | CODE | HIGH | [Tên] | [Tên] | DD/MM/YYYY | CLOSED | [hash] | |
```

*(Dòng trên chỉ là ví dụ định dạng, không phải CR thật.)*

---

## 14. OPEN QUESTIONS (CÁC VẤN ĐỀ CẦN XÁC NHẬN)

|        Mã        | Vấn đề                                                                                                                                          | Đề xuất                                                                                      |       Trạng thái       |
| :----------------: | :------------------------------------------------------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------------------------------------- | :----------------------: |
| **OQ-CM-01** | Tên file: `05.CHANGE_MANAGEMENT.md` hay `05_CHANGE_MANAGEMENT.md`?                                                                            | Dùng `05_CHANGE_MANAGEMENT.md` theo `04_DOCUMENT_RULES.md` §3.2                           | `PENDING CONFIRMATION` |
| **OQ-CM-02** | Vị trí Change Register?                                                                                                                          | `06_Reports/CHANGE_REGISTER.md`                                                               | `PENDING CONFIRMATION` |
| **OQ-CM-03** | Ai cụ thể giữ vai trò Technical Lead, Project Sponsor/Product Owner, Hội đồng nhóm? Giảng viên có cần duyệt thay đổi `DB` không? | Nhóm G3 chỉ định bằng văn bản; cập nhật mục 6                                         | `PENDING CONFIRMATION` |
| **OQ-CM-04** | `rule.md` §8 nhắc vai trò `DUOC_SI`, trong khi CSDL dùng `NHAN_VIEN_GIAO_HANG`. Tài liệu nào đúng?                                  | Đối chiếu code `AuthenController`; cập nhật `rule.md` qua một CR loại `DOC`        | `PENDING CONFIRMATION` |
| **OQ-CM-05** | Nguồn chân lý CSDL: `db_vi_full.sql`, `db.sql` hay `db_pharma.sql` (không tồn tại)?                                                    | Xác nhận `db_vi_full.sql`; ghi rõ vai trò của `db.sql`                                 | `PENDING CONFIRMATION` |
| **OQ-CM-06** | `03_PROJECT_RULES.md` gắn `[APPROVED]` cho từng quy tắc khi tài liệu còn DRAFT                                                           | Đổi nhãn sang `[PROPOSED]` qua một CR loại `DOC` cho đến khi có phê duyệt         | `PENDING CONFIRMATION` |
| **OQ-CM-07** | Quy ước nhánh Git và commit message có được áp dụng không?                                                                              | Nhánh `cr/CR-YYYY-NNN-slug`; commit bắt đầu bằng mã CR                                  | `PENDING CONFIRMATION` |
| **OQ-CM-08** | Có môi trường dữ liệu thật (production) không, hay chỉ CSDL cục bộ phục vụ đồ án?                                                  | Nếu chỉ cục bộ, mức CRITICAL vẫn áp dụng cho thay đổi xóa dữ liệu demo dùng chung | `PENDING CONFIRMATION` |
| **OQ-CM-09** | Có cần quy trình sao lưu CSDL định kỳ (liên quan `NFR-REL-04` đang `PROPOSED`)?                                                       | Tối thiểu sao lưu trước mọi CR `DB` mức HIGH/CRITICAL                                  | `PENDING CONFIRMATION` |

---

## DEPENDENCIES (PHỤ THUỘC)

| Tài liệu                          |   Trạng thái   | Quan hệ                                                       |
| :---------------------------------- | :---------------: | :------------------------------------------------------------- |
| `00_police/02_AI_INSTRUCTIONS.md` | Tồn tại (DRAFT) | Nguồn quy tắc hành vi AI; mục 8 bổ sung, không thay thế |
| `00_police/03_PROJECT_RULES.md`   | Tồn tại (DRAFT) | PR-031, PR-033 → PR-035, PR-038 là căn cứ                  |
| `00_police/04_DOCUMENT_RULES.md`  | Tồn tại (DRAFT) | Quy tắc version/trạng thái khi cập nhật tài liệu        |
| `00_police/DATA_RULES.md`         |   `[MISSING]`   | Khi được tạo, mục 4–5, 9 cần rà soát lại             |
| `00_police/SECURITY_RULES.md`     |   `[MISSING]`   | Khi được tạo, loại `SEC` cần rà soát lại            |
| `06_Reports/CHANGE_REGISTER.md`   |   `[MISSING]`   | Phụ thuộc `OQ-CM-02`                                       |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu này ở trạng thái `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION`. Các quy định gắn `[PROPOSED]` chỉ có hiệu lực bắt buộc sau khi được xác nhận; trong thời gian chờ, chúng là hướng dẫn khuyến nghị. Tài liệu không tự phê duyệt bất kỳ thay đổi nào.
