# QUY TẮC NGHIỆP VỤ MUA HÀNG VÀ NHẬP KHO DƯỢC PHẨM (PURCHASE & GOODS RECEIPT BUSINESS RULES)
## DỰ ÁN: PHARMAFLOW – HỆ THỐNG QUẢN LÝ NHÀ THUỐC TƯ NHÂN (PHARMA FLOW MANAGEMENT SYSTEM)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-PUR-009` (Tên file chuẩn: `09_PURCHASE_RULES.md`) |
| **Tên tài liệu** | Quy tắc Nghiệp vụ Mua hàng & Tiếp nhận Nhập kho Dược phẩm (Purchase & Goods Receipt Rules Specification) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân (`FA26_ISP392_IS2005_G3`) |
| **Cấp độ tài liệu** | Cấp 3 (Domain Business Rules per [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)) |
| **Phiên bản** | v1.0 — Baseline Release |
| **Trạng thái** | `DRAFT — PENDING CONFIRMATION BY PHARMACY SPONSOR` |
| **Tác giả** | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) |
| **Người phê duyệt** | Giảng viên hướng dẫn môn học ISP392 & Chủ cơ sở nhà thuốc tư nhân bảo trợ (Chưa phê duyệt) |
| **Ngày cập nhật** | 31/10/2026 |
| **Tài liệu căn cứ & đối chiếu trực tiếp** | - Bộ quy tắc dự án: [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md), [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md), [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md), [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md), [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md)<br>- Kế hoạch & Phạm vi: [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md), [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md), [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md)<br>- Yêu cầu nền tảng: [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-008` $\rightarrow$ `BRQ-013`), [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) (`FR-PUR-01`, `FR-PUR-02`), [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) (`PERM-PUR-01` $\rightarrow$ `05`), [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md) (`US-PUR-01`, `US-PUR-02`, `US-PUR-03`)<br>- Quy tắc nghiệp vụ liên quan: [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md), [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md), [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md)<br>- Mã nguồn thực tế: `PurchaseOrderServlet.java`, `PurchaseOrderDAO.java`, `GoodsReceiptServlet.java`, `GoodsReceiptDAO.java`, `SupplierDAO.java`, `db_vi_full.sql` |

---

## 2. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu này chuẩn hóa toàn bộ các quy tắc nghiệp vụ (Business Rules) chi phối quy trình mua hàng, lập kế hoạch đặt hàng, thẩm tra chất lượng tiếp nhận và nhập kho dược phẩm trong hệ thống PharmaFlow.

Tài liệu là căn cứ bắt buộc nhằm:
1. **Thiết lập chuẩn mực mua hàng minh bạch:** Quy định chặt chẽ điều kiện lựa chọn nhà cung cấp, kiểm soát danh mục hàng hóa cung ứng, và đảm bảo thẩm quyền phê duyệt ngân sách mua hàng thuộc về Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`).
2. **Bảo đảm chất lượng thuốc đầu vào theo chuẩn GPP:** Bắt buộc thu thập đầy đủ số lô sản xuất, ngày sản xuất và hạn dùng; ngăn chặn tuyệt đối việc nhập thuốc đã hết hạn sử dụng hoặc thuốc cận hạn vi phạm ngưỡng quy định.
3. **Phân định ranh giới rõ ràng giữa các chứng từ:** Phân biệt rành mạch giữa Đơn đặt hàng mua (PO), Hóa đơn/Phiếu giao hàng của nhà cung cấp và Phiếu nhập kho (Goods Receipt). Tuyệt đối không đồng nhất việc xác nhận nhập hàng với việc đã hoàn tất thanh toán hoặc xóa bỏ công nợ.
4. **Bảo vệ tính toàn vẹn tồn kho:** Xác định chính xác thời điểm và sự kiện làm tăng tồn kho vật lý (`on_hand_quantity`), bảo đảm tính duy nhất và nguyên tử (ACID) của giao dịch nhập kho, ngăn chặn tăng trùng số lượng và xử lý chuẩn xác xung đột số lô.
5. **Thống nhất hiểu biết giữa các bên:** Giúp Business Analyst, Kỹ sư phần mềm và Kiểm thử viên có cùng một hệ quy chiếu nghiệp vụ khi triển khai, kiểm thử và vận hành module Mua hàng & Nhập kho (`MOD-PUR`).

> [!NOTE]
> Tài liệu này chỉ quy định các quy tắc logic nghiệp vụ và kết quả mong đợi của hệ thống. Tài liệu **không chứa** mã nguồn Java, mã script SQL DDL, cấu trúc API REST hay thiết kế giao diện HTML/JSP.

---

## 3. PHẠM VI ÁP DỤNG & NGOÀI PHẠM VI (SCOPE)

### 3.1. Phạm vi Áp dụng (In-Scope)
- **Quản lý Hồ sơ Nhà cung cấp:** Quản lý thông tin định danh, liên hệ, mã số thuế và trạng thái hoạt động (`HOAT_DONG`, `NGUNG_HOAT_DONG`) của các đơn vị phân phối dược phẩm liên kết với nhà thuốc.
- **Danh mục Cung ứng của Nhà cung cấp:** Liên kết sản phẩm thuốc với nhà cung cấp (`supplier_products`), quản lý mã sản phẩm của nhà cung cấp và giá nhập gần nhất (`last_cost_price`).
- **Đơn đặt hàng Mua (Purchase Order - PO):** Khởi tạo đơn mua từ 3 nguồn (Thủ công `THU_CONG`, Gợi ý chạm ngưỡng tồn kho thấp `TON_KHO_THAP`, và Đề xuất AI `GOI_Y_AI`). Quy trình lưu nháp, chỉnh sửa, gửi duyệt và phân quyền duyệt đơn dành riêng cho Chủ nhà thuốc.
- **Tiếp nhận & Kiểm tra Hàng hóa (Goods Receipt):** Lập phiếu kiểm nhận thực tế gắn liền với đơn mua PO đang mở. Kiểm tra số lượng giao, phân loại tình trạng kiểm nhận từng dòng hàng (`CHO_KIEM_TRA`, `CHAP_NHAN`, `TU_CHOI`), bắt buộc nhập lý do từ chối khi từ chối nhận hàng.
- **Kiểm soát Lô & Hạn dùng Đầu vào:** Khai báo bắt buộc số lô (`batch_number`) và hạn dùng (`expiry_date`) cho từng dòng hàng được chấp nhận. Chặn cứng việc nhập thuốc có hạn dùng nhỏ hơn hoặc bằng ngày lập phiếu nhập.
- **Kiểm soát Giao hàng Vượt mức (Overdelivery Control):** Ngăn chặn việc tiếp nhận số lượng vượt quá số lượng còn lại cần nhận trên từng dòng của đơn đặt hàng PO.
- **Tác động Tồn kho & Cập nhật Dữ liệu:** Ghi nhận tăng tồn kho vật lý (`on_hand_quantity`) và tăng khả dụng (`saleable_quantity`) khi xác nhận phiếu nhập (`confirmReceipt`) trong một giao dịch cơ sở dữ liệu nguyên tử duy nhất.
- **Nhật ký Truy vết Kho:** Tự động tạo bản ghi biến động kho loại `NHAP_KHO` trên bảng nhật ký bất biến `inventory_movements`.

### 3.2. Ngoài Phạm vi (Out-of-Scope)
- **Hệ thống Đa kho (Multi-Warehouse):** Hệ thống v1.0 chỉ áp dụng cho một kho vật lý duy nhất tại một cơ sở nhà thuốc tư nhân độc lập. Không áp dụng phiếu điều chuyển nội bộ giữa các chi nhánh.
- **Quy trình Phê duyệt Đa cấp (Multi-level Approval Workflow):** Không hỗ trợ quy trình duyệt đơn qua nhiều phòng ban (Trưởng kho $\rightarrow$ Kế toán trưởng $\rightarrow$ Giám đốc). Toàn bộ thẩm quyền duyệt thuộc về một tài khoản `CHU_QUAN_QUAN_TRI`.
- **Tự động Thanh toán Điện tử Ngân hàng cho Nhà cung cấp:** Hệ thống không tự động trừ tiền trong tài khoản ngân hàng của nhà thuốc khi bấm xác nhận nhập kho. Quy trình thanh toán công nợ nhà cung cấp là quy trình kế toán riêng biệt được ghi nhận qua phân hệ Quản lý Tài chính/Công nợ (`MOD-PAY`).
- **Nghiệp vụ Trả hàng Thực tế cho Nhà cung cấp (Vendor Returns):** Quy trình xuất trả lại hàng hóa đã nhập kho cho nhà cung cấp thuộc phạm vi của tài liệu [`12_RETURN_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/12_RETURN_RULES.md).
- **Đấu thầu Dược phẩm Công lập:** Không hỗ trợ các biểu mẫu đấu thầu, hạn ngạch bảo hiểm y tế quốc gia hoặc quy chế mua sắm theo luật đấu thầu bệnh viện công.

---

## 4. NGUỒN ĐẦU VÀO VÀ ĐÁNH GIÁ TÀI LIỆU (SOURCE EVALUATION)

### 4.1. Bảng Đánh giá & Đối chiếu Nguồn Thực tế

| Đường dẫn tài liệu / Mã nguồn | Trạng thái đọc | Nội dung sử dụng chính | Đánh giá mức độ ưu tiên & Thẩm quyền |
| :--- | :---: | :--- | :--- |
| [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) $\rightarrow$ [`05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md) | ĐÃ ĐỌC | Nguyên tắc cấm vi phạm nghiệp vụ, cấm tồn âm, quy định tài liệu chuẩn | Ưu tiên cao nhất về tiêu chuẩn tài liệu và chính sách hệ thống |
| [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md) $\rightarrow$ [`03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md) | ĐÃ ĐỌC | Phạm vi module `MOD-PUR`, vai trò Chủ quán vs Nhân viên | Ưu tiên kiểm soát phạm vi chức năng mua hàng v1.0 |
| [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) | ĐÃ ĐỌC | Yêu cầu `BRQ-008` (NCC), `BRQ-009` (Duyệt PO), `BRQ-010` (Gợi ý đặt), `BRQ-011` (Lô/HSD), `BRQ-012` (HSD tối thiểu), `BRQ-013` (Giá vốn COGS) | Căn cứ nghiệp vụ nền tảng cấp cao (BRD v2.0) |
| [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) | ĐÃ ĐỌC | `FR-PUR-01` (Quản lý PO), `FR-PUR-02` (Tiếp nhận hàng), Use Cases UC11 $\rightarrow$ UC14 | Đặc tả chức năng và luồng tương tác của hệ thống |
| [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) | ĐÃ ĐỌC | Quyền `PERM-PUR-01` $\rightarrow$ `05`. Phân định Chủ quán duyệt PO, Nhân viên lập phiếu nhập | Thẩm quyền thực thi từng thao tác trong module Mua hàng |
| [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md) | ĐÃ ĐỌC | `US-PUR-01` (Draft PO), `US-PUR-02` (Approve PO), `US-PUR-03` (Nhập kho lô/HSD) | Giá trị người dùng và tiêu chí nghiệm thu sơ bộ |
| [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) | ĐÃ ĐỌC | Định danh thuốc `product_id`, trạng thái thuốc `HOAT_DONG`, đơn vị tính cơ bản `base_unit` | Căn cứ đối chiếu danh mục thuốc được phép nhập |
| [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) | ĐÃ ĐỌC | Định danh Lô `(product_id, batch_number)`, quy tắc cận hạn, cấm nhập thuốc hết hạn | Căn cứ đối chiếu tính hợp lệ của Lô và Hạn dùng |
| [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) | ĐÃ ĐỌC | Mô hình 3 tầng tồn, biến động `NHAP_KHO`, tính nguyên tử của giao dịch | Căn cứ đối chiếu tác động số lượng tồn kho |
| Mã nguồn `PurchaseOrderDAO.java` & `PurchaseOrderServlet.java` | ĐÃ ĐỌC | 5 trạng thái PO, kiểm tra `allItemsUnreceived`, tính tổng tiền server-side | Căn cứ mã nguồn thực tế về luồng xử lý Đơn mua hàng |
| Mã nguồn `GoodsReceiptDAO.java` & `GoodsReceiptServlet.java` | ĐÃ ĐỌC | 4 trạng thái GR, 3 kết quả kiểm nhận, transaction `confirmReceipt`, `batchconflict` | Căn cứ mã nguồn thực tế về luồng xử lý Phiếu nhập kho |
| Cấu trúc cơ sở dữ liệu `db_vi_full.sql` | ĐÃ ĐỌC | Cấu trúc bảng `suppliers`, `supplier_products`, `purchase_orders`, `purchase_order_items`, `goods_receipts`, `goods_receipt_items` | Căn cứ ràng buộc thực thể và khóa ngoại hệ thống |

---

## 5. THUẬT NGỮ VÀ PHÂN BIỆT CÁC LOẠI CHỨNG TỪ (TERMINOLOGY & DOCUMENTS)

### 5.1. Bảng Thuật ngữ Nghiệp vụ

| Thuật ngữ | Tiếng Anh | Định nghĩa & Ý nghĩa nghiệp vụ |
| :--- | :--- | :--- |
| **Nhà cung cấp (NCC)** | *Supplier / Vendor* | Tổ chức, công ty dược phẩm hoặc đại lý phân phối hợp pháp có hợp đồng cung cấp thuốc cho nhà thuốc. |
| **Đơn đặt hàng Mua (PO)** | *Purchase Order (PO)* | Chứng từ thương mại do nhà thuốc phát hành gửi nhà cung cấp, thể hiện cam kết mua các mặt hàng thuốc với số lượng và đơn giá thỏa thuận. |
| **Phiếu giao hàng của NCC** | *Delivery Note / Packing Slip* | Chứng từ đi kèm hàng hóa của bên vận chuyển hoặc nhà cung cấp thể hiện số lượng hàng thực tế được giao tới cửa hàng. |
| **Hóa đơn tài chính** | *Commercial Invoice / VAT Invoice* | Hóa đơn giá trị gia tăng hợp pháp do nhà cung cấp phát hành xác lập nghĩa vụ tài chính và căn cứ khấu trừ thuế. |
| **Phiếu nhập kho (GR)** | *Goods Receipt (GR)* | Chứng từ nội bộ của nhà thuốc xác nhận số lượng và tình trạng chất lượng thực tế của hàng hóa được chấp nhận đưa vào kho bảo quản. |
| **Số lô sản xuất** | *Batch Number / Lot Number* | Ký hiệu số hoặc chữ do nhà sản xuất quy định trên bao bì để nhận diện một mẻ thuốc được sản xuất trong cùng một chu kỳ. |
| **Hạn sử dụng** | *Expiry Date (EXP)* | Mốc thời gian do nhà sản xuất ấn định, sau thời điểm này thuốc không còn được phép lưu hành hoặc sử dụng. |
| **Kiểm nhận hàng** | *Goods Inspection* | Thao tác kiểm tra thực tế đối chiếu hàng giao: kiểm đếm số lượng, quy cách đóng gói, tính nguyên vẹn, số lô và hạn dùng. |
| **Giá nhập (Đơn giá)** | *Unit Cost / Purchase Price* | Số tiền nhà thuốc phải trả cho một đơn vị tính cơ bản của thuốc (chưa hoặc đã bao gồm thuế/chiết khấu theo thỏa thuận). |
| **Giá vốn hàng bán (COGS)** | *Cost of Goods Sold* | Giá trị vốn thực tế của lô hàng được xuất kho phục vụ bán hàng, làm căn cứ tính lãi gộp theo phương pháp giá đích danh lô. |

### 5.2. Phân biệt Rạch ròi 4 Loại Chứng từ Mua hàng

```
┌────────────────────────┐      ┌────────────────────────┐      ┌────────────────────────┐      ┌────────────────────────┐
│  ĐƠN ĐẶT HÀNG MUA (PO) │      │ PHIẾU GIAO HÀNG NCC    │      │  PHIẾU NHẬP KHO (GR)   │      │  HÓA ĐƠN & CÔNG NỢ     │
│  (Purchase Order)      │      │ (Vendor Delivery Note) │      │  (Goods Receipt)       │      │  (Invoice & Payables)  │
├────────────────────────┤      ├────────────────────────┤      ├────────────────────────┤      ├────────────────────────┤
│ • Cam kết đặt mua.     │      │ • Hàng mang đến cửa    │      │ • Chứng từ nội bộ.     │      │ • Nghĩa vụ thanh toán. │
│ • KHÔNG tăng tồn kho.  │      │   hàng.                │      │ • Ghi nhận số lô, HSD. │      │ • Theo dõi công nợ NCC.│
│ • KHÔNG phát sinh nợ.  │      │ • Chưa kiểm nhận GPP.  │      │ • LÀM TĂNG TỒN KHO.    │      │ • Thanh toán có thể    │
│ • Do CHỦ QUÁN duyệt.   │      │ • Căn cứ để đếm hàng.  │      │ • Chốt số lượng nhận.  │   ───┤   diễn ra trước/sau.   │
└────────────────────────┘      └────────────────────────┘      └────────────────────────┘      └────────────────────────┘
```

> [!IMPORTANT]
> **Quy tắc Vàng về Chứng từ:**
> 1. **PO không làm tăng tồn:** Việc tạo hoặc phê duyệt đơn đặt hàng PO tuyệt đối không làm thay đổi bất kỳ chỉ số tồn kho nào.
> 2. **Chỉ có Phiếu nhập kho được Xác nhận mới tăng tồn:** Tồn kho chỉ tăng khi người dùng thực hiện hành động xác nhận phiếu nhập (`confirmReceipt`), sau khi đã kiểm tra chất lượng và nhập đầy đủ số lô, hạn dùng.
> 3. **Nhập kho độc lập với Thanh toán:** Nhà thuốc có thể nhập kho trước và thanh toán sau (theo hạn mức công nợ), hoặc thanh toán trả trước một phần. Xác nhận phiếu nhập **không đồng nghĩa** với việc hóa đơn đã được thanh toán.

---

## 6. NGUYÊN TẮC NGHIỆP VỤ CHUNG (CORE PRINCIPLES)

1. **Nguyên tắc Thẩm quyền Phê duyệt Đơn hàng:** Nhân viên nhà thuốc có quyền đề xuất đơn mua dự trù (`BAN_NHAP`), nhưng chỉ có Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`) mới có thẩm quyền chuyển trạng thái đơn hàng sang Đã đặt hàng (`DA_DAT_HANG`).
2. **Nguyên tắc Nhập kho dựa trên Đơn mua (PO-backed Receiving):** Mọi phiếu tiếp nhận nhập kho trong hệ thống bắt buộc phải gắn liền với một Đơn đặt hàng PO hợp lệ đang mở (`DA_DAT_HANG` hoặc `DA_NHAN_MOT_PHAN`). Không cho phép nhập hàng trôi nổi không rõ nguồn gốc đơn mua.
3. **Nguyên tắc Chuẩn hóa theo Đơn vị Cơ bản:** Toàn bộ số lượng đặt hàng, số lượng kiểm nhận, số lượng chấp nhận và đơn giá nhập đều phải được quy chuẩn và ghi nhận chính xác theo đơn vị bán lẻ nhỏ nhất (`base_unit` / `selling_unit`) đã được định nghĩa trong danh mục thuốc.
4. **Nguyên tắc Toàn vẹn Dữ liệu Lô & Hạn dùng (GPP Compliance):** Không một viên thuốc nào được phép nhập vào hệ thống mà không có Số lô sản xuất và Hạn sử dụng rõ ràng. Hạn sử dụng bắt buộc phải lớn hơn ngày tiếp nhận hàng.
5. **Nguyên tắc Bất biến của Giao dịch Kho:** Một khi phiếu nhập kho đã được xác nhận (`DA_XAC_NHAN` hoặc `CHAP_NHAN_MOT_PHAN`), phiếu nhập đó trở thành chứng từ pháp lý bất biến. Tuyệt đối cấm chỉnh sửa, xóa mềm hoặc xóa cứng phiếu nhập đã xác nhận. Mọi sai lệch phát hiện sau đó bắt buộc phải xử lý qua quy trình Kiểm kê - Điều chỉnh kho hoặc Xuất trả hàng nhà cung cấp.
6. **Nguyên tắc Kiểm soát Giao hàng Vượt mức (No Overdelivery):** Tổng số lượng chấp nhận nhập trên tất cả các lô của một sản phẩm không bao giờ được vượt quá số lượng còn lại cần nhận trên dòng đơn đặt hàng tương ứng.

---

## 7. HỆ THỐNG QUY TẮC NGHIỆP VỤ CHI TIẾT (BUSINESS RULES)

### Nhóm 1: Nhà cung cấp & Danh mục Sản phẩm Cung ứng

#### `BR-PUR-001`: Điều kiện hợp lệ của Nhà cung cấp trong Giao dịch Mua hàng
- **Phát biểu quy tắc:** Chỉ những Nhà cung cấp có trạng thái đang hoạt động (`status = 'HOAT_DONG'`) và có đầy đủ thông tin định danh tối thiểu mới được phép lựa chọn khi lập Đơn đặt hàng mua (PO) hoặc Phiếu nhập kho (Goods Receipt).
- **Điều kiện áp dụng:** Mọi thao tác tạo mới hoặc chỉnh sửa đơn đặt hàng PO và phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Hệ thống kiểm tra trường `status` của nhà cung cấp. Nếu trạng thái là `NGUNG_HOAT_DONG`, hệ thống ẩn nhà cung cấp khỏi danh sách lựa chọn trên giao diện tạo mới.
  - Thông tin bắt buộc phải có của nhà cung cấp bao gồm: Tên nhà cung cấp (`supplier_name`), Số điện thoại liên hệ (`phone`), và Địa chỉ kinh doanh (`address`).
  - Nếu người dùng cố tình truyền ID của một nhà cung cấp đã ngừng hoạt động qua yêu cầu hệ thống, giao dịch bị từ chối với thông báo lỗi rõ ràng.
- **Tác động tồn kho & số tiền:** Không tác động.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-008`); `SupplierDAO.java`, `db_vi_full.sql:1000`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-01`, `PERM-PUR-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-01`.

#### `BR-PUR-002`: Ràng buộc Sản phẩm Thuộc Danh mục Cung cấp của Nhà cung cấp
- **Phát biểu quy tắc:** Trong một Đơn đặt hàng mua (PO), người dùng chỉ được phép thêm các sản phẩm thuốc đã được liên kết với nhà cung cấp đó trong danh mục cung ứng (`supplier_products`) và sản phẩm đó phải đang ở trạng thái hoạt động (`status = 'HOAT_DONG'`).
- **Điều kiện áp dụng:** Thao tác chọn sản phẩm vào chi tiết dòng đơn đặt hàng mua PO.
- **Hành vi bắt buộc:**
  - Giao diện lập đơn PO chỉ hiển thị danh sách các sản phẩm thuốc thỏa mãn: Tồn tại bản ghi trong bảng `supplier_products` tương ứng với `supplier_id` đã chọn, đồng thời bản ghi trong bảng `products` có `status = 'HOAT_DONG'`.
  - Giá nhập mặc định hiển thị trên dòng PO được lấy tự động từ trường Giá nhập gần nhất (`last_cost_price`) trong danh mục cung ứng (nếu có). Người lập đơn có quyền điều chỉnh đơn giá này theo thỏa thuận thực tế của từng đơn hàng.
  - Nếu sản phẩm bị chuyển sang trạng thái `NGUNG_HOAT_DONG` trong danh mục thuốc, sản phẩm đó không được phép thêm mới vào bất kỳ đơn mua nào.
- **Tác động tồn kho & số tiền:** Không tác động.
- **Ngoại lệ:** Trường hợp một sản phẩm mới chưa được liên kết với nhà cung cấp, Chủ nhà thuốc phải thực hiện gán sản phẩm vào hồ sơ nhà cung cấp trước khi có thể lập đơn mua cho sản phẩm đó.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `PurchaseOrderDAO.findProductsBySupplier()`, `PurchaseOrderDAO.isProductOfSupplier()`, `db_vi_full.sql:968`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-01`, `BR-MED-007`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-02`.

#### `BR-PUR-003`: Bảo toàn Lịch sử Chứng từ khi Thay đổi Thông tin Nhà cung cấp
- **Phát biểu quy tắc:** Khi một Nhà cung cấp bị ngừng hoạt động (`NGUNG_HOAT_DONG`) hoặc thay đổi thông tin liên hệ, toàn bộ các đơn đặt hàng PO và phiếu nhập kho đã phát sinh trong quá khứ liên quan đến nhà cung cấp đó phải được giữ nguyên vẹn dữ liệu lịch sử. Tuyệt đối cấm thao tác xóa cứng (`DELETE`) bản ghi nhà cung cấp đã có giao dịch.
- **Điều kiện áp dụng:** Thao tác quản lý hồ sơ nhà cung cấp.
- **Hành vi bắt buộc:**
  - Khóa ngoại `supplier_id` trên các bảng `purchase_orders` và `goods_receipts` duy trì tính toàn vẹn tham chiếu.
  - Chức năng xóa nhà cung cấp trên giao diện bị vô hiệu hóa hoặc chuyển thành thao tác ngừng hoạt động (Soft Deactivation) nếu nhà cung cấp đã có ít nhất một đơn PO hoặc phiếu nhập liên kết.
  - Báo cáo mua hàng và lịch sử nhập kho quá khứ vẫn hiển thị chính xác tên và thông tin nhà cung cấp tại thời điểm diễn ra giao dịch.
- **Tác động tồn kho & số tiền:** Không tác động.
- **Ngoại lệ:** Chỉ cho phép xóa hoàn toàn bản ghi nhà cung cấp nếu nhà cung cấp đó mới tạo nháp và chưa từng phát sinh bất kỳ đơn đặt hàng PO, phiếu nhập kho hoặc liên kết sản phẩm nào.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-007`, `BRQ-008`); `db_vi_full.sql:1000`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-01`, `PERM-PUR-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-03`.

---

### Nhóm 2: Đơn đặt hàng Mua (Purchase Order - PO)

#### `BR-PUR-004`: Phân quyền Phê duyệt Đơn Đặt hàng Mua PO
- **Phát biểu quy tắc:** Đơn đặt hàng mua gửi cho nhà phân phối bắt buộc phải được thẩm định và phê duyệt chính thức bởi tài khoản có vai trò Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`). Nhân viên nhà thuốc chỉ có quyền khởi tạo đơn mua ở trạng thái Bản nháp (`BAN_NHAP`).
- **Điều kiện áp dụng:** Thao tác chuyển trạng thái đơn mua từ `BAN_NHAP` sang `DA_DAT_HANG`.
- **Hành vi bắt buộc:**
  - Hệ thống kiểm tra vai trò người dùng trong phiên làm việc (`session`). Nếu người dùng không có vai trò `CHU_QUAN_QUAN_TRI`, nút bấm hoặc chức năng phê duyệt ("Đặt hàng" / "Place Order") bị ẩn hoàn toàn trên giao diện.
  - Nếu có yêu cầu gửi trực tiếp đến hệ thống từ tài khoản không phải Chủ nhà thuốc, hệ thống lập tức từ chối và phản hồi lỗi quyền hạn (`HTTP 403 Forbidden` hoặc redirect yêu cầu đăng nhập quản trị).
  - Khi đơn hàng được phê duyệt thành công, trạng thái chuyển thành `DA_DAT_HANG`, ghi nhận người duyệt và thời điểm phê duyệt.
- **Tác động tồn kho & số tiền:** Không làm thay đổi tồn kho. Chưa làm phát sinh công nợ phải trả chính thức.
- **Ngoại lệ:** Không có ngoại lệ. Đây là quy tắc kiểm soát ngân sách tối thượng của cơ sở kinh doanh tư nhân.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI` (Được duyệt), `NHAN_VIEN` (Bị cấm).
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-009`); `PurchaseOrderServlet.java:doGet/doPost (requireAdmin)`, `db_vi_full.sql:681`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-02`, `PERM-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-04`.

#### `BR-PUR-005`: Tính Toàn vẹn Dữ liệu và Tính toán Giá trị Đơn Đặt hàng PO
- **Phát biểu quy tắc:** Một Đơn đặt hàng mua hợp lệ phải chứa ít nhất một dòng sản phẩm thuốc. Số lượng đặt mua (`ordered_quantity`) bắt buộc phải là số nguyên dương lớn hơn 0. Đơn giá mua (`unit_cost`) phải là số không âm ($\ge 0$). Tổng tiền của từng dòng và tổng tiền toàn đơn mua phải được tính toán tự động và bảo đảm tính toàn vẹn từ phía máy chủ.
- **Điều kiện áp dụng:** Thao tác tạo mới hoặc chỉnh sửa đơn đặt hàng mua PO.
- **Hành vi bắt buộc:**
  - Cấm trùng lặp sản phẩm trên cùng một đơn mua: Cặp khóa `(purchase_order_id, product_id)` là duy nhất tuyệt đối. Nếu người dùng chọn cùng một loại thuốc nhiều lần, hệ thống yêu cầu gộp số lượng vào một dòng duy nhất.
  - Thành tiền của từng dòng được tính bằng công thức:
    $$\text{subtotal} = \text{ordered\_quantity} \times \text{unit\_cost}$$
  - Tổng giá trị đơn đặt hàng (`total_amount`) được tính bằng tổng các thành tiền dòng:
    $$\text{total\_amount} = \sum_{i=1}^{n} \text{subtotal}_i$$
  - Toàn bộ giá trị tính toán do trình duyệt gửi lên bị bỏ qua; máy chủ tự động tính toán lại và ghi đè giá trị chính xác vào cơ sở dữ liệu trong cùng một giao dịch tạo đơn.
- **Tác động tồn kho & số tiền:** Ghi nhận giá trị dự toán mua hàng trên đơn PO, không tác động số dư tiền mặt hoặc công nợ.
- **Ngoại lệ:** Đơn giá mua có thể bằng 0 đối với các mặt hàng hàng mẫu, hàng tặng khuyến mại đi kèm hợp đồng của nhà cung cấp.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `PurchaseOrderDAO.create()`, `PurchaseOrderDAO.updateDraft()`, `db_vi_full.sql:644-701`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-05`.

#### `BR-PUR-006`: Vòng đời và Ma trận Chuyển trạng thái Đơn Đặt hàng PO
- **Phát biểu quy tắc:** Trạng thái của Đơn đặt hàng PO phải tuân thủ nghiêm ngặt vòng đời quy định, bao gồm 5 trạng thái: Bản nháp (`BAN_NHAP`), Đã đặt hàng (`DA_DAT_HANG`), Đã nhận một phần (`DA_NHAN_MOT_PHAN`), Đã nhận đủ (`DA_NHAN_DU`), và Đã hủy (`DA_HUY`).
- **Điều kiện áp dụng:** Suốt vòng đời của một đơn đặt hàng PO từ khi lập đến khi hoàn tất hoặc hủy.
- **Hành vi bắt buộc:**
  - `BAN_NHAP`: Đơn mới tạo, được phép chỉnh sửa toàn bộ thông tin nhà cung cấp, ngày giao dự kiến, ghi chú và danh sách dòng hàng. Được phép chuyển sang `DA_DAT_HANG` hoặc `DA_HUY`.
  - `DA_DAT_HANG`: Đơn đã được Chủ nhà thuốc phê duyệt gửi nhà cung cấp. Khóa toàn bộ quyền chỉnh sửa dòng hàng. Sẵn sàng cho việc lập phiếu nhập kho. Được phép chuyển sang `DA_HUY` (với điều kiện kèm theo tại `BR-PUR-007`).
  - `DA_NHAN_MOT_PHAN`: Trạng thái tự động do hệ thống cập nhật khi có ít nhất một phiếu nhập kho được xác nhận nhưng tổng số lượng nhận chưa đủ toàn bộ đơn hàng. Không cho phép hủy hoặc sửa đơn.
  - `DA_NHAN_DU`: Trạng thái tự động do hệ thống cập nhật khi toàn bộ các dòng sản phẩm trên đơn mua đã được tiếp nhận đủ số lượng đặt hàng (`received_quantity >= ordered_quantity`). Đơn hàng hoàn tất vòng đời.
  - `DA_HUY`: Đơn hàng bị hủy bỏ, đóng vĩnh viễn và không thể mở lại hoặc dùng để tiếp nhận hàng.
- **Tác động tồn kho & số tiền:** Không tác động trực tiếp.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** `PurchaseOrderDAO.changeStatus()`, `GoodsReceiptDAO.confirmReceipt()`, `db_vi_full.sql:687`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-06`.

#### `BR-PUR-007`: Điều kiện Chặt chẽ khi Hủy Đơn Đặt hàng PO
- **Phát biểu quy tắc:** Một Đơn đặt hàng PO chỉ được phép hủy (`DA_HUY`) khi đơn hàng đang ở trạng thái `BAN_NHAP`, HOẶC đang ở trạng thái `DA_DAT_HANG` nhưng CHƯA CÓ BẤT KỲ MẶT HÀNG NÀO ĐƯỢC TIẾP NHẬN VÀO KHO (tức toàn bộ các dòng sản phẩm đều có `received_quantity = 0`).
- **Điều kiện áp dụng:** Thao tác hủy đơn đặt hàng PO của Chủ nhà thuốc.
- **Hành vi bắt buộc:**
  - Hệ thống thực hiện kiểm tra điều kiện an toàn:
    $$\sum_{i=1}^{n} \text{received\_quantity}_i == 0$$
  - Nếu phát hiện có bất kỳ dòng sản phẩm nào đã có `received_quantity > 0` (đơn đang ở trạng thái `DA_NHAN_MOT_PHAN`), hệ thống chặn tuyệt đối thao tác hủy đơn và thông báo: *"Đơn đặt hàng đã phát sinh hàng nhập kho thực tế, không thể hủy bỏ. Vui lòng xử lý qua nghiệp vụ đóng đơn hoặc trả hàng."*
  - Thao tác chuyển trạng thái sang `DA_HUY` sử dụng điều kiện kiểm tra trạng thái hiện tại đồng thời (Optimistic Lock) để chống tình trạng gửi trùng yêu cầu.
- **Tác động tồn kho & số tiền:** Không tác động tồn kho. Giải phóng cam kết đặt hàng với nhà cung cấp.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** `PurchaseOrderDAO.allItemsUnreceived()`, `PurchaseOrderServlet.doPost(action=cancel)`.
- **Tham chiếu:** `FR-PUR-01`, `US-PUR-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-07`.

---

### Nhóm 3: Phiếu nhập kho (Goods Receipt) & Kiểm nhận Thực tế

#### `BR-PUR-008`: Ràng buộc Phiếu Nhập kho phải Gắn liền với Đơn Đặt hàng Mở
- **Phát biểu quy tắc:** Mỗi Phiếu nhập kho (`Goods Receipt`) bắt buộc phải được tạo dựa trên một Đơn đặt hàng PO hợp lệ đang mở cho phép tiếp nhận hàng (tức PO đang có trạng thái `DA_DAT_HANG` hoặc `DA_NHAN_MOT_PHAN`). Không cho phép tạo phiếu nhập kho độc lập không gắn với PO trong phạm vi hệ thống v1.0.
- **Điều kiện áp dụng:** Khởi tạo mới hoặc kiểm tra tính hợp lệ của phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Danh sách chọn đơn mua trên màn hình tiếp nhận hàng chỉ hiển thị các đơn PO có trạng thái `DA_DAT_HANG` hoặc `DA_NHAN_MOT_PHAN`.
  - Thông tin Nhà cung cấp (`supplier_id`) trên phiếu nhập kho được kế thừa tự động và cố định bất biến từ Đơn đặt hàng PO đã chọn. Cấm người dùng tự ý thay đổi nhà cung cấp khác với nhà cung cấp ghi trên đơn PO.
  - Ngày tiếp nhận hàng (`receipt_date`) là bắt buộc và không được lớn hơn ngày hiện tại của hệ thống (`receipt_date <= CURRENT_DATE()`).
  - Ghi nhận thông tin người tiếp nhận hàng (`received_by`) chính là tài khoản đang đăng nhập của Dược sĩ quầy hoặc Chủ nhà thuốc.
- **Tác động tồn kho & số tiền:** Chưa tác động khi phiếu ở trạng thái Bản nháp (`BAN_NHAP`).
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptServlet.handleNewForm()`, `GoodsReceiptServlet.validateReceipt()`, `db_vi_full.sql:214-233`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`, `PERM-PUR-04`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-08`.

#### `BR-PUR-009`: Bắt buộc Khai báo Số Lô và Hạn Dùng theo Chuẩn GPP
- **Phát biểu quy tắc:** Mọi dòng thuốc được tiếp nhận trên Phiếu nhập kho bắt buộc phải khai báo chính xác Số lô sản xuất (`batch_number`) và Hạn sử dụng (`expiry_date`) do nhà sản xuất in trên bao bì. Hệ thống từ chối lưu hoặc xác nhận bất kỳ dòng hàng nào bị thiếu một trong hai thông tin này.
- **Điều kiện áp dụng:** Thao tác nhập dữ liệu dòng kiểm nhận trên phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Trường `batch_number`: Bắt buộc nhập chuỗi ký tự không rỗng, loại bỏ khoảng trắng thừa hai đầu (`trim`), độ dài tối đa 100 ký tự.
  - Trường `expiry_date`: Bắt buộc chọn ngày hợp lệ theo định dạng chuẩn (`YYYY-MM-DD`).
  - Trường `quantity`: Số lượng thực nhận của từng lô phải là số nguyên dương lớn hơn 0 ($Q > 0$).
  - Trường `cost_price`: Đơn giá nhập của từng dòng phải là số không âm ($\ge 0$).
  - Nếu thiếu bất kỳ trường thông tin nào nêu trên, hệ thống báo lỗi chi tiết trên từng dòng và chặn việc lưu nháp hoặc xác nhận nhập kho.
- **Tác động tồn kho & số tiền:** Chưa tác động nếu phiếu chưa xác nhận.
- **Ngoại lệ:** Không có ngoại lệ đối với thuốc và dược phẩm theo luật Dược hiện hành.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-011`); `GoodsReceiptServlet.validateReceipt()`, `db_vi_full.sql:176-177`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`, `PERM-PUR-05`, `BR-BE-001`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-09`.

#### `BR-PUR-010`: Kiểm soát Hạn Dùng Tối thiểu và Nghiêm cấm Nhập Thuốc Hết hạn
- **Phát biểu quy tắc:** Nghiêm cấm tuyệt đối việc tiếp nhận hoặc chấp nhận nhập kho đối với bất kỳ lô thuốc nào đã hết hạn sử dụng tính đến ngày lập phiếu nhập (`expiry_date <= receipt_date`). Đồng thời, hệ thống khuyến cáo từ chối tiếp nhận các lô thuốc có hạn sử dụng còn lại dưới 6 tháng (180 ngày) tính từ ngày nhận.
- **Điều kiện áp dụng:** Kiểm tra dòng hàng có kết quả `CHAP_NHAN` trên phiếu nhập kho.
- **Hành vi bắt buộc:**
  - **Quy tắc chặn cứng (Hard Barrier):** Nếu một dòng hàng được đánh dấu Chấp nhận (`CHAP_NHAN`) nhưng có `expiry_date <= receipt_date`, hệ thống lập tức chặn giao dịch và báo lỗi: *"Thuốc đã hết hạn vào ngày nhận không thể được chấp nhận — hãy đánh dấu Từ chối (TU_CHOI)."*
  - **Quy tắc cảnh báo nghiệp vụ (Warning Rule per `BRQ-012` & `BR-BE-007`):** Nếu hạn dùng còn lại tính từ ngày nhận nhỏ hơn 180 ngày ($\text{expiry\_date} - \text{receipt\_date} < 180\text{ ngày}$), hệ thống hiển thị cảnh báo cận hạn màu vàng/đỏ để Dược sĩ quầy cân nhắc khả năng tiêu thụ trước khi quyết định nhận hàng.
- **Tác động tồn kho & số tiền:** Ngăn ngừa việc nhập rác thải y tế hoặc hàng cận hạn gây thất thoát tài chính.
- **Ngoại lệ:** Nhà thuốc có thể tiếp nhận lô hàng có hạn dùng dưới 180 ngày (nhưng bắt buộc phải còn hạn, tức $> \text{receipt\_date}$) nếu có thỏa thuận hỗ trợ đổi trả đặc biệt từ nhà phân phối; tuy nhiên lô này khi nhập kho sẽ lập tức mang trạng thái Cận hạn (`SAP_HET_HAN`).
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-012`); `GoodsReceiptServlet.java:472`, `GoodsReceiptDAO.java:508`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`, `BR-BE-007`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-10`.

#### `BR-PUR-011`: Phân loại Kết quả Kiểm nhận Dòng hàng và Bắt buộc Lý do Từ chối
- **Phát biểu quy tắc:** Mọi dòng hàng trên phiếu nhập kho đều phải được phân loại rõ ràng trạng thái kiểm nhận chất lượng theo 3 giá trị: Chờ kiểm tra (`CHO_KIEM_TRA`), Chấp nhận (`CHAP_NHAN`), hoặc Từ chối (`TU_CHOI`). Khi một dòng hàng bị đánh dấu Từ chối, người kiểm nhận bắt buộc phải nhập Lý do từ chối (`rejection_reason`).
- **Điều kiện áp dụng:** Thao tác kiểm nhận hàng trên phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Ở giai đoạn Lưu nháp (`BAN_NHAP`), dòng hàng có thể duy trì trạng thái `CHO_KIEM_TRA`.
  - Tại thời điểm Xác nhận nhập kho (`confirmReceipt`), TẤT CẢ các dòng hàng đều phải có kết quả kiểm nhận rõ ràng là `CHAP_NHAN` hoặc `TU_CHOI`. Tuyệt đối không cho phép xác nhận phiếu nhập khi còn dòng hàng ở trạng thái `CHO_KIEM_TRA`.
  - Nếu kết quả là `TU_CHOI`, trường `rejection_reason` không được để trống (ví dụ: *"Bao bì móp méo, vỡ ống tiêm, thuốc cận hạn dưới 3 tháng, sai lệch số lô với hóa đơn"*).
  - Phiếu nhập kho chỉ được phép xác nhận khi có **ít nhất một dòng hàng** được `CHAP_NHAN`. Nếu toàn bộ các dòng đều bị `TU_CHOI`, phiếu nhập không thể xác nhận (phải hủy phiếu hoặc lưu nháp để thương lượng với NCC).
- **Tác động tồn kho & số tiền:** Chỉ các dòng hàng có kết quả `CHAP_NHAN` mới làm tăng tồn kho và làm căn cứ tính công nợ mua hàng. Các dòng `TU_CHOI` hoàn toàn không tác động đến tồn kho.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptDAO.confirmReceipt()`, `GoodsReceiptServlet.validateReceipt()`, `db_vi_full.sql:180-181`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-11`.

#### `BR-PUR-012`: Hỗ trợ Tách Nhiều Lô và Ngăn chặn Nhập Vượt số lượng Đặt (Overdelivery Control)
- **Phát biểu quy tắc:** Một sản phẩm trên đơn đặt hàng PO có thể được tiếp nhận thành nhiều dòng với các số lô và hạn dùng khác nhau trong cùng một phiếu nhập. Tuy nhiên, tổng số lượng chấp nhận nhập của tất cả các lô thuộc sản phẩm đó không bao giờ được vượt quá số lượng còn lại cần nhận trên đơn PO tương ứng.
- **Điều kiện áp dụng:** Thao tác nhập số lượng trên các dòng phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Đối với mỗi dòng sản phẩm trên đơn PO (`purchase_order_item_id`), hệ thống tính toán số lượng còn lại cần nhận:
    $$\text{remaining\_quantity} = \text{ordered\_quantity} - \text{received\_quantity}$$
  - Khi xác nhận phiếu nhập, hệ thống tính tổng số lượng được chấp nhận nhập (`CHAP_NHAN`) của sản phẩm đó trong phiếu hiện tại:
    $$\text{accepted\_planned} = \sum_{\text{item} \in \text{CHAP\_NHAN}} \text{quantity}_{\text{item}}$$
  - Điều kiện bất biến bắt buộc:
    $$\text{accepted\_planned} \le \text{remaining\_quantity}$$
  - Nếu $\text{accepted\_planned} > \text{remaining\_quantity}$, hệ thống chặn giao dịch và báo lỗi: *"Số lượng chấp nhận vượt quá số lượng còn lại cần nhận trên đơn đặt hàng mua (Overdelivered)."*
- **Tác động tồn kho & số tiền:** Ngăn chặn việc nhập thừa hàng hóa ngoài kế hoạch gây tồn đọng vốn.
- **Ngoại lệ:** Nếu nhà cung cấp giao thừa hàng và nhà thuốc đồng ý mua thêm, Chủ nhà thuốc phải thực hiện lập đơn PO bổ sung hoặc điều chỉnh đơn PO trước khi tiếp nhận số lượng vượt mức.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptDAO.confirmReceipt():530`, `GoodsReceiptServlet.validateReceipt():490`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-12`.

---

### Nhóm 4: Ghi nhận Tồn kho & Cập nhật Dữ liệu Lô

#### `BR-PUR-013`: Thời điểm và Tính Nguyên tử của Giao dịch Tăng Tồn kho
- **Phát biểu quy tắc:** Việc tăng tồn kho vật lý (`on_hand_quantity`) và tồn kho khả dụng (`saleable_quantity`) CHỈ XẢY RA DUY NHẤT TẠI THỜI ĐIỂM XÁC NHẬN PHIẾU NHẬP KHO (`confirmReceipt`). Toàn bộ các thao tác: tạo lô mới hoặc cộng dồn lô cũ, ghi nhật ký biến động kho (`inventory_movements`), cập nhật số lượng đã nhận trên đơn PO (`purchase_order_items.received_quantity`), và chuyển trạng thái chứng từ PHẢI ĐƯỢC THỰC THI TRONG MỘT GIAO DỊCH DUY NHẤT (Single Atomic Transaction).
- **Điều kiện áp dụng:** Hành động bấm nút "Xác nhận nhập kho" (Confirm Receipt).
- **Hành vi bắt buộc:**
  - Ở trạng thái Bản nháp (`BAN_NHAP`), phiếu nhập hoàn toàn không làm thay đổi tồn kho và không tạo bất kỳ bản ghi biến động nào.
  - Khi người dùng bấm Xác nhận, hệ thống kiểm tra khóa dòng dữ liệu (`SELECT ... FOR UPDATE`) để bảo đảm không có thao tác xác nhận trùng lặp diễn ra đồng thời.
  - Nếu bất kỳ bước nào trong chuỗi xử lý bị thất bại (lỗi kết nối, sai lệch hạn dùng, vượt số lượng), toàn bộ giao dịch được hoàn tác (`ROLLBACK`) sạch sẽ về trạng thái ban đầu. Tuyệt đối không xảy ra tình trạng phiếu đã đổi trạng thái mà tồn kho chưa tăng, hoặc tồn kho tăng nhưng đơn PO chưa được cập nhật.
  - Sau khi giao dịch hoàn tất thành công (`COMMIT`), hệ thống ghi nhận một bản ghi loại `NHAP_KHO` trên bảng `inventory_movements` cho từng lô hàng được chấp nhận, lưu vết rõ ràng: Số lượng tăng ($+Q$), Tồn trước (`on_hand_before`), Tồn sau (`on_hand_after`), và Mã tham chiếu chứng từ (`goods_receipt_id`).
- **Tác động tồn kho & số tiền:**
  $$\text{on\_hand\_quantity}_{\text{new}} = \text{on\_hand\_quantity}_{\text{old}} + \text{accepted\_quantity}$$
  $$\text{reserved\_quantity}_{\text{new}} = \text{reserved\_quantity}_{\text{old}} \quad (\text{Không đổi})$$
  $$\text{saleable\_quantity}_{\text{new}} = \text{saleable\_quantity}_{\text{old}} + \text{accepted\_quantity}$$
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-004`); `GoodsReceiptDAO.confirmReceipt()`.
- **Tham chiếu:** `FR-PUR-02`, `FR-INV-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-13`.

#### `BR-PUR-014`: Xử lý Trùng Số Lô và Chống Xung đột Thông tin Lô (Batch Conflict)
- **Phát biểu quy tắc:** Khi nhập một lô thuốc có Số lô (`batch_number`) đã tồn tại trong hệ thống đối với cùng một sản phẩm (`product_id`), hệ thống kiểm tra tính đồng nhất của Hạn sử dụng. Nếu Hạn sử dụng trùng khớp hoàn toàn, hệ thống thực hiện cộng dồn số lượng vào lô hiện có; nếu Hạn sử dụng khác biệt, hệ thống CHẶN ĐỨNG GIAO DỊCH để ngăn chặn việc tái sử dụng số lô sai quy chuẩn.
- **Điều kiện áp dụng:** Tiếp nhận thuốc có số lô đã từng được tạo trong bảng `inventory_batches`.
- **Hành vi bắt buộc:**
  - Hệ thống truy vấn bản ghi lô theo cặp định danh `(product_id, batch_number)`.
  - **Trường hợp 1 (Lô mới chưa từng có):** Tạo bản ghi mới trong `inventory_batches`. Khởi tạo `on_hand_quantity = accepted_quantity`, `reserved_quantity = 0`. Trạng thái lô được gán:
    - `CO_SAN`: Nếu $\text{expiry\_date} - \text{CURRENT\_DATE}() > 90\text{ ngày}$.
    - `SAP_HET_HAN`: Nếu $0 < \text{expiry\_date} - \text{CURRENT\_DATE}() \le 90\text{ ngày}$.
  - **Trường hợp 2 (Lô đã tồn tại và HSD trùng khớp):** Tái sử dụng `batch_id` hiện tại, cập nhật tăng tồn: $\text{on\_hand} = \text{on\_hand} + \text{accepted\_quantity}$. Nếu trạng thái lô trước đó là `HET_HANG` (do hết tồn kho), hệ thống tự động đánh giá lại trạng thái dựa trên HSD để mở lại lô bán hàng.
  - **Trường hợp 3 (Xung đột Lô - Batch Conflict):** Nếu lô đã tồn tại nhưng có `expiry_date` trong cơ sở dữ liệu KHÁC với `expiry_date` ghi trên phiếu nhập hiện tại, hệ thống hủy bỏ giao dịch với mã lỗi `batchconflict` và thông báo: *"Xung đột thông tin lô: Số lô này đã tồn tại trong kho với hạn dùng khác. Vui lòng kiểm tra lại bao bì hoặc số lô của nhà sản xuất."*
- **Tác động tồn kho & số tiền:** Đảm bảo một cặp số lô - hạn dùng luôn đại diện cho một mẻ sản xuất duy nhất, không làm sai lệch thuật toán xuất kho FEFO.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) (`BR-BE-008`); `GoodsReceiptDAO.confirmReceipt():560`.
- **Tham chiếu:** `FR-PUR-02`, `FR-INV-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-14`.

#### `BR-PUR-015`: Tự động Cập nhật Tiến độ Đơn Đặt hàng PO và Chuyển Trạng thái
- **Phát biểu quy tắc:** Sau khi một phiếu nhập kho được xác nhận, hệ thống tự động cộng dồn số lượng thực nhận vào trường `received_quantity` của các dòng hàng tương ứng trên đơn PO, đồng thời tự động tính toán lại và cập nhật trạng thái tổng thể của Đơn đặt hàng PO.
- **Điều kiện áp dụng:** Ngay sau khi các dòng hàng được ghi nhận vào kho trong giao dịch `confirmReceipt`.
- **Hành vi bắt buộc:**
  - Cập nhật số lượng đã nhận trên từng dòng:
    $$\text{received\_quantity}_{\text{new}} = \text{received\_quantity}_{\text{old}} + \text{quantity}_{\text{accepted}}$$
  - Đánh giá trạng thái mới của toàn bộ Đơn đặt hàng PO:
    - Nếu $\forall \text{item} \in \text{PO}: \text{received\_quantity} \ge \text{ordered\_quantity}$ $\rightarrow$ Trạng thái PO tự động chuyển thành **Đã nhận đủ (`DA_NHAN_DU`)**.
    - Nếu $\exists \text{item} \in \text{PO}: \text{received\_quantity} > 0$ nhưng chưa đủ toàn bộ $\rightarrow$ Trạng thái PO tự động chuyển thành **Đã nhận một phần (`DA_NHAN_MOT_PHAN`)**.
  - Đánh giá trạng thái của chính Phiếu nhập kho:
    - Nếu 100% dòng hàng kiểm nhận đều đạt `CHAP_NHAN` $\rightarrow$ Trạng thái phiếu nhập là **Đã xác nhận (`DA_XAC_NHAN`)**.
    - Nếu có sự pha trộn giữa dòng `CHAP_NHAN` và dòng `TU_CHOI` $\rightarrow$ Trạng thái phiếu nhập là **Chấp nhận một phần (`CHAP_NHAN_MOT_PHAN`)**.
- **Tác động tồn kho & số tiền:** Khép kín tiến độ mua hàng và kiểm soát lượng hàng còn thiếu cần nhà cung cấp giao tiếp.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** Hệ thống tự động xử lý.
- **Nguồn:** `GoodsReceiptDAO.confirmReceipt():585-610`, `db_vi_full.sql:222`.
- **Tham chiếu:** `FR-PUR-01`, `FR-PUR-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-15`.

---

### Nhóm 5: Giá trị Chứng từ, Giá vốn & Đối chiếu Hóa đơn

#### `BR-PUR-016`: Xác định Giá Nhập, Thuế VAT và Thiết lập Giá Vốn Lô Hàng
- **Phát biểu quy tắc:** Đơn giá nhập ghi nhận trên phiếu nhập kho (`cost_price`) là căn cứ pháp lý và kế toán trực tiếp để thiết lập Giá vốn hàng bán (COGS) cho lô hàng đó khi xuất bán theo nguyên tắc FEFO. Đơn giá nhập phải được quy đổi về đơn vị bán lẻ nhỏ nhất (`base_unit`).
- **Điều kiện áp dụng:** Ghi nhận thông tin chi phí mua hàng trên từng dòng phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Đơn giá nhập `cost_price` là giá sau khi đã tính toán trừ chiết khấu dòng hàng và cộng thuế giá trị gia tăng (VAT) được phân bổ theo quy định hóa đơn (đơn giá mua thực tế vào kho).
  - Giá vốn này được lưu trữ trực tiếp vào bản ghi dòng nhập kho `goods_receipt_items.cost_price`, đồng thời được kế thừa sang bảng theo dõi giá vốn xuất bán `sale_item_batch_allocations` khi lô thuốc được bán tại quầy POS hoặc đơn online.
  - Khi phiếu nhập được xác nhận, hệ thống đồng thời cập nhật đơn giá này vào trường Giá nhập gần nhất (`last_cost_price`) trong bảng liên kết `supplier_products` để phục vụ gợi ý đơn giá cho các lần lập đơn mua tiếp theo.
  - Tuyệt đối không tự động thay đổi Giá bán niêm yết của sản phẩm (`products.price`) khi giá nhập thay đổi. Việc điều chỉnh giá bán thuộc về quyết định kinh doanh độc lập của Chủ nhà thuốc.
- **Tác động tồn kho & số tiền:** Làm căn cứ tính toán giá trị tài sản kho và biên lợi nhuận gộp trong báo cáo quản trị.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-013`); `PosDAO.java:310`, `db_vi_full.sql:972`.
- **Tham chiếu:** `FR-PUR-02`, `FR-REP-02`, `US-REP-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-16`.

#### `BR-PUR-017`: Ghi nhận Số Hóa đơn NCC và Nguyên tắc Đối chiếu Công nợ Độc lập
- **Phát biểu quy tắc:** Phiếu nhập kho hỗ trợ ghi nhận Số hóa đơn/chứng từ giao hàng của nhà cung cấp (`invoice_number`) và ghi chú chứng từ (`note`) để phục vụ đối soát kế toán. Việc xác nhận nhập kho không đồng nghĩa với việc hoàn tất thanh toán và không tự động trừ tiền mặt tại quầy.
- **Điều kiện áp dụng:** Khai báo thông tin chứng từ kèm theo trên phiếu nhập kho.
- **Hành vi bắt buộc:**
  - Người lập phiếu có thể nhập Số hóa đơn VAT hoặc Số phiếu xuất kho của nhà cung cấp vào trường `invoice_number` (độ dài tối đa 100 ký tự).
  - Hệ thống cho phép lưu số hóa đơn để đối soát, nhưng không coi trường này là duy nhất tuyệt đối trên toàn hệ thống (vì các nhà cung cấp khác nhau có thể trùng số seri hóa đơn, hoặc một hóa đơn lớn có thể được nhập kho thành nhiều đợt).
  - Tổng giá trị hàng thực nhận được tính bằng:
    $$\text{Total Receipt Value} = \sum_{i \in \text{CHAP\_NHAN}} (\text{quantity}_i \times \text{cost\_price}_i)$$
  - Giá trị này được chuyển sang phân hệ Quản lý Tài chính/Công nợ (`MOD-PAY`) để ghi nhận khoản Phải trả nhà cung cấp (Accounts Payable). Việc chi trả tiền mặt hoặc chuyển khoản ngân hàng cho nhà cung cấp được thực hiện qua các phiếu chi riêng biệt.
- **Tác động tồn kho & số tiền:** Ghi nhận nghĩa vụ nợ phải trả, không thay đổi số dư tiền mặt của ca bán hàng.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptServlet.readReceiptForm()`, `db_vi_full.sql:220`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-17`.

---

### Nhóm 6: Điều chỉnh Sai sót, Hủy phiếu & Phân quyền Truy vết

#### `BR-PUR-018`: Quy tắc Chỉnh sửa và Hủy bỏ Phiếu Nhập kho
- **Phát biểu quy tắc:** Phiếu nhập kho chỉ được phép chỉnh sửa nội dung hoặc hủy bỏ khi đang ở trạng thái Bản nháp (`BAN_NHAP`). Một khi phiếu nhập đã được xác nhận (`DA_XAC_NHAN` hoặc `CHAP_NHAN_MOT_PHAN`), hệ thống KHÓA VĨNH VIỄN toàn bộ quyền chỉnh sửa và hủy phiếu.
- **Điều kiện áp dụng:** Thao tác sửa đổi hoặc bấm hủy phiếu nhập kho.
- **Hành vi bắt buộc:**
  - **Ở trạng thái `BAN_NHAP`:** Người dùng có quyền thay đổi ngày nhận, số hóa đơn, ghi chú, thêm/xóa dòng hàng, sửa số lượng, đơn giá, số lô, hạn dùng. Nếu bấm "Hủy phiếu" (`cancelDraft`), trạng thái chuyển thành `DA_HUY`. Việc hủy bản nháp hoàn toàn không tác động đến tồn kho (vì bản nháp chưa từng tăng tồn).
  - **Ở trạng thái `DA_XAC_NHAN` hoặc `CHAP_NHAN_MOT_PHAN`:** Hệ thống vô hiệu hóa hoàn toàn các nút Sửa/Hủy. Nếu có yêu cầu can thiệp trái phép, phương thức DAO trả về lỗi `noteditable` hoặc `notcancellable` và giữ nguyên trạng thái chứng từ.
- **Tác động tồn kho & số tiền:** Bảo vệ tính toàn vẹn và bất biến của sổ sách kho dược phẩm.
- **Ngoại lệ:** Không có bất kỳ ngoại lệ nào cho phép xóa hoặc sửa trực tiếp phiếu nhập đã xác nhận.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptDAO.updateDraft()`, `GoodsReceiptDAO.cancelDraft()`, `GoodsReceiptServlet.java:235-330`.
- **Tham chiếu:** `FR-PUR-02`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-18`.

#### `BR-PUR-019`: Xử lý Sai lệch Hàng hóa Phát hiện Sau khi Đã Nhập kho
- **Phát biểu quy tắc:** Trường hợp sau khi đã bấm xác nhận nhập kho mà phát hiện sai lệch (như nhập nhầm số lượng, sai số lô, nhầm đơn giá, hoặc hàng hóa bị lỗi kỹ thuật cần hoàn trả), người dùng TUYỆT ĐỐI KHÔNG ĐƯỢC đảo ngược trực tiếp giao dịch nhập kho. Mọi hiệu chỉnh bắt buộc phải được thực hiện thông qua Phiếu Điều Chỉnh Tồn Kho (`Inventory Adjustment`) hoặc Quy trình Trả Hàng Nhà Cung Cấp (`Vendor Return`).
- **Điều kiện áp dụng:** Phát sinh nhu cầu sửa sai số liệu kho sau khi phiếu nhập đã chuyển sang trạng thái đã xác nhận.
- **Hành vi bắt buộc:**
  - **Nếu phát hiện hàng bị hư hỏng, vỡ móp, hoặc lỗi bao bì:** Chủ nhà thuốc lập Phiếu Điều Chỉnh Tồn Kho giảm số lượng với lý do rõ ràng (ví dụ: *"Hỏng bao bì sau nhập kho"*, *"Lỗi chất lượng từ NCC"* per `BR-INV-007`).
  - **Nếu muốn trả lại hàng cho nhà phân phối:** Thực hiện qua quy trình Xuất trả hàng nhà cung cấp theo quy định tại tài liệu [`12_RETURN_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/12_RETURN_RULES.md).
  - **Nếu một phần thuốc của lô hàng đó đã được bán lẻ tại quầy POS hoặc đã được phân bổ cho đơn online:** Hệ thống cấm tuyệt đối việc điều chỉnh số lượng tồn kho giảm xuống dưới số lượng đang bị giữ chỗ (`on_hand >= reserved`).
- **Tác động tồn kho & số tiền:** Bảo đảm mọi biến động kho đều có chứng từ giải trình và dấu vết kiểm toán độc lập.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-007`, `BR-INV-012`); `InventoryAdjustmentDAO.java`.
- **Tham chiếu:** `FR-INV-04`, `US-INV-04`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-19`.

#### `BR-PUR-020`: Phân định Trách nhiệm và Lưu vết Kiểm toán Toàn vẹn (Audit Trail)
- **Phát biểu quy tắc:** Mọi hành động lập đơn, phê duyệt đơn mua, tạo phiếu nhập, kiểm nhận và xác nhận nhập kho đều phải được hệ thống tự động ghi nhận danh tính người thực hiện (`user_id`), thời điểm thực hiện chính xác đến từng giây, và lưu vết bất biến trong cơ sở dữ liệu.
- **Điều kiện áp dụng:** Tất cả các thao tác trong module Mua hàng và Nhập kho.
- **Hành vi bắt buộc:**
  - Bảng `purchase_orders` lưu trữ: Người lập đơn (`created_by`), Thời gian tạo (`created_at`), và Thời gian cập nhật sau cùng (`updated_at`).
  - Bảng `goods_receipts` lưu trữ: Người tiếp nhận hàng (`received_by`), Ngày nhận hàng (`receipt_date`), Thời gian tạo (`created_at`), và Thời gian cập nhật trạng thái (`updated_at`).
  - Bảng `inventory_movements` lưu trữ: Bản ghi biến động `NHAP_KHO` với ID người thực hiện (`performed_by`), Mã phiếu nhập kho tham chiếu (`reference_id = goods_receipt_id`), cùng số tồn kho trước và sau biến động.
  - Tuyệt đối cấm can thiệp hoặc sửa đổi thủ công các trường dữ liệu dấu vết kiểm toán này.
- **Tác động tồn kho & số tiền:** Phục vụ công tác thanh tra dược, kiểm toán nội bộ và xác định trách nhiệm cá nhân khi xảy ra sự cố thuốc.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`.
- **Nguồn:** `GoodsReceiptDAO.confirmReceipt()`, `db_vi_full.sql:372-405`.
- **Tham chiếu:** `FR-SYS-05`, `US-PUR-03`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-PUR-20`.

---

## 8. VÒNG ĐỜI VÀ MA TRẬN CHUYỂN TRẠNG THÁI CHỨNG TỪ (LIFECYCLE & STATE MACHINE)

### 8.1. Sơ đồ Vòng đời Đơn Đặt hàng Mua (Purchase Order Lifecycle)

```mermaid
stateDiagram-v2
    [*] --> BAN_NHAP : Tạo đơn dự trù (Nhân viên / Chủ quán)
    BAN_NHAP --> DA_DAT_HANG : Phê duyệt đơn mua (Chỉ Chủ quán)
    BAN_NHAP --> DA_HUY : Hủy đơn nháp (Chủ quán)
    DA_DAT_HANG --> DA_HUY : Hủy đơn đã đặt (Chỉ khi chưa nhận hàng)
    DA_DAT_HANG --> DA_NHAN_MOT_PHAN : Xác nhận phiếu nhập đầu tiên (Nhận thiếu)
    DA_DAT_HANG --> DA_NHAN_DU : Xác nhận phiếu nhập (Nhận đủ 100%)
    DA_NHAN_MOT_PHAN --> DA_NHAN_MOT_PHAN : Tiếp tục nhận thêm các đợt sau (Vẫn chưa đủ)
    DA_NHAN_MOT_PHAN --> DA_NHAN_DU : Tiếp nhận đợt cuối đủ 100% số lượng
    DA_NHAN_DU --> [*] : Hoàn tất đơn mua
    DA_HUY --> [*] : Đóng đơn hủy
```

### 8.2. Ma trận Chuyển trạng thái Đơn Đặt hàng Mua (PO State Transitions)

| Trạng thái hiện tại | Thao tác thực hiện | Điều kiện kiểm tra | Trạng thái tiếp theo | Vai trò cho phép | Tác động kho |
| :--- | :--- | :--- | :--- | :---: | :---: |
| *(Chưa có)* | Tạo mới đơn PO | Chọn NCC hợp lệ, sản phẩm $> 0$, số lượng $> 0$ | `BAN_NHAP` | Chủ quán, Nhân viên | Không tác động |
| `BAN_NHAP` | Cập nhật đơn PO | Chỉ sửa khi còn là bản nháp | `BAN_NHAP` | Chủ quán, Nhân viên | Không tác động |
| `BAN_NHAP` | Phê duyệt đơn mua | Người dùng là Chủ nhà thuốc | `DA_DAT_HANG` | **Chỉ Chủ quán** | Không tác động |
| `BAN_NHAP` | Hủy đơn nháp | Xác nhận hủy bỏ | `DA_HUY` | **Chỉ Chủ quán** | Không tác động |
| `DA_DAT_HANG` | Hủy đơn đặt hàng | $\sum \text{received\_quantity} == 0$ | `DA_HUY` | **Chỉ Chủ quán** | Không tác động |
| `DA_DAT_HANG` | Xác nhận nhập hàng đợt 1 | Có ít nhất 1 dòng nhận, chưa đủ tổng đơn | `DA_NHAN_MOT_PHAN` | Hệ thống tự động | **Tăng tồn kho** |
| `DA_DAT_HANG` | Xác nhận nhập hàng đủ | Nhận đủ 100% số lượng toàn bộ dòng | `DA_NHAN_DU` | Hệ thống tự động | **Tăng tồn kho** |
| `DA_NHAN_MOT_PHAN`| Xác nhận nhập hàng tiếp | Tổng nhận vẫn chưa đủ 100% | `DA_NHAN_MOT_PHAN` | Hệ thống tự động | **Tăng tồn kho** |
| `DA_NHAN_MOT_PHAN`| Xác nhận nhập hàng đợt cuối | Nhận đủ phần còn lại của đơn hàng | `DA_NHAN_DU` | Hệ thống tự động | **Tăng tồn kho** |
| `DA_NHAN_MOT_PHAN`| Yêu cầu Hủy đơn | Đã phát sinh nhận hàng thực tế | **BỊ CHẶN (Lỗi)** | Không ai có quyền | Không tác động |
| `DA_NHAN_DU` | Mọi thao tác sửa/hủy | Đơn đã hoàn tất tiếp nhận | **BỊ CHẶN (Lỗi)** | Không ai có quyền | Không tác động |
| `DA_HUY` | Mọi thao tác | Đơn đã bị hủy | **BỊ CHẶN (Lỗi)** | Không ai có quyền | Không tác động |

---

### 8.3. Sơ đồ Vòng đời Phiếu Nhập kho (Goods Receipt Lifecycle)

```mermaid
stateDiagram-v2
    [*] --> BAN_NHAP : Lập phiếu kiểm nhận (Gắn với PO mở)
    BAN_NHAP --> BAN_NHAP : Cập nhật kiểm đếm, số lô, HSD
    BAN_NHAP --> DA_HUY : Hủy phiếu nháp (Chủ quán / Nhân viên)
    BAN_NHAP --> DA_XAC_NHAN : Xác nhận nhập kho (100% dòng Đạt)
    BAN_NHAP --> CHAP_NHAN_MOT_PHAN : Xác nhận nhập kho (Có dòng Đạt + Từ chối)
    DA_XAC_NHAN --> [*] : Khóa vĩnh viễn (Đã tăng tồn kho)
    CHAP_NHAN_MOT_PHAN --> [*] : Khóa vĩnh viễn (Đã tăng tồn kho dòng Đạt)
    DA_HUY --> [*] : Khóa vĩnh viễn (Không tăng kho)
```

### 8.4. Ma trận Chuyển trạng thái Phiếu Nhập kho (Goods Receipt State Transitions)

| Trạng thái hiện tại | Thao tác thực hiện | Điều kiện kiểm tra bắt buộc | Trạng thái tiếp theo | Tác động Kho Dược | Tác động Đơn PO |
| :--- | :--- | :--- | :--- | :---: | :---: |
| *(Chưa có)* | Tạo mới phiếu tiếp nhận | Chọn đơn PO mở (`DA_DAT_HANG`/`DA_NHAN_MOT_PHAN`), ngày nhận $\le$ hôm nay | `BAN_NHAP` | Không tác động | Không tác động |
| `BAN_NHAP` | Chỉnh sửa phiếu nháp | Phiếu vẫn còn ở trạng thái `BAN_NHAP` | `BAN_NHAP` | Không tác động | Không tác động |
| `BAN_NHAP` | Hủy phiếu nháp | Phiếu chưa từng xác nhận nhập | `DA_HUY` | Không tác động | Không tác động |
| `BAN_NHAP` | Xác nhận nhập kho toàn bộ | Có $\ge 1$ dòng Đạt; 0 dòng Từ chối; HSD $>$ ngày nhận; Không vượt số lượng PO còn lại | `DA_XAC_NHAN` | **Tăng tồn On-Hand & Available** | **Cập nhật nhận đủ hoặc một phần** |
| `BAN_NHAP` | Xác nhận nhập một phần | Có $\ge 1$ dòng Đạt; Có $\ge 1$ dòng Từ chối (có lý do); HSD dòng Đạt $>$ ngày nhận | `CHAP_NHAN_MOT_PHAN` | **Tăng tồn chỉ cho dòng Đạt** | **Cập nhật nhận một phần** |
| `BAN_NHAP` | Xác nhận nhập khi từ chối hết | 100% dòng bị Từ chối (`allrejected`) | **BỊ CHẶN (Lỗi)** | Không tác động | Không tác động |
| `DA_XAC_NHAN` | Thao tác Sửa / Hủy | Phiếu đã hoàn tất vào sổ kho | **BỊ CHẶN (Lỗi)** | Không tác động | Không tác động |
| `CHAP_NHAN_MOT_PHAN`| Thao tác Sửa / Hủy | Phiếu đã hoàn tất vào sổ kho | **BỊ CHẶN (Lỗi)** | Không tác động | Không tác động |
| `DA_HUY` | Mọi thao tác phục hồi | Phiếu đã bị hủy | **BỊ CHẶN (Lỗi)** | Không tác động | Không tác động |

---

## 9. MA TRẬN SỰ KIỆN VÀ TÁC ĐỘNG TỒN KHO, THANH TOÁN, CÔNG NỢ (EVENT-DRIVEN IMPACT MATRIX)

| Mã Sự kiện | Tên Sự kiện Nghiệp vụ | Trạng thái Chứng từ liên quan | Tác động Tồn Kho Vật lý (`On-Hand`) | Tác động Tồn Kho Giữ chỗ (`Reserved`) | Tác động Tồn Khả dụng (`Saleable`) | Tác động Công nợ Nhà cung cấp | Tác động Dòng tiền / Quỹ mặt |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **EVT-PUR-01** | Tạo Đơn mua PO mới | `BAN_NHAP` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-PUR-02** | Chủ quán duyệt Đơn mua PO | `DA_DAT_HANG` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-PUR-03** | Hủy Đơn mua PO chưa nhận | `DA_HUY` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-PUR-04** | Lập Phiếu nhập kho nháp | `BAN_NHAP` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-PUR-05** | Hủy Phiếu nhập kho nháp | `DA_HUY` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-PUR-06** | Xác nhận Nhập kho (Đạt 100%) | `DA_XAC_NHAN` | **TĂNG (+Q)** | **KHÔNG ĐỔI (0)** | **TĂNG (+Q)** | **Ghi nhận Phải trả (+Tiền)** | Có điều kiện (Chưa trừ tiền mặt) |
| **EVT-PUR-07** | Xác nhận Nhập kho (Có từ chối)| `CHAP_NHAN_MOT_PHAN`| **TĂNG (+Q_đạt)** | **KHÔNG ĐỔI (0)** | **TĂNG (+Q_đạt)** | **Ghi nhận Phải trả (+Tiền_đạt)**| Có điều kiện (Chưa trừ tiền mặt) |
| **EVT-PUR-08** | Xác nhận trùng phiếu nhập | Đã xác nhận trước đó | **BỊ CHẶN (0)** | Không tác động | Không tác động | **BỊ CHẶN (0)** | Không tác động |
| **EVT-PUR-09** | Chi tiền thanh toán cho NCC | Phiếu chi hoàn tất (`MOD-PAY`)| Không tác động | Không tác động | Không tác động | **GIẢM NỢ (-Tiền)** | **GIẢM TIỀN MẶT / BANK (-Tiền)** |
| **EVT-PUR-10** | Trả lại hàng đã nhập cho NCC | Phiếu xuất trả (`MOD-RET`) | **GIẢM (-Q_trả)** | Không tác động | **GIẢM (-Q_trả)** | **GIẢM NỢ (-Tiền_trả)** | Có điều kiện (Hoàn tiền hoặc bù trừ) |

---

## 10. CÔNG THỨC TÍNH TOÁN TIỀN VÀ VÍ DỤ MINH HỌA (FINANCIAL FORMULAS & EXAMPLES)

### 10.1. Hệ thống Công thức Chuẩn hóa

1. **Thành tiền của từng dòng Đơn đặt hàng PO:**
   $$\text{PO\_Item\_Subtotal} = \text{ordered\_quantity} \times \text{unit\_cost}$$
2. **Tổng giá trị dự toán Đơn đặt hàng PO:**
   $$\text{PO\_Total\_Amount} = \sum_{i=1}^{n} \text{PO\_Item\_Subtotal}_i$$
3. **Thành tiền thực nhận của từng dòng Phiếu nhập kho:**
   $$\text{Receipt\_Line\_Amount} = \begin{cases} \text{quantity}_i \times \text{cost\_price}_i & \text{khi } \text{inspection\_result}_i = \text{'CHAP\_NHAN'} \\ 0 & \text{khi } \text{inspection\_result}_i = \text{'TU\_CHOI'} \end{cases}$$
4. **Tổng giá trị hàng nhập kho thực tế (Làm căn cứ ghi nhận công nợ NCC):**
   $$\text{Total\_Receipt\_Value} = \sum_{i \in \text{CHAP\_NHAN}} (\text{quantity}_i \times \text{cost\_price}_i)$$
5. **Số lượng còn thiếu cần giao tiếp của một mặt hàng trên đơn PO:**
   $$\text{PO\_Remaining\_Quantity} = \text{ordered\_quantity} - \text{received\_quantity}$$
6. **Quy tắc làm tròn tiền tệ:** Mọi giá trị tiền tệ trong hệ thống PharmaFlow được tính bằng Đồng Việt Nam (VND), quy tròn đến hàng đơn vị nguyên (không sử dụng số thập phân xu lẻ theo thông lệ thanh toán Việt Nam).

---

### 10.2. Ví dụ Nghiệp vụ Thực tế: Mua hàng, Tiếp nhận Nhiều Lô & Xử lý Từ chối

#### Bối cảnh:
Nhà thuốc PharmaFlow lập Đơn đặt hàng mua `PO-202610-001` gửi **Công ty Dược phẩm MediSupply**:
- **Sản phẩm A (Paracetamol 500mg):** Đặt mua 100 hộp, đơn giá dự kiến 16.000 đ/hộp $\rightarrow$ Thành tiền: 1.600.000 đ.
- **Sản phẩm B (Kháng sinh Amoxicillin 500mg):** Đặt mua 50 hộp, đơn giá dự kiến 65.000 đ/hộp $\rightarrow$ Thành tiền: 3.250.000 đ.
- **Tổng giá trị đơn PO:** $1.600.000 + 3.250.000 = 4.850.000\text{ đ}$.
- Đơn PO được Chủ nhà thuốc phê duyệt chuyển trạng thái sang `DA_DAT_HANG`.

#### Diễn biến Đợt Giao hàng Thứ Nhất (Phiếu nhập `GR-001`):
Nhà cung cấp mang hàng tới kèm Phiếu giao hàng. Dược sĩ quầy thực hiện kiểm đếm và phát hiện:
1. **Sản phẩm A:** Giao đủ 100 hộp nhưng gồm 2 lô khác nhau:
   - Dòng 1: Lô `PARA-L01`, HSD: 15/10/2027, Số lượng: 60 hộp, Đơn giá thực tế: 16.000 đ. Kết quả kiểm tra: Đạt $\rightarrow$ `CHAP_NHAN`.
   - Dòng 2: Lô `PARA-L02`, HSD: 20/12/2027, Số lượng: 40 hộp, Đơn giá thực tế: 16.000 đ. Kết quả kiểm tra: Đạt $\rightarrow$ `CHAP_NHAN`.
2. **Sản phẩm B:** Giao 50 hộp thuộc 1 lô `AMOX-B01`:
   - Dòng 3: Lô `AMOX-B01`, HSD: 10/11/2026 (Chỉ còn 10 ngày nữa hết hạn!), Số lượng: 20 hộp, Đơn giá: 65.000 đ. Dược sĩ phát hiện thuốc sắp hết hạn nên từ chối nhận $\rightarrow$ `TU_CHOI` (Lý do: *"Hạn dùng dưới 1 tháng, vi phạm quy định nhập kho GPP"*).
   - Dòng 4: Lô `AMOX-B02`, HSD: 15/08/2028, Số lượng: 30 hộp, Đơn giá: 65.000 đ. Kết quả kiểm tra: Bao bì nguyên vẹn $\rightarrow$ `CHAP_NHAN`.

#### Kết quả Xử lý khi Bấm "Xác nhận Nhập kho":
1. **Kiểm tra Giao vượt:**
   - Sản phẩm A: Tổng nhận chấp nhận $= 60 + 40 = 100$ hộp $\le 100$ hộp đặt $\rightarrow$ **Hợp lệ**.
   - Sản phẩm B: Tổng nhận chấp nhận $= 30$ hộp $\le 50$ hộp đặt $\rightarrow$ **Hợp lệ**. (20 hộp bị từ chối không tính vào số lượng nhận).
2. **Tác động Tồn kho Thực tế:**
   - Tạo mới hoặc cộng dồn lô `PARA-L01`: Tồn tăng $+60$.
   - Tạo mới hoặc cộng dồn lô `PARA-L02`: Tồn tăng $+40$.
   - Tạo mới hoặc cộng dồn lô `AMOX-B02`: Tồn tăng $+30$.
   - Lô `AMOX-B01`: Không tạo lô, tồn kho bằng $0$.
   - Ghi nhận 3 bản ghi nhật ký kho `inventory_movements` tương ứng với 3 lô được chấp nhận.
3. **Cập nhật Tiến độ Đơn PO `PO-202610-001`:**
   - Sản phẩm A: `received_quantity = 100 / 100` (Đã nhận đủ).
   - Sản phẩm B: `received_quantity = 30 / 50` (Còn thiếu 20 hộp).
   - Trạng thái đơn PO tự động chuyển thành: **`DA_NHAN_MOT_PHAN`**.
4. **Trạng thái Phiếu Nhập kho `GR-001`:**
   - Vì có dòng Amoxicillin bị từ chối nên trạng thái phiếu nhập là: **`CHAP_NHAN_MOT_PHAN`**.
5. **Giá trị Hàng Nhập kho & Nghĩa vụ Thanh toán:**
   $$\text{Total Receipt Value} = (60 \times 16.000) + (40 \times 16.000) + (30 \times 65.000) = 960.000 + 640.000 + 1.950.000 = 3.550.000\text{ đ}$$
   - Nhà thuốc chỉ ghi nhận công nợ phải trả cho nhà cung cấp số tiền là **3.550.000 đ** (thay vì 4.850.000 đ theo đơn đặt hàng ban đầu). 20 hộp thuốc bị từ chối được hoàn trả ngay cho bên giao hàng.

---

## 11. PHÂN QUYỀN THAO TÁC NGHIỆP VỤ (ROLE-BASED ACCESS CONTROL - RBAC)

Căn cứ theo ma trận quyền hạn quy định tại [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md):

| Mã Quyền | Tên Hành động Nghiệp vụ | Chủ Nhà Thuốc (`CHU_QUAN_QUAN_TRI`) | Dược Sĩ Quầy (`NHAN_VIEN`) | Shipper (`NHAN_VIEN_GIAO_HANG`) | Khách Hàng (`KHACH_HANG`) | Ghi chú & Ràng buộc Hệ thống |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| `PERM-PUR-01` | Xem danh sách & chi tiết Đơn mua PO | **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Nhân viên được xem để theo dõi lịch hàng về |
| `PERM-PUR-02` | Tạo mới & sửa Đơn mua dự trù (Draft PO)| **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Nhân viên chỉ được tạo đơn ở trạng thái `BAN_NHAP` |
| `PERM-PUR-03` | **Phê duyệt chính thức Đơn mua PO** | **CHO PHÉP** | **CẤM TUYỆT ĐỐI** | CẤM | CẤM | **Chỉ Chủ nhà thuốc mới có quyền chuyển `DA_DAT_HANG`** |
| `PERM-PUR-03` | Hủy Đơn mua PO | **CHO PHÉP** | **CẤM TUYỆT ĐỐI** | CẤM | CẤM | Chỉ Chủ quán mới được hủy đơn mua hàng |
| `PERM-PUR-04` | Tạo mới & sửa Phiếu nhập kho nháp | **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Dược sĩ tiếp nhận hàng và lập phiếu kiểm đếm |
| `PERM-PUR-05` | Khai báo Số lô, HSD & Kiểm nhận | **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Nhập đầy đủ thông tin kỹ thuật lô thuốc |
| `PERM-PUR-04` | **Xác nhận Nhập kho (`confirmReceipt`)** | **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Cho phép Dược sĩ xác nhận nhập kho để thuốc kịp bán |
| `PERM-PUR-04` | Hủy Phiếu nhập kho nháp | **CHO PHÉP** | **CHO PHÉP** | CẤM | CẤM | Chỉ được hủy khi phiếu còn ở trạng thái `BAN_NHAP` |
| `PERM-INV-08` | Xem Nhật ký Biến động kho (`movements`)| **CHO PHÉP** | CẤM | CẤM | CẤM | Dành riêng cho quản trị kiểm toán nội bộ |

---

## 12. TÌNH HUỐNG VÀ KỊCH BẢN KIỂM CHỨNG (TEST SCENARIOS & VERIFICATION)

| Mã Kịch bản | Tiền điều kiện | Dữ liệu đầu vào | Hành động thực hiện | Kết quả Nghiệp vụ Mong đợi | Quy tắc Liên quan |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-PUR-01** | Nhà cung cấp B có `status = 'NGUNG_HOAT_DONG'` | Đơn PO chọn NCC B | Gửi yêu cầu tạo đơn PO mới | Hệ thống từ chối, báo lỗi: *"Nhà cung cấp đã ngừng hoạt động."* Không tạo đơn. | `BR-PUR-001` |
| **TC-PUR-02** | Thuốc X chưa liên kết NCC A trong `supplier_products` | Đơn PO cho NCC A thêm Thuốc X | Chọn Thuốc X vào danh sách PO | Hệ thống không hiển thị Thuốc X trong danh sách chọn; từ chối nếu ép ID. | `BR-PUR-002` |
| **TC-PUR-03** | NCC A đã có 5 phiếu nhập kho trong quá khứ | Chủ quán bấm Xóa NCC A | Yêu cầu xóa vĩnh viễn NCC A | Hệ thống chặn xóa cứng, chỉ cho phép chuyển sang `NGUNG_HOAT_DONG`. Bảo toàn lịch sử. | `BR-PUR-003` |
| **TC-PUR-04** | Tài khoản đăng nhập là Dược sĩ (`NHAN_VIEN`) | Đơn PO-001 trạng thái `BAN_NHAP` | Nhân viên bấm "Đặt hàng" (Phê duyệt) | Hệ thống ẩn nút hoặc trả về mã lỗi 403. Đơn PO giữ nguyên trạng thái `BAN_NHAP`. | `BR-PUR-004` |
| **TC-PUR-05** | Đơn PO chọn Thuốc A số lượng 10, đơn giá 50.000 | Trình duyệt gửi tổng tiền cố tình sai: 100.000 đ | Bấm Lưu đơn mua PO | Máy chủ bỏ qua số tiền từ client, tự tính toán: $10 \times 50.000 = 500.000\text{ đ}$. Lưu đúng 500.000 đ. | `BR-PUR-005` |
| **TC-PUR-06** | Đơn PO-002 đang ở trạng thái `BAN_NHAP` | Chủ quán bấm Duyệt đơn | Chuyển trạng thái đơn PO | PO chuyển sang `DA_DAT_HANG`. Khóa không cho sửa sản phẩm nữa. Tồn kho chưa đổi. | `BR-PUR-006` |
| **TC-PUR-07** | Đơn PO-003 đang `DA_NHAN_MOT_PHAN` (đã nhận 10 hộp) | Chủ quán bấm "Hủy đơn" | Gửi lệnh hủy đơn PO-003 | Hệ thống từ chối hủy vì đã có hàng vào kho (`received_quantity > 0`). Giữ nguyên PO. | `BR-PUR-007` |
| **TC-PUR-08** | Người dùng bấm tạo Phiếu nhập kho | Không chọn đơn đặt hàng PO | Gửi yêu cầu lưu phiếu nhập | Hệ thống báo lỗi: *"Vui lòng chọn một đơn đặt hàng mua hợp lệ."* Chặn lưu phiếu. | `BR-PUR-008` |
| **TC-PUR-09** | Phiếu nhập có dòng Thuốc A nhưng để trống Số lô | `batch_number = ""` | Bấm Xác nhận nhập kho | Báo lỗi: *"Số lô sản xuất là bắt buộc trên mọi dòng hàng."* Giao dịch bị chặn. | `BR-PUR-009` |
| **TC-PUR-10** | Ngày nhận là `2026-10-31`, Thuốc A có HSD: `2026-10-30` | Đánh dấu dòng là `CHAP_NHAN` | Bấm Xác nhận nhập kho | Báo lỗi: *"Thuốc đã hết hạn vào ngày nhận không thể được chấp nhận — hãy đánh dấu TU_CHOI."* | `BR-PUR-10` |
| **TC-PUR-11** | Phiếu nhập có 1 dòng bị đánh dấu `TU_CHOI` | Để trống lý do từ chối | Bấm Xác nhận nhập kho | Báo lỗi: *"Lý do từ chối là bắt buộc đối với dòng hàng bị từ chối."* Chặn giao dịch. | `BR-PUR-11` |
| **TC-PUR-12** | Đơn PO đặt 50 hộp Thuốc A, chưa nhận hộp nào | Phiếu nhập khai báo nhận 60 hộp | Bấm Xác nhận nhập kho | Báo lỗi: *"Số lượng chấp nhận vượt quá số lượng còn lại trên đơn đặt hàng (Overdelivered)."* | `BR-PUR-12` |
| **TC-PUR-13** | Phiếu nhập hợp lệ với 100 hộp Thuốc B | Bấm "Xác nhận nhập kho" | Chạy transaction `confirmReceipt` | Tồn `On-Hand` tăng $+100$, Tồn `Available` tăng $+100$. Ghi 1 dòng `inventory_movements`. | `BR-PUR-13` |
| **TC-PUR-14** | Kho đã có Thuốc A lô `L01` với HSD `2027-01-01` | Phiếu mới nhập lô `L01` nhưng HSD `2027-05-01` | Bấm Xác nhận nhập kho | Báo lỗi xung đột `batchconflict`. Hoàn tác toàn bộ transaction. Tồn kho không tăng. | `BR-PUR-14` |
| **TC-PUR-15** | Đơn PO đặt 100 hộp Thuốc A. Phiếu nhập nhận 100 hộp | 100% dòng được `CHAP_NHAN` | Bấm Xác nhận nhập kho | Phiếu nhập thành `DA_XAC_NHAN`. Đơn PO tự động chuyển thành `DA_NHAN_DU`. | `BR-PUR-15` |
| **TC-PUR-16** | Nhập lô mới với giá vốn 25.000 đ/viên. Giá bán cũ 35.000 | Lô thuốc vào kho thành công | Kiểm tra giá bán niêm yết | Giá vốn lô ghi nhận 25.000 đ. Giá bán sản phẩm giữ nguyên 35.000 đ (không tự đổi). | `BR-PUR-16` |
| **TC-PUR-17** | Phiếu nhập xác nhận thành công với tổng tiền 10 triệu | Kiểm tra sổ quỹ tiền mặt | Kiểm tra quỹ tiền mặt tại quầy | Quỹ tiền mặt giữ nguyên (chưa chi tiền). Ghi nhận nghĩa vụ công nợ 10 triệu cho NCC. | `BR-PUR-17` |
| **TC-PUR-18** | Phiếu nhập đã ở trạng thái `DA_XAC_NHAN` | Người dùng cố tình gửi POST update | Cố tình sửa số lượng phiếu | DAO trả về `noteditable`. Dữ liệu phiếu và số lượng tồn kho giữ nguyên vẹn 100%. | `BR-PUR-18` |

---

## 13. RANH GIỚI VÀ PHỤ THUỘC NGHIỆP VỤ (BOUNDARIES & DEPENDENCIES)

```
┌────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                       MOD-CAT (Catalog)                                        │
│   • Cung cấp Danh mục Thuốc hoạt động (HOAT_DONG), Đơn vị tính cơ bản (base_unit).            │
│   • Cung cấp Danh mục Nhà cung cấp & liên kết sản phẩm (supplier_products).                   │
└───────────────────────────────────────────────┬────────────────────────────────────────────────┘
                                                │
                                                ▼
┌────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                  MOD-PUR (Mua hàng & Nhập kho)                                 │
│   • Lập và phê duyệt Đơn đặt hàng PO (Chủ quán duyệt).                                        │
│   • Tiếp nhận kiểm đếm, đối soát số lô, HSD và chất lượng (GPP).                               │
│   • Xác nhận nhập kho: Tách dòng Đạt/Từ chối, kiểm soát giao thừa.                            │
└───────────────┬───────────────────────────────────────────────┬────────────────────────────────┘
                │                                               │
                ▼                                               ▼
┌───────────────────────────────────────────────┐ ┌──────────────────────────────────────────────┐
│            MOD-INV (Quản trị Tồn kho)         │ │            MOD-PAY (Tài chính & Công nợ)     │
│  • Tăng số lượng On-Hand & Available.         │ │  • Tiếp nhận Tổng tiền hàng thực nhận.       │
│  • Khởi tạo hoặc cộng dồn inventory_batches.  │ │  • Ghi nhận khoản Phải trả Nhà cung cấp.     │
│  • Ghi nhận nhật ký inventory_movements.      │ │  • Quản lý lịch thanh toán & phiếu chi.      │
└───────────────────────────────────────────────┘ └──────────────────────────────────────────────┘
```

- **Ranh giới với [`06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md):** `PURCHASE_RULES` tiếp nhận sản phẩm từ danh mục nhưng không quản lý việc thêm mới hay sửa thuộc tính dược lý của thuốc. Đơn vị mua hàng bắt buộc phải quy chuẩn về đơn vị cơ bản do `MEDICINE_RULES` ấn định.
- **Ranh giới với [`07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md):** `PURCHASE_RULES` chịu trách nhiệm thu thập Số lô và HSD tại cửa ngõ tiếp nhận; sau khi nhập kho, vòng đời và trạng thái của lô thuốc do `BATCH_EXPIRY_RULES` kiểm soát.
- **Ranh giới với [`08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md):** `PURCHASE_RULES` chỉ kích hoạt sự kiện tăng tồn kho loại `NHAP_KHO`; toàn bộ các công thức tính khả dụng, giữ chỗ và thuật toán khóa dữ liệu tuân thủ tuyệt đối các nguyên tắc của `INVENTORY_RULES`.
- **Ranh giới với [`12_RETURN_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/12_RETURN_RULES.md):** Việc từ chối nhận hàng ngay tại thời điểm giao hàng (`TU_CHOI` trên phiếu nhập) thuộc phạm vi của `PURCHASE_RULES`. Việc xuất trả lại hàng hóa đã nằm trong kho sau đó thuộc phạm vi của `RETURN_RULES`.
- **Ranh giới với [`14_PAYMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/14_PAYMENT_RULES.md):** `PURCHASE_RULES` chỉ tính toán giá trị chứng từ nhập kho; việc chi trả tiền, phân kỳ thanh toán, xử lý chiết khấu thanh toán sớm hoặc đối soát công nợ thuộc về `PAYMENT_RULES`.

---

## 14. MA TRẬN TRUY VẾT YÊU CẦU NGHIỆP VỤ (REQUIREMENTS TRACEABILITY MATRIX - RTM)

| Mã Business Rule | Yêu cầu Nghiệp vụ (BRD) | Yêu cầu Chức năng (FRS) | User Story liên quan | Quyền Hạn (RBAC) | Thực thể Dữ liệu / Mã nguồn Căn cứ | Trạng thái Nghiệp vụ |
| :---: | :---: | :---: | :---: | :---: | :--- | :---: |
| `BR-PUR-001` | `BRQ-008` | `FR-PUR-01` | `US-PUR-01` | `PERM-PUR-01` | `suppliers`, `SupplierDAO.java` | 🟢 `VERIFIED` |
| `BR-PUR-002` | `BRQ-008` | `FR-PUR-01` | `US-PUR-01` | `PERM-PUR-02` | `supplier_products`, `PurchaseOrderDAO.java` | 🟢 `VERIFIED` |
| `BR-PUR-003` | `BRQ-007`, `BRQ-008` | `FR-PUR-01` | `US-PUR-01` | `PERM-PUR-01` | `suppliers`, `db_vi_full.sql:1000` | 🟢 `VERIFIED` |
| `BR-PUR-004` | `BRQ-009` | `FR-PUR-01` | `US-PUR-02` | `PERM-PUR-03` | `purchase_orders`, `PurchaseOrderServlet.java` | 🟢 `VERIFIED` |
| `BR-PUR-005` | `BRQ-009` | `FR-PUR-01` | `US-PUR-01` | `PERM-PUR-02` | `purchase_order_items`, `PurchaseOrderDAO.java`| 🟢 `VERIFIED` |
| `BR-PUR-006` | `BRQ-009` | `FR-PUR-01` | `US-PUR-01`, `02` | `PERM-PUR-01` | `purchase_orders.status`, `PurchaseOrderDAO.java`| 🟢 `VERIFIED` |
| `BR-PUR-007` | `BRQ-009` | `FR-PUR-01` | `US-PUR-02` | `PERM-PUR-03` | `purchase_orders`, `PurchaseOrderDAO.allItemsUnreceived()`| 🟢 `VERIFIED` |
| `BR-PUR-008` | `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `goods_receipts`, `GoodsReceiptServlet.java` | 🟢 `VERIFIED` |
| `BR-PUR-009` | `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-05` | `goods_receipt_items`, `GoodsReceiptServlet.java`| 🟢 `VERIFIED` |
| `BR-PUR-010` | `BRQ-012` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-05` | `GoodsReceiptServlet.java:472`, `GoodsReceiptDAO.java:508`| 🟢 `VERIFIED` |
| `BR-PUR-011` | `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `goods_receipt_items.inspection_result`, `GoodsReceiptDAO.java`| 🟢 `VERIFIED` |
| `BR-PUR-012` | `BRQ-009`, `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `GoodsReceiptDAO.confirmReceipt():530` | 🟢 `VERIFIED` |
| `BR-PUR-013` | `BRQ-011`, `BRQ-014` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `GoodsReceiptDAO.confirmReceipt()`, `inventory_movements`| 🟢 `VERIFIED` |
| `BR-PUR-014` | `BRQ-011`, `BRQ-012` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-05` | `GoodsReceiptDAO.confirmReceipt():560`, `inventory_batches`| 🟢 `VERIFIED` |
| `BR-PUR-015` | `BRQ-009`, `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `purchase_orders.status`, `GoodsReceiptDAO.java` | 🟢 `VERIFIED` |
| `BR-PUR-016` | `BRQ-013` | `FR-PUR-02` | `US-REP-02` | `PERM-PUR-04` | `goods_receipt_items.cost_price`, `PosDAO.java:310` | 🟢 `VERIFIED` |
| `BR-PUR-017` | `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `goods_receipts.invoice_number`, `GoodsReceiptServlet.java`| 🟢 `VERIFIED` |
| `BR-PUR-018` | `BRQ-011` | `FR-PUR-02` | `US-PUR-03` | `PERM-PUR-04` | `GoodsReceiptDAO.updateDraft()`, `cancelDraft()` | 🟢 `VERIFIED` |
| `BR-PUR-019` | `BRQ-018`, `BRQ-019` | `FR-INV-04` | `US-INV-04` | `PERM-INV-05` | `InventoryAdjustmentDAO.java`, `12_RETURN_RULES.md`| 🟢 `VERIFIED` |
| `BR-PUR-020` | `BRQ-018` | `FR-SYS-05` | `US-PUR-03` | `PERM-PUR-04` | `inventory_movements`, `purchase_orders`, `goods_receipts`| 🟢 `VERIFIED` |

---

## 15. MÂU THUẪN, GIẢ ĐỊNH VÀ ĐIỂM CẦN XÁC NHẬN VỚI NHÀ THUỐC (ASSUMPTIONS & OPEN QUESTIONS)

| STT | Vấn đề / Điểm cần xác nhận | Tình trạng hiện tại trong Mã nguồn | Giả định Chuyên môn BA đề xuất | Quyết định Cần Chủ Cơ sở Chốt |
| :---: | :--- | :--- | :--- | :--- |
| **01** | **Ngưỡng chặn cứng Hạn dùng khi nhận hàng** | Mã nguồn hiện tại chỉ chặn cứng: $\text{expiry\_date} > \text{receipt\_date}$. Nếu thuốc còn hạn 1 ngày vẫn được chấp nhận ở cấp DB. | Đề xuất cảnh báo mạnh khi hạn dùng còn lại $< 180\text{ ngày}$ (6 tháng) theo chuẩn quản trị kho GPP thông thường. | Cần xác nhận: Nhà thuốc có muốn chặn cứng (không cho bấm nhận) đối với thuốc có HSD $< 180$ ngày hay chỉ hiển thị cảnh báo để Dược sĩ linh hoạt quyết định? |
| **02** | **Xử lý Đơn đặt hàng PO nhận thiếu lâu ngày** | Mã nguồn chỉ chuyển `DA_NHAN_DU` khi đã nhận đủ 100%. Nếu nhà cung cấp báo hết hàng và không giao tiếp phần còn thiếu, đơn PO sẽ vĩnh viễn ở trạng thái `DA_NHAN_MOT_PHAN`. | Đề xuất bổ sung nút "Đóng đơn mua" (Force Close PO) dành riêng cho Chủ nhà thuốc để kết thúc đơn hàng khi NCC không còn khả năng cung ứng. | Cần xác nhận: Có bổ sung trạng thái `DONG_DON` (Closed) cho PO nhận thiếu không thể giao tiếp không? |
| **03** | **Nhập hàng trực tiếp không qua PO (Direct Receipt)** | Bảng cơ sở dữ liệu cho phép `purchase_order_id` mang giá trị `NULL`, nhưng mã nguồn servlet và DAO hiện tại chặn cứng: phiếu nhập bắt buộc phải có PO (`nopo` error). | Phạm vi v1.0 tuân thủ mã nguồn: 100% phiếu nhập phải gắn liền với đơn PO đã được duyệt để Chủ nhà thuốc kiểm soát ngân sách. | Cần xác nhận: Nhà thuốc có trường hợp nhập hàng gấp tại chợ thuốc hoặc mua lẻ không lập PO trước hay không? |
| **04** | **Phân bổ chiết khấu tổng đơn PO vào đơn giá lô** | Mã nguồn hiện tại ghi nhận đơn giá `cost_price` trực tiếp trên từng dòng, chưa có trường chiết khấu phần trăm toàn đơn mua. | Giả định Dược sĩ tự phân bổ chiết khấu tổng vào đơn giá dòng trước khi nhập số liệu vào hệ thống. | Cần xác nhận: Trong tương lai có cần bổ sung trường `% Chiết khấu toàn đơn PO` để hệ thống tự phân bổ vào giá vốn không? |

---

## 16. LỊCH SỬ THAY ĐỔI TÀI LIỆU (REVISION HISTORY)

| Phiên bản | Ngày cập nhật | Người thực hiện | Nội dung thay đổi chi tiết |
| :---: | :---: | :---: | :--- |
| **v1.0** | 31/10/2026 | Senior Business Analyst & Domain Analyst (Group 3) | **Khởi tạo tài liệu quy tắc nghiệp vụ mua hàng và nhập kho chuẩn hóa (`09_PURCHASE_RULES.md`)**:<br>- Định nghĩa 20 Business Rules chi tiết (`BR-PUR-001` $\rightarrow$ `BR-PUR-020`) bao quát 6 nhóm nghiệp vụ cốt lõi.<br>- Phân biệt rành mạch 4 loại chứng từ: Đơn PO, Phiếu giao hàng, Phiếu nhập kho GR và Hóa đơn công nợ.<br>- Đặc tả chi tiết sơ đồ vòng đời và ma trận chuyển trạng thái cho Đơn đặt hàng mua PO (5 trạng thái) và Phiếu nhập kho (4 trạng thái).<br>- Xác lập ma trận 10 sự kiện tác động đến kho vật lý, tồn khả dụng, quỹ tiền mặt và công nợ nhà cung cấp.<br>- Thiết lập công thức tài chính và ví dụ thực tế về tiếp nhận nhiều lô, giao thiếu và xử lý từ chối hàng lỗi.<br>- Xây dựng 20 kịch bản kiểm chứng nghiệp vụ chi tiết (`TC-PUR-01` $\rightarrow$ `TC-PUR-20`) và ma trận truy vết RTM đầy đủ. |

