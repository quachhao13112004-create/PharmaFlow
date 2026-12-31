# QUY TẮC NGHIỆP VỤ BÁN LẺ TẠI QUẦY POS (POS COUNTER SALES BUSINESS RULES)
## DỰ ÁN: PHARMAFLOW – HỆ THỐNG QUẢN LÝ NHÀ THUỐC TƯ NHÂN (PHARMA FLOW MANAGEMENT SYSTEM)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-SAL-010` (Tên file chuẩn: `10_SALES_RULES.md`) |
| **Tên tài liệu** | Quy tắc Nghiệp vụ Bán lẻ Dược phẩm tại Quầy POS (Point-of-Sale Business Rules Specification) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân (`FA26_ISP392_IS2005_G3`) |
| **Cấp độ tài liệu** | Cấp 3 (Domain Business Rules per [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)) |
| **Phiên bản** | v1.0 — Baseline Release |
| **Trạng thái** | `DRAFT — PENDING CONFIRMATION BY PHARMACY SPONSOR` |
| **Tác giả** | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) |
| **Người phê duyệt** | Giảng viên hướng dẫn môn học ISP392 & Chủ cơ sở nhà thuốc tư nhân bảo trợ (Chưa phê duyệt) |
| **Ngày cập nhật** | 02/11/2026 |
| **Tài liệu căn cứ & đối chiếu trực tiếp** | - Bộ quy tắc dự án: [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md), [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md), [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md), [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md), [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md)<br>- Kế hoạch & Phạm vi: [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md), [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md), [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md)<br>- Yêu cầu nền tảng: [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-013` $\rightarrow$ `BRQ-017`, `BRQ-021` $\rightarrow$ `BRQ-025`), [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) (`FR-POS-01` $\rightarrow$ `FR-POS-05`), [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) (`PERM-POS-01` $\rightarrow$ `05`), [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md) (`US-POS-01` $\rightarrow$ `US-POS-05`)<br>- Quy tắc nghiệp vụ nền tảng: [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md), [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md), [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md), [`02_Requirement/09_PURCHASE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/09_PURCHASE_RULES.md)<br>- Mã nguồn thực tế: `PosServlet.java`, `PosDAO.java`, `InventoryDAO.java`, `pos/dashboard.jsp`, `pos/pos-detail.jsp`, `pos/pos-history.jsp`, `db_vi_full.sql` |

---

## 2. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu này quy định toàn bộ các quy tắc nghiệp vụ (Business Rules) điều phối hoạt động bán lẻ dược phẩm trực tiếp tại quầy thu ngân (Point of Sale - POS) của hệ thống PharmaFlow.

Tài liệu đóng vai trò là chuẩn mực nghiệp vụ bắt buộc nhằm:
1. **Bảo đảm an toàn dược lâm sàng và tuân thủ chuẩn GPP tại quầy:** Kiểm soát chặt chẽ điều kiện bán đối với từng phân loại thuốc (OTC, Thuốc kê đơn Rx, Thuốc kiểm soát đặc biệt/hạn chế); bắt buộc thẩm tra và lưu vết thông tin đơn thuốc hợp lệ trước khi xuất bán thuốc kê đơn (`KE_DON`).
2. **Thực thi tuyệt đối nguyên tắc xuất kho FEFO tự động:** Loại bỏ hoàn toàn thao tác chọn lô cảm tính của nhân viên quầy; bảo đảm hệ thống tự động phân bổ các lô thuốc còn hạn sử dụng gần nhất (`First Expired, First Out`), đồng thời chặn đứng nguy cơ bán thuốc hết hạn hoặc thuốc đang bị phong tỏa.
3. **Bảo vệ tính minh bạch tài chính và khóa giá bán niêm yết:** Ngăn chặn tình trạng nhân viên tự ý sửa đơn giá bán lẻ hoặc áp dụng chiết khấu tùy tiện tại quầy; bảo đảm tổng tiền thanh toán luôn được tính toán chuẩn xác từ đơn giá gốc trong cơ sở dữ liệu.
4. **Chống bán vượt tồn kho và chống ghi nhận trùng giao dịch:** Thiết lập cơ chế kiểm soát đồng thời khi nhiều quầy cùng bán một mặt hàng và cơ chế khóa mã thông báo đơn nhất (`Idempotency Token`) để ngăn chặn việc trừ kho hoặc thu tiền lặp lại khi mạng chập chờn hoặc nhân viên bấm thanh toán nhiều lần.
5. **Đồng bộ nhận thức giữa các vai trò phát triển dự án:** Cung cấp đặc tả rõ ràng, không mơ hồ cho Business Analyst, Lập trình viên và Kiểm thử viên về điều kiện đầu vào, luồng xử lý nguyên tử và kết quả đầu ra của giao dịch bán lẻ.

> [!NOTE]
> Tài liệu này chỉ đặc tả các quy tắc logic nghiệp vụ và kết quả bắt buộc của hệ thống. Tài liệu **không chứa** mã nguồn lập trình, câu lệnh SQL DDL, đặc tả REST API hay thiết kế giao diện chi tiết.

---

## 3. PHẠM VI ÁP DỤNG & NGOÀI PHẠM VI (SCOPE)

### 3.1. Phạm vi Áp dụng (In-Scope)
- **Giao dịch Bán lẻ Trực tiếp tại Quầy (`/pos`):** Toàn bộ quy trình từ khi nhân viên tìm kiếm thuốc, đưa thuốc vào giỏ hàng tạm thời tại quầy, kiểm tra đơn thuốc (nếu có), chọn phương thức thanh toán, đến khi hoàn tất hóa đơn và trừ tồn kho.
- **Kiểm soát Điều kiện Thuốc & Đơn vị Bán:** Xác thực trạng thái hoạt động của thuốc (`HOAT_DONG`), phân loại thuốc (`KHONG_KE_DON`, `KE_DON`, `HAN_CHE`) và bán theo đơn vị cơ bản niêm yết (`selling_unit`).
- **Xác thực Đơn thuốc Ngoại viện tại Quầy:** Thu thập và lưu vết thông tin Bác sĩ kê đơn (`prescriber`), Cơ sở khám chữa bệnh (`healthcare_facility`) và xác nhận kiểm tra của Dược sĩ đối với các giỏ hàng có chứa thuốc kê đơn (`KE_DON`).
- **Phân bổ Lô Tự động theo FEFO & Tách Lô:** Tự động lấy hàng từ các lô khả dụng (`ALLOCATABLE`) theo thứ tự hạn dùng tăng dần, tự động tách nhiều lô nếu một lô không đủ số lượng yêu cầu, và lưu vết chi tiết vào bảng `sale_item_batch_allocations`.
- **Quản lý Giá bán & Phương thức Thanh toán tại Quầy:** Áp dụng giá bán niêm yết cố định (`selling_price`), tính thành tiền từng dòng và tổng tiền hóa đơn; ghi nhận 3 phương thức thanh toán tại quầy: Tiền mặt (`TIEN_MAT`), Chuyển khoản (`CHUYEN_KHOAN`) và Thẻ (`THE`).
- **Tra cứu Lịch sử & Xem/In lại Hóa đơn Bán lẻ:** Xem chi tiết hóa đơn đã hoàn tất kèm bảng truy xuất số lô và hạn dùng tương ứng để in giao cho khách hàng.

### 3.2. Ngoài Phạm vi (Out-of-Scope)
- **Đặt hàng Trực tuyến & Giỏ hàng Thương mại Điện tử (E-Commerce):** Quy trình khách hàng tự đặt thuốc qua Website, giữ chỗ tồn kho 15 phút (`GIU_HANG_ONLINE`), thanh toán qua cổng VNPAY/SePay và giao hàng tận nơi thuộc phạm vi của tài liệu `11_ECOMMERCE_RULES.md`.
- **Bán hàng Công nợ (Bán chịu) tại Quầy:** Phiên bản v1.0 yêu cầu thanh toán dứt điểm 100% giá trị hóa đơn ngay tại thời điểm hoàn tất giao dịch bán lẻ. Không hỗ trợ ghi nợ cá nhân hoặc theo dõi công nợ phải thu khách lẻ.
- **Chương trình Khuyến mại Phức hợp, Voucher & Tích điểm Đổi quà:** Không áp dụng chiết khấu phần trăm theo dòng, mã giảm giá toàn hóa đơn, mua X tặng Y hoặc quy đổi điểm thưởng thành viên trong phiên bản v1.0.
- **Thanh toán Bảo hiểm Y tế (BHYT) & Đồng chi trả:** Không hỗ trợ kết nối cổng giám định BHYT hoặc tách tỷ lệ đồng chi trả bảo hiểm tại quầy.
- **Phát hành Hóa đơn Điện tử Khởi tạo từ Máy tính tiền (E-Invoice Tax API):** Hệ thống v1.0 cung cấp hóa đơn/biên lai bán lẻ nội bộ trên nền tảng Web (`receipts` / `pos-detail`), chưa tích hợp ký số trực tiếp lên Tổng cục Thuế.
- **Quy trình Đổi trả Hàng sau Bán lẻ:** Việc xử lý khách hàng mang thuốc quay lại đổi hoặc trả sau khi hóa đơn đã hoàn tất thuộc phạm vi của tài liệu `12_RETURN_RULES.md`.

---

## 4. NGUỒN ĐẦU VÀO VÀ ĐÁNH GIÁ TÀI LIỆU (SOURCE EVALUATION)

### 4.1. Bảng Đánh giá & Đối chiếu Nguồn Thực tế

| Đường dẫn tài liệu / Mã nguồn | Trạng thái đọc | Nội dung sử dụng chính | Đánh giá mức độ ưu tiên & Thẩm quyền |
| :--- | :---: | :--- | :--- |
| [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) $\rightarrow$ [`05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md) | ĐÃ ĐỌC | Quy tắc bất biến: Cấm bán thuốc hết hạn, cấm tồn kho âm, giao dịch ACID, phân quyền RBAC | Ưu tiên cao nhất về kỷ luật kiến trúc và chính sách dự án |
| [`01_Planning/01_PROJECT_OVERVIEW.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_PROJECT_OVERVIEW.md) $\rightarrow$ [`03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md) | ĐÃ ĐỌC | Phạm vi module Bán hàng tại quầy (`MOD-POS`), ranh giới với E-Commerce (`MOD-ECO`) | Căn cứ xác định phạm vi chức năng phiên bản đầu v1.0 |
| [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) | ĐÃ ĐỌC | Yêu cầu `BRQ-013` $\rightarrow$ `BRQ-017` (COGS, FEFO, Cấm bán hết hạn, Tồn 3 tầng) và `BRQ-021` $\rightarrow$ `BRQ-025` (POS, Khóa giá, Đơn thuốc Rx, Thanh toán, In lô/HSD) | Căn cứ nghiệp vụ cấp cao (BRD v2.0) |
| [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) | ĐÃ ĐỌC | `FR-POS-01` $\rightarrow$ `FR-POS-05`, Use Cases UC21 $\rightarrow$ UC24, UC28 | Đặc tả chức năng hệ thống |
| [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) | ĐÃ ĐỌC | Quyền `PERM-POS-01` $\rightarrow$ `PERM-POS-05` cho vai trò Nhân viên bán hàng | Căn cứ đối chiếu phân quyền truy cập |
| [`02_Requirement/05_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_USER_STORIES.md) | ĐÃ ĐỌC | `US-POS-01` $\rightarrow$ `US-POS-05` | Kỳ vọng người dùng và tiêu chí nghiệm thu |
| [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) | ĐÃ ĐỌC | Trạng thái thuốc `HOAT_DONG`, phân loại `KHONG_KE_DON` / `KE_DON` / `HAN_CHE`, đơn vị `selling_unit`, giá bán `selling_price` | Đầu vào nghiệp vụ trực tiếp về điều kiện danh mục thuốc |
| [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) | ĐÃ ĐỌC | Điều kiện lô `ALLOCATABLE`, thứ tự ưu tiên xuất FEFO (`expiry_date ASC, batch_id ASC`), tách nhiều lô | Đầu vào nghiệp vụ trực tiếp về lựa chọn và phân bổ lô |
| [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) | ĐÃ ĐỌC | Công thức Tồn khả dụng (`Saleable`), sự kiện giảm tồn `BAN_TAI_QUAY`, không chạm `reserved_quantity` | Đầu vào nghiệp vụ trực tiếp về tác động tồn kho |
| [`02_Requirement/09_PURCHASE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/09_PURCHASE_RULES.md) | ĐÃ ĐỌC | Nguồn hình thành lô hàng và giá vốn `cost_price`, độc lập giữa giá nhập và giá bán | Đối chiếu tính nhất quán giữa đầu vào và đầu ra |
| Mã nguồn `PosServlet.java` & `PosDAO.java` | ĐÃ ĐỌC | Giỏ hàng session, `posCheckoutToken`, khóa `lockProducts`, `lockAllocatableBatches`, kiểm tra Rx, `completeSale` | Căn cứ thực chứng từ hệ thống đang vận hành |
| Giao diện `pos/dashboard.jsp`, `pos/pos-detail.jsp`, `pos/pos-history.jsp` | ĐÃ ĐỌC | Luồng thao tác quầy, thông báo lỗi, biểu mẫu xác nhận Rx, chi tiết hóa đơn và bảng phân bổ lô | Đối chiếu trải nghiệm thực tế và thông tin chứng từ |
| Cấu trúc CSDL `db_vi_full.sql` | ĐÃ ĐỌC | Bảng `sale_transactions`, `sale_items`, `sale_item_batch_allocations`, `prescriptions`, `receipts`, `staff_profiles` | Căn cứ ràng buộc toàn vẹn dữ liệu |

---

## 5. THUẬT NGỮ NGHIỆP VỤ (TERMINOLOGY)

| Thuật ngữ | Tiếng Anh | Định nghĩa & Ý nghĩa trong phạm vi PharmaFlow |
| :--- | :--- | :--- |
| **Bán lẻ tại quầy (POS)** | *Point-of-Sale Counter Sale* | Giao dịch mua bán thuốc diễn ra trực tiếp tại quầy thu ngân của nhà thuốc, nơi khách hàng nhận thuốc và thanh toán ngay tại chỗ. |
| **Giỏ hàng tại quầy** | *POS Session Cart* | Danh sách các mặt hàng thuốc và số lượng dự kiến mua đang được nhân viên chọn tạm thời trong phiên làm việc trước khi bấm thanh toán. |
| **Thuốc không kê đơn (OTC)** | *Over-The-Counter (`KHONG_KE_DON`)* | Thuốc an toàn khi sử dụng theo hướng dẫn, được phép bán trực tiếp cho khách hàng mà không bắt buộc phải xuất trình đơn thuốc của bác sĩ. |
| **Thuốc kê đơn (Rx)** | *Prescription Medicine (`KE_DON`)* | Thuốc nếu sử dụng không đúng chỉ định có thể gây nguy hiểm tới tính mạng, sức khỏe; bắt buộc phải có đơn thuốc hợp lệ và được Dược sĩ kiểm duyệt trước khi bán. |
| **Thuốc hạn chế / Kiểm soát** | *Restricted Medicine (`HAN_CHE`)* | Danh mục thuốc thuộc diện quản lý đặc biệt hoặc hạn chế lưu hành; bị chặn không cho phép bán qua luồng POS thông thường. |
| **Tồn kho Khả dụng Bán** | *Saleable / Available Stock* | Tổng số lượng thuốc thực tế có thể xuất bán ngay, được tính bằng tổng $(\text{on\_hand\_quantity} - \text{reserved\_quantity})$ trên các lô đủ điều kiện phân bổ (`ALLOCATABLE`). |
| **Phân bổ Lô FEFO** | *FEFO Batch Allocation* | Cơ chế hệ thống tự động chọn và trừ số lượng từ các lô thuốc có ngày hết hạn sớm nhất trước (`expiry_date ASC, batch_id ASC`). |
| **Ghi nhận Đơn thuốc Ngoại viện** | *External Prescription Audit Record* | Bản ghi lưu vết việc nhân viên nhà thuốc đã kiểm tra bằng mắt thường một đơn thuốc giấy hợp lệ từ bệnh viện/phòng khám bên ngoài (gồm tên bác sĩ và cơ sở y tế). |
| **Mã chống gửi trùng** | *Checkout Idempotency Token* | Mã định danh duy nhất dùng một lần (`posCheckoutToken`) gắn với mỗi biểu mẫu thanh toán nhằm chặn việc tạo trùng đơn bán khi bấm đúp chuột hoặc tải lại trang. |
| **Hóa đơn / Biên lai Bán lẻ** | *POS Sale Receipt* | Chứng từ xác nhận giao dịch bán lẻ đã hoàn tất (`HOAN_TAT`), hiển thị chi tiết mặt hàng, đơn giá, thành tiền, phương thức thanh toán và danh sách số lô xuất kho. |

---

## 6. NGUYÊN TẮC NGHIỆP VỤ CHUNG (CORE PRINCIPLES)

1. **Nguyên tắc Bán hàng Không Cần Định danh Khách lẻ (Walk-in Anonymity):** Giao dịch bán lẻ tại quầy phục vụ khách vãng lai cần sự nhanh chóng; hệ thống không bắt buộc khách hàng phải đăng ký tài khoản hoặc khai báo thông tin cá nhân khi mua thuốc thông thường.
2. **Nguyên tắc Kiểm duyệt Đơn thuốc Bắt buộc (Mandatory Rx Gate):** Nếu trong giỏ hàng có mặt dù chỉ một sản phẩm thuộc nhóm Thuốc kê đơn (`KE_DON`), toàn bộ giao dịch đó bắt buộc phải đi qua bước xác nhận đơn thuốc (nhập Bác sĩ kê đơn, Cơ sở y tế và tích chọn cam kết đã kiểm tra đơn hợp lệ). Không được phép bỏ qua dưới bất kỳ hình thức nào.
3. **Nguyên tắc Cấm Bán Thuốc Hạn chế tại Quầy:** Mọi sản phẩm mang phân loại `HAN_CHE` đều bị khóa chức năng thêm vào giỏ hàng và bị chặn cứng tại tầng xử lý giao dịch để phòng ngừa rủi ro pháp lý.
4. **Nguyên tắc Khóa Giá Niêm Yết Tuyệt đối (Server-Authoritative Pricing):** Nhân viên bán hàng không có quyền sửa đổi đơn giá bán lẻ hoặc tự ý giảm giá trên màn hình POS. Mọi dữ liệu giá gửi từ trình duyệt đều bị bỏ qua; hệ thống luôn đọc lại đơn giá niêm yết (`selling_price`) trực tiếp từ cơ sở dữ liệu ngay trong giao dịch thanh toán.
5. **Nguyên tắc Tự động Hóa Chọn Lô theo FEFO (Zero Manual Batch Selection):** Để tuân thủ nghiêm ngặt tiêu chuẩn GPP và triệt tiêu sai sót con người, nhân viên không tự chọn lô thuốc trên phần mềm. Hệ thống tự động phân bổ lô theo nguyên tắc FEFO và thông báo rõ số lô, hạn dùng trên màn hình hóa đơn hoàn tất để nhân viên lấy đúng hộp thuốc trên kệ.
6. **Nguyên tắc Giỏ hàng Tạm không Giữ chỗ, Hoàn tất Bán mới Trừ Tồn:** Việc thêm thuốc vào giỏ hàng POS chỉ là thao tác nháp trong phiên làm việc, hoàn toàn không giữ chỗ (`reserved_quantity` không đổi) và không làm giảm tồn kho. Tồn kho chỉ bị trừ tại thời điểm bấm "Hoàn tất bán hàng" thành công trong một giao dịch nguyên tử duy nhất.
7. **Nguyên tắc Bất biến của Hóa đơn Hoàn tất:** Một khi giao dịch bán lẻ đã chuyển sang trạng thái Hoàn tất (`HOAN_TAT`), hóa đơn trở thành chứng từ kế toán và kiểm toán chỉ đọc (`Read-Only`). Nghiêm cấm việc sửa đổi mặt hàng, sửa số tiền hoặc xóa hóa đơn đã hoàn tất.

---

## 7. HỆ THỐNG QUY TẮC NGHIỆP VỤ CHI TIẾT (BUSINESS RULES)

### Nhóm 1: Điều kiện Thực hiện Giao dịch & Tư cách Nhân sự

#### `BR-SAL-001`: Phân quyền Thực hiện Bán hàng tại Quầy và Hồ sơ Nhân viên Hợp lệ
- **Phát biểu quy tắc:** Chức năng bán hàng tại quầy POS (`/pos`) chỉ cho phép thực hiện bởi người dùng đã đăng nhập với vai trò Nhân viên nhà thuốc (`NHAN_VIEN`) và tài khoản đó bắt buộc phải được liên kết với một Hồ sơ nhân viên (`staff_profiles`) hợp lệ trong hệ thống.
- **Điều kiện áp dụng:** Mọi thao tác truy cập màn hình POS, thêm giỏ hàng, thanh toán và tra cứu lịch sử bán tại quầy.
- **Hành vi bắt buộc:**
  - Hệ thống kiểm tra phiên đăng nhập (`session`) trên mọi yêu cầu gửi tới `/pos`. Nếu chưa đăng nhập hoặc vai trò không phải `NHAN_VIEN`, hệ thống từ chối truy cập và chuyển hướng về trang đăng nhập.
  - Khi thực hiện thanh toán (`completeSale`), hệ thống tra cứu mã hồ sơ nhân viên (`staff_id`) từ bảng `staff_profiles` thông qua `user_id`.
  - Nếu tài khoản chưa được khởi tạo hồ sơ nhân viên (`staffId == null`), giao dịch bị hủy bỏ ngay lập tức với mã lỗi `STAFF_PROFILE_MISSING` và thông báo: *"Tài khoản của bạn chưa có hồ sơ nhân viên — yêu cầu quản trị viên liên kết trước khi bán hàng."*
- **Tác động tồn kho & số tiền:** Không tác động khi kiểm tra thất bại.
- **Ngoại lệ:** Không có ngoại lệ. Hệ thống không bao giờ tự tạo giả hồ sơ nhân viên để cho phép bán hàng.
- **Vai trò liên quan:** `NHAN_VIEN` (Thực hiện), `CHU_QUAN_QUAN_TRI` (Quản lý hồ sơ nhân viên).
- **Nguồn:** [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) (`PERM-POS-01` $\rightarrow$ `05`); `PosServlet.requireStaff()`, `PosDAO.resolveStaffId()`, `db_vi_full.sql:841`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED` *(Xem thêm điểm cần xác nhận số 01 tại Mục 15 về quyền bán hàng của Chủ nhà thuốc)*.
- **Tình huống kiểm chứng:** `TC-SAL-18`.

#### `BR-SAL-002`: Giao dịch Khách lẻ Vãng lai Không Bắt buộc Định danh Khách hàng
- **Phát biểu quy tắc:** Giao dịch bán lẻ tại quầy POS phục vụ trực tiếp khách hàng mua lẻ vãng lai mà không bắt buộc phải chọn hoặc tạo hồ sơ khách hàng (`customer_id`) trước khi thanh toán.
- **Điều kiện áp dụng:** Toàn bộ các giao dịch bán hàng tại quầy POS.
- **Hành vi bắt buộc:**
  - Hệ thống cho phép lập giỏ hàng và hoàn tất thanh toán ngay lập tức mà không yêu cầu nhập họ tên, số điện thoại hay địa chỉ của người mua.
  - Bản ghi giao dịch bán lẻ (`sale_transactions`) chỉ yêu cầu định danh nhân viên thu ngân (`staff_id`), thời điểm bán (`sale_datetime`), phương thức thanh toán (`payment_method`) và mã đơn thuốc (`prescription_id` nếu có thuốc kê đơn).
- **Tác động tồn kho & số tiền:** Rút ngắn thời gian xử lý tại quầy xuống dưới 30 giây cho mỗi lượt khách vãng lai.
- **Ngoại lệ:** Đối với đơn hàng có thuốc kê đơn (`KE_DON`), hệ thống bắt buộc ghi nhận thông tin Bác sĩ kê đơn và Cơ sở y tế theo quy định tại `BR-SAL-006`.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-021`); `PosDAO.insertSale()`, `db_vi_full.sql:839`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-01`.

---

### Nhóm 2: Điều kiện Thuốc, Đơn vị Tính và Số lượng Được Phép Bán

#### `BR-SAL-003`: Điều kiện Trạng thái Hoạt động và Phân loại Thuốc Được Phép Bán tại Quầy
- **Phát biểu quy tắc:** Chỉ các sản phẩm thuốc đang ở trạng thái Đang hoạt động (`status = 'HOAT_DONG'`) và thuộc phân loại Thuốc không kê đơn (`KHONG_KE_DON`) hoặc Thuốc kê đơn (`KE_DON`) mới được phép bán tại quầy POS. Thuốc ngừng kinh doanh (`NGUNG_HOAT_DONG`) và Thuốc hạn chế (`HAN_CHE`) bị cấm xuất bán tuyệt đối.
- **Điều kiện áp dụng:** Khi tìm kiếm sản phẩm, khi thêm sản phẩm vào giỏ hàng (`action=add`) và khi xác nhận thanh toán (`action=checkout`).
- **Hành vi bắt buộc:**
  - **Tìm kiếm sản phẩm tại POS:** Chỉ truy vấn các sản phẩm có `status = 'HOAT_DONG'` theo Tên thuốc, Mã SKU hoặc Mã vạch (`barcode`). Cờ cho phép bán trực tuyến (`online_sale_allowed`) bị bỏ qua tại quầy POS (tức thuốc có `online_sale_allowed = 0` như thuốc kê đơn vẫn được phép tìm và bán tại quầy).
  - **Chặn thuốc ngừng hoạt động:** Nếu một sản phẩm bị Quản trị viên chuyển sang `NGUNG_HOAT_DONG` ngay trong lúc đang nằm trong giỏ hàng của nhân viên, bước thanh toán sẽ kiểm tra lại và chặn đứng giao dịch với mã lỗi `PRODUCT_INACTIVE`.
  - **Chặn thuốc hạn chế (`HAN_CHE`):** Trên màn hình tìm kiếm, sản phẩm `HAN_CHE` hiển thị nhãn *"Không bán được"* và không có nút Thêm vào giỏ. Nếu gửi yêu cầu thêm vào giỏ hoặc thanh toán giỏ hàng chứa sản phẩm `HAN_CHE`, hệ thống từ chối ngay với mã lỗi `RESTRICTED_NOT_ALLOWED`.
- **Tác động tồn kho & số tiền:** Không tác động khi bị chặn.
- **Ngoại lệ:** Không có cơ chế ghi đè (override) để bán thuốc `HAN_CHE` hoặc `NGUNG_HOAT_DONG` trong phiên bản v1.0.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) (`BR-MED-007`, `BR-MED-011`, `BR-MED-012`); `PosDAO.findProductsForPos()`, `PosServlet.handleAdd()`, `PosDAO.completeSale()`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-04`.

#### `BR-SAL-004`: Quy chuẩn Đơn vị Bán lẻ Cơ bản và Ràng buộc Số lượng Nguyên Dương
- **Phát biểu quy tắc:** Mọi giao dịch bán hàng tại quầy đều được ghi nhận, tính giá và trừ tồn kho theo duy nhất Đơn vị bán lẻ cơ bản (`selling_unit`) đã khai báo trong danh mục thuốc. Số lượng bán của mỗi dòng sản phẩm bắt buộc phải là số nguyên dương ($\ge 1$).
- **Điều kiện áp dụng:** Thao tác thêm sản phẩm vào giỏ, cập nhật số lượng giỏ hàng và hoàn tất thanh toán.
- **Hành vi bắt buộc:**
  - Hệ thống không cho phép nhập số lượng thập phân (như $0.5$ hộp, $1.5$ vỉ) hoặc số âm.
  - Khi thêm một sản phẩm (`action=add`), nếu số lượng truyền lên không hợp lệ hoặc $\le 0$, hệ thống mặc định chuẩn hóa về $1$ hoặc từ chối thao tác.
  - Khi cập nhật số lượng dòng hàng trong giỏ (`action=update-qty`), nếu người dùng nhập số lượng $\le 0$, hệ thống tự động xóa bỏ dòng sản phẩm đó khỏi giỏ hàng (`removed`).
  - Trong trường hợp nhà thuốc có nhu cầu bán theo đơn vị quy đổi khác (như bán lẻ từng viên/vỉ từ hộp), việc quy đổi bắt buộc phải được chuẩn hóa về đơn vị quản lý tồn kho cơ bản trước khi ghi nhận giao dịch *(Xem thêm tình huống kiểm chứng `TC-SAL-02` và điểm cần xác nhận tại Mục 15)*.
- **Tác động tồn kho & số tiền:** Số lượng trừ tồn kho luôn bằng đúng số nguyên dương được ghi trên dòng hóa đơn (`sale_items.quantity`).
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) (`BR-MED-009`), [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-002`); `PosServlet.handleAdd()`, `PosServlet.handleUpdateQty()`, `db_vi_full.sql:817`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-02`.

#### `BR-SAL-005`: Quy tắc Gộp Dòng Sản phẩm Trùng lặp trong Giỏ hàng POS
- **Phát biểu quy tắc:** Trong một giỏ hàng tại quầy, mỗi sản phẩm thuốc (`product_id`) chỉ xuất hiện trên một dòng hàng duy nhất. Nếu nhân viên quét mã vạch hoặc bấm thêm nhiều lần cùng một sản phẩm, hệ thống tự động cộng dồn số lượng vào dòng hàng hiện có.
- **Điều kiện áp dụng:** Thao tác thêm sản phẩm vào giỏ hàng POS (`action=add`).
- **Hành vi bắt buộc:**
  - Hệ thống kiểm tra sự tồn tại của `product_id` trong giỏ hàng hiện tại:
    $$\text{newQty} = \text{currentCartQty} + \text{addedQty}$$
  - Trước khi cập nhật `newQty`, hệ thống kiểm tra tổng số lượng sau cộng dồn không được vượt quá Tồn kho khả dụng (`saleable`). Nếu vượt quá, hệ thống giữ nguyên số lượng cũ trong giỏ và thông báo lỗi `INSUFFICIENT_STOCK` kèm mức tối đa có thể bán.
  - Khi sản phẩm đó cần được xuất từ nhiều lô khác nhau (do một lô không đủ số lượng `newQty`), trên hóa đơn bán hàng vẫn hiển thị một dòng sản phẩm (`sale_items`) nhưng được liên kết tới nhiều bản ghi phân bổ lô (`sale_item_batch_allocations`).
- **Tác động tồn kho & số tiền:** Chưa tác động tồn kho khi gộp dòng trong giỏ hàng.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** `PosServlet.handleAdd():247-269`, `PosDAO.completeSale():415-429`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-03`.

---

### Nhóm 3: Kiểm tra Đơn thuốc Bắt buộc đối với Thuốc Kê đơn (Rx Verification)

#### `BR-SAL-006`: Bắt buộc Thẩm tra và Lưu vết Đơn thuốc khi Bán Thuốc Kê đơn (`KE_DON`)
- **Phát biểu quy tắc:** Khi giỏ hàng tại quầy có chứa ít nhất một sản phẩm thuộc nhóm Thuốc kê đơn (`product_type = 'KE_DON'`), nhân viên bán hàng bắt buộc phải kiểm tra đơn thuốc giấy hợp lệ của khách hàng, nhập đầy đủ thông tin **Bác sĩ kê đơn**, **Cơ sở y tế** và tích chọn ô **Xác nhận đã kiểm tra đơn thuốc hợp lệ** trước khi hoàn tất giao dịch.
- **Điều kiện áp dụng:** Mọi giao dịch thanh toán POS có ít nhất một mặt hàng mang phân loại `KE_DON` (bao gồm cả giỏ hàng chỉ có thuốc `KE_DON` hoặc giỏ hàng hỗn hợp vừa có `KE_DON` vừa có `KHONG_KE_DON`).
- **Hành vi bắt buộc:**
  - Ngay khi trong giỏ hàng xuất hiện thuốc `KE_DON` (`cartHasRx = true`), giao diện thanh toán tự động hiển thị khung bắt buộc **"Kiểm tra Đơn thuốc"**.
  - Tại thời điểm xử lý thanh toán (`completeSale`), máy chủ kiểm tra nghiêm ngặt 3 điều kiện:
    1. Trường **Bác sĩ kê đơn (`prescriber`)**: Bắt buộc không được rỗng sau khi cắt khoảng trắng, độ dài tối đa $200$ ký tự. Nếu vi phạm, trả về lỗi `PRESCRIPTION_DETAILS_REQUIRED`.
    2. Trường **Cơ sở y tế (`healthcareFacility`)**: Bắt buộc không được rỗng sau khi cắt khoảng trắng, độ dài tối đa $200$ ký tự. Nếu vi phạm, trả về lỗi `PRESCRIPTION_DETAILS_REQUIRED`.
    3. Cờ **Xác nhận kiểm tra (`prescriptionChecked`)**: Bắt buộc phải được đánh dấu (`true`). Nếu chưa đánh dấu, trả về lỗi `PRESCRIPTION_CONFIRMATION_REQUIRED`.
  - Khi và chỉ khi cả kiểm tra đơn thuốc và phân bổ tồn kho đều thành công, hệ thống tạo một bản ghi kiểm toán vào bảng `prescriptions` (lưu `healthcare_facility`, `prescriber`, `validated_by = user_id`, `validated_at = CURRENT_TIMESTAMP`) và gắn khóa ngoại `prescription_id` vào bản ghi `sale_transactions`.
  - Đối với giỏ hàng chỉ chứa thuốc không kê đơn (`KHONG_KE_DON`), hệ thống không yêu cầu nhập thông tin đơn thuốc và trường `prescription_id` trên giao dịch bán được để trống (`NULL`).
- **Tác động tồn kho & số tiền:** Nếu thiếu thông tin xác nhận đơn thuốc, toàn bộ giao dịch bị từ chối, không trừ tồn kho và không ghi nhận doanh thu.
- **Ngoại lệ:** Không cho phép bất kỳ quyền ngoại lệ nào bỏ qua bước kiểm tra đơn thuốc đối với mặt hàng `KE_DON`.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-004`, `BRQ-023`); `PosDAO.completeSale():324-350, 395-405`, `pos/dashboard.jsp:214-235`, `db_vi_full.sql:563`.
- **Tham chiếu:** `FR-POS-03`, `US-POS-03`, `PERM-POS-03`, `BR-MED-011`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-06`.

---

### Nhóm 4: Kiểm tra Tồn kho và Phân bổ Lô Xuất theo Nguyên tắc FEFO

#### `BR-SAL-007`: Kiểm tra Tồn kho Khả dụng (`Saleable`) và Chặn Bán Vượt Tồn
- **Phát biểu quy tắc:** Số lượng tối đa được phép bán của một sản phẩm tại quầy POS không bao giờ được vượt quá **Tồn kho Khả dụng (`Saleable / Available Stock`)** tại thời điểm giao dịch. Hệ thống tuyệt đối không lấy phần tồn kho đang được giữ chỗ cho đơn hàng trực tuyến (`reserved_quantity`) và không lấy các lô đã hết hạn hoặc bị khóa để bán tại quầy.
- **Điều kiện áp dụng:** Khi hiển thị kết quả tìm kiếm, khi thêm/sửa số lượng giỏ hàng và khi khóa dữ liệu thực hiện thanh toán.
- **Hành vi bắt buộc:**
  - Tồn kho khả dụng bán tại quầy của sản phẩm $P$ được xác định bởi công thức kế thừa từ [`08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md):
    $$\text{Saleable}(P) = \sum_{b \in \text{Allocatable}(P)} (b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity})$$
    Trong đó lô $b$ thuộc tập khả dụng $\text{Allocatable}(P)$ khi thỏa mãn đồng thời:
    - $b.\text{status} \in \{\text{'CO\_SAN'}, \text{'SAP\_HET\_HAN'}\}$
    - $b.\text{expiry\_date} > \text{CURRENT\_DATE}()$
    - $(b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity}) > 0$
  - Nếu một lô thuốc chuyển sang hết hạn ($\text{expiry\_date} \le \text{CURRENT\_DATE}()$) hoặc bị Quản trị viên khóa (`BI_KHOA`) trong lúc nhân viên đang lập giỏ hàng, lô đó tự động bị loại khỏi $\text{Allocatable}(P)$ ngay tại bước thanh toán.
  - Nếu tổng số lượng yêu cầu mua lớn hơn $\text{Saleable}(P)$, giao dịch thanh toán bị hủy bỏ hoàn toàn (`ROLLBACK`) với mã lỗi `INSUFFICIENT_STOCK`, kèm thông báo tên thuốc và số lượng đang thiếu.
- **Tác động tồn kho & số tiền:** Bảo đảm tồn kho khả dụng và tồn kho vật lý không bao giờ bị âm.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) (`BR-BE-005`, `BR-BE-006`), [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-003`, `BR-INV-013`); `InventoryDAO.ALLOCATABLE`, `PosDAO.lockAllocatableBatches()`.
- **Tham chiếu:** `FR-POS-02`, `FR-INV-01`, `US-POS-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-05`, `TC-SAL-07`.

#### `BR-SAL-008`: Tự động Phân bổ Lô Xuất theo FEFO và Tách Nhiều Lô (Multi-Batch Split)
- **Phát biểu quy tắc:** Khi xác nhận bán hàng tại quầy, hệ thống tự động lựa chọn và phân bổ số lượng xuất từ các lô khả dụng theo nguyên tắc **FEFO (First Expired, First Out — Hết hạn sớm nhất xuất trước)**. Nếu lô có hạn dùng gần nhất không đủ số lượng đáp ứng cho dòng hàng, hệ thống tự động lấy toàn bộ lượng khả dụng của lô đó và tiếp tục lấy phần còn thiếu từ các lô kế tiếp cho đến khi đủ số lượng.
- **Điều kiện áp dụng:** Bước phân bổ lô trong giao dịch thanh toán tại quầy (`completeSale`).
- **Hành vi bắt buộc:**
  - Thứ tự ưu tiên duyệt lô cố định tuyệt đối theo quy định tại [`07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) (`BR-BE-010`, `BR-BE-011`):
    1. Ưu tiên 1: Ngày hết hạn sớm hơn trước (`expiry_date ASC`).
    2. Ưu tiên 2 (Tie-breaker khi trùng ngày hết hạn): Lô được nhập vào hệ thống trước (`batch_id ASC`).
  - Với mỗi lô $b$ trong danh sách đã sắp xếp, lượng lấy ra được tính bằng:
    $$\text{take} = \min(\text{free}_b, \text{remaining})$$
    với $\text{free}_b = b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity}$.
  - Mỗi phần số lượng $\text{take} > 0$ lấy từ lô $b$ cho dòng hàng $i$ được ghi nhận thành một bản ghi riêng biệt trong bảng `sale_item_batch_allocations` (`sale_item_id`, `batch_id`, `quantity = take`).
  - Nhân viên bán hàng không được phép can thiệp chọn lô thủ công hoặc đảo thứ tự FEFO trên màn hình POS.
- **Tác động tồn kho & số tiền:** Giảm tồn kho chính xác trên từng lô được phân bổ; đơn giá bán cho khách hàng trên dòng hóa đơn vẫn giữ nguyên thống nhất bất kể dòng hàng được tách từ bao nhiêu lô có giá nhập khác nhau.
- **Ngoại lệ:** Trường hợp hộp thuốc thực tế thuộc lô FEFO trên kệ bị rách hỏng không thể giao cho khách, Quản trị viên phải thực hiện Khóa lô (`BI_KHOA`) hoặc Điều chỉnh giảm kho cho lô đó trước, sau đó hệ thống POS sẽ tự động nhảy sang lô kế tiếp.
- **Vai trò liên quan:** Hệ thống tự động thực thi; `NHAN_VIEN` lấy thuốc theo chỉ dẫn lô trên hóa đơn.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-014`), [`02_Requirement/07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) (`BR-BE-010`, `BR-BE-012`); `PosDAO.completeSale():352-393, 426-428`.
- **Tham chiếu:** `FR-POS-02`, `US-POS-02`, `PERM-POS-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-03`.

---

### Nhóm 5: Giá Bán, Chiết khấu, Thuế và Công thức Tính Tiền Hóa đơn

#### `BR-SAL-009`: Khóa Giá Bán Niêm Yết và Chốt Giá trực tiếp từ Cơ sở Dữ liệu
- **Phát biểu quy tắc:** Đơn giá bán áp dụng cho mọi mặt hàng tại quầy POS bắt buộc là **Giá bán lẻ niêm yết (`products.selling_price`)** hiện hành trong cơ sở dữ liệu tại thời điểm xác nhận thanh toán. Nhân viên bán hàng không có quyền chỉnh sửa đơn giá, không có quyền nhập giá bằng tay và hệ thống bỏ qua hoàn toàn mọi giá trị đơn giá gửi lên từ phía trình duyệt.
- **Điều kiện áp dụng:** Toàn bộ các giao dịch bán hàng tại quầy POS.
- **Hành vi bắt buộc:**
  - Khi thêm thuốc vào giỏ hàng, hệ thống hiển thị đơn giá tạm tính theo `selling_price` hiện tại để nhân viên báo giá cho khách.
  - Khi bấm "Hoàn tất bán hàng", trong giao dịch cơ sở dữ liệu, hệ thống khóa bản ghi sản phẩm (`lockProducts`) và đọc lại giá trị `selling_price` mới nhất từ bảng `products` để gán vào `sale_items.unit_price`.
  - Nếu Chủ nhà thuốc cập nhật thay đổi giá bán của thuốc trong lúc nhân viên đang để thuốc trong giỏ nháp, hóa đơn khi chốt thanh toán sẽ áp dụng mức giá mới nhất vừa được Chủ nhà thuốc cập nhật.
  - Phiên bản v1.0 không áp dụng chiết khấu dòng hàng, chiết khấu tổng đơn hoặc phụ phí thuế tách rời tại quầy (giá niêm yết `selling_price` là giá thanh toán cuối cùng cho mỗi đơn vị sản phẩm).
- **Tác động tồn kho & số tiền:** Bảo đảm 100% doanh thu ghi nhận khớp tuyệt đối với bảng giá niêm yết của nhà thuốc, chống thất thoát do gian lận sửa giá tại quầy.
- **Ngoại lệ:** Không có ngoại lệ tại quầy POS. Mọi thay đổi giá bán phải do `CHU_QUAN_QUAN_TRI` thực hiện tại phân hệ Quản lý Danh mục Thuốc (`MOD-CAT`).
- **Vai trò liên quan:** `NHAN_VIEN` (Áp dụng giá cố định), `CHU_QUAN_QUAN_TRI` (Quản trị bảng giá).
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-022`), [`02_Requirement/06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md) (`BR-MED-010`); `PosDAO.completeSale():327-331`.
- **Tham chiếu:** `FR-POS-01`, `US-POS-01`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-09`, `TC-SAL-10`.

#### `BR-SAL-010`: Công thức Tính Thành tiền Dòng hàng và Tổng tiền Hóa đơn
- **Phát biểu quy tắc:** Thành tiền của từng dòng sản phẩm (`subtotal`) được tính bằng tích số giữa Số lượng bán và Đơn giá niêm yết. Tổng tiền phải thanh toán của hóa đơn (`total_amount`) bằng tổng số học của tất cả các thành tiền dòng hàng trong giao dịch đó.
- **Điều kiện áp dụng:** Tính toán số tiền hiển thị trên giỏ hàng và số tiền chốt lưu vào bảng `sale_items`, `sale_transactions`.
- **Hành vi bắt buộc:**
  - Thành tiền từng dòng hàng $i$:
    $$\text{subtotal}_i = \text{quantity}_i \times \text{unit\_price}_i$$
  - Tổng tiền hóa đơn (cũng chính là Tổng tiền khách phải thanh toán):
    $$\text{total\_amount} = \sum_{i=1}^{n} \text{subtotal}_i$$
  - Ràng buộc dữ liệu: $\text{unit\_price}_i \ge 0$, $\text{quantity}_i > 0$, $\text{subtotal}_i \ge 0$ và $\text{total\_amount} \ge 0$.
  - Đơn vị tiền tệ là Đồng Việt Nam (VND), lưu trữ chính xác định dạng thập phân chuẩn (`DECIMAL(15,2)`) và hiển thị nguyên đồng trên giao diện/hóa đơn, không phát sinh sai số làm tròn.
  - Độc lập giữa Giá bán và Giá vốn: Đơn giá bán `unit_price` dùng để tính doanh thu hóa đơn (`sale_items`), trong khi giá vốn hàng bán (COGS) phục vụ báo cáo lợi nhuận được đối chiếu từ giá nhập `cost_price` của từng lô xuất thực tế trong `sale_item_batch_allocations`.
- **Tác động tồn kho & số tiền:** Xác định chính xác số tiền cần thu của khách hàng và doanh thu bán lẻ của giao dịch.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** Hệ thống tự động tính toán.
- **Nguồn:** `PosDAO.completeSale():328-331, 417-421`, `db_vi_full.sql:804-855`.
- **Tham chiếu:** `FR-POS-01`, `FR-POS-04`, `US-POS-01`, `US-POS-04`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-01`, `TC-SAL-10`.

---

### Nhóm 6: Vòng đời Giao dịch, Trừ Tồn kho, Thanh toán và Xử lý Ngoại lệ

#### `BR-SAL-011`: Vòng đời Giao dịch Bán lẻ và Tính Nguyên tử khi Hoàn tất Hóa đơn
- **Phát biểu quy tắc:** Một giao dịch bán lẻ tại quầy đi qua giai đoạn Giỏ hàng tạm trong phiên (`Session Cart`), sau đó khi xác nhận thanh toán sẽ được khởi tạo trong cơ sở dữ liệu với trạng thái Chờ xử lý (`CHO_XU_LY`) và chuyển ngay sang trạng thái Hoàn tất (`HOAN_TAT`) sau khi toàn bộ các bước ghi nhận dòng hàng, phân bổ lô, trừ tồn kho và ghi nhật ký biến động kho đã thành công trọn vẹn trong cùng một giao dịch nguyên tử (Single Atomic Transaction).
- **Điều kiện áp dụng:** Toàn bộ vòng đời của một đơn bán lẻ tại quầy POS.
- **Hành vi bắt buộc:**
  - **Giai đoạn Giỏ hàng tạm (`Session Cart`):** Chỉ lưu trữ trong bộ nhớ phiên làm việc của nhân viên (`posCart`). Chưa sinh mã đơn bán (`sale_transaction_id`), chưa giữ chỗ hàng (`reserved_quantity` không đổi) và chưa trừ tồn kho.
  - **Giai đoạn Thực thi Thanh toán (`completeSale`):** Toàn bộ chuỗi thao tác dưới đây phải cùng thành công hoặc cùng hủy bỏ (`ROLLBACK`):
    1. Kiểm tra nhân viên, khóa dòng sản phẩm và kiểm tra điều kiện bán.
    2. Kiểm tra thông tin đơn thuốc (nếu có thuốc `KE_DON`).
    3. Khóa các lô khả dụng theo thứ tự FEFO và tính toán phân bổ.
    4. Tạo bản ghi `prescriptions` (nếu có thuốc `KE_DON`).
    5. Tạo bản ghi `sale_transactions` ở trạng thái `CHO_XU_LY`.
    6. Tạo các bản ghi `sale_items` và `sale_item_batch_allocations`.
    7. Trừ trực tiếp tồn kho vật lý (`on_hand_quantity`) và cập nhật trạng thái từng lô thuốc.
    8. Ghi nhật ký biến động kho `BAN_TAI_QUAY` vào bảng `inventory_movements`.
    9. Cập nhật trạng thái `sale_transactions` thành `HOAN_TAT` và chốt giao dịch (`COMMIT`).
  - Nếu xảy ra bất kỳ lỗi nào ở giữa chừng, toàn bộ dữ liệu cơ sở dữ liệu được hoàn tác sạch sẽ (không để lại đơn `CHO_XU_LY` mồ côi hay đơn thuốc `prescriptions` dư thừa), đồng thời **giữ nguyên giỏ hàng tạm** để nhân viên điều chỉnh và thực hiện lại.
  - Khi giao dịch `COMMIT` thành công, giỏ hàng tạm trong phiên lập tức được xóa sạch.
- **Tác động tồn kho & số tiền:** Đảm bảo không bao giờ tồn tại hóa đơn hoàn tất mà chưa trừ kho, hoặc đã trừ kho mà không có hóa đơn.
- **Ngoại lệ:** Các trạng thái `THAT_BAI` và `DA_HUY` được định nghĩa trong cấu trúc bảng `sale_transactions` để dự phòng mở rộng, nhưng trong luồng nguyên tử hiện hành, giao dịch lỗi được `ROLLBACK` hoàn toàn trước khi commit.
- **Vai trò liên quan:** `NHAN_VIEN`, Hệ thống tự động.
- **Nguồn:** [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-004`, `BR-INV-011`); `PosDAO.completeSale():260-457`, `PosServlet.handleCheckout():350-367`.
- **Tham chiếu:** `FR-POS-01`, `FR-POS-02`, `US-POS-01`, `US-POS-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-01`, `TC-SAL-12`.

#### `BR-SAL-012`: Quy tắc Trừ Tồn kho Trực tiếp (`BAN_TAI_QUAY`) và Cập nhật Trạng thái Lô
- **Phát biểu quy tắc:** Khi giao dịch bán lẻ tại quầy hoàn tất, hệ thống trừ trực tiếp số lượng bán vào **Tồn kho Vật lý (`on_hand_quantity`)** của các lô được phân bổ, giữ nguyên **Tồn kho Giữ chỗ (`reserved_quantity`)**, tự động cập nhật lại trạng thái lô thuốc và ghi nhận một bản ghi biến động kho loại `BAN_TAI_QUAY` cho mỗi lô bị tác động.
- **Điều kiện áp dụng:** Bước cập nhật kho trong giao dịch `completeSale`.
- **Hành vi bắt buộc:**
  - Với mỗi lô $b$ có tổng lượng xuất trong hóa đơn là $\text{plannedOut}_b > 0$:
    $$\text{on\_hand\_after} = \text{on\_hand\_before} - \text{plannedOut}_b$$
    $$\text{reserved\_after} = \text{reserved\_before} \quad (\text{thay đổi} = 0)$$
    $$\text{saleable\_after} = \text{saleable\_before} - \text{plannedOut}_b$$
  - Cập nhật trạng thái lô (`inventory_batches.status`):
    - Nếu $\text{on\_hand\_after} \le 0$: Chuyển trạng thái lô thành **Hết hàng (`HET_HANG`)**.
    - Nếu $\text{on\_hand\_after} > 0$: Đánh giá lại trạng thái theo hạn dùng (`CO_SAN` nếu còn $> 90$ ngày, `SAP_HET_HAN` nếu còn $\le 90$ ngày).
  - Ghi nhận đúng một dòng vào bảng `inventory_movements` cho mỗi lô bị trừ với:
    - `movement_type = 'BAN_TAI_QUAY'`
    - `on_hand_change = -plannedOut`
    - `reserved_change = 0`
    - `reference_type = 'BAN_TAI_QUAY'`
    - `reference_id = sale_transaction_id`
    - `reason = 'Bán tại quầy #' + sale_transaction_id`
- **Tác động tồn kho & số tiền:** Giảm đồng thời Tồn vật lý và Tồn khả dụng đúng bằng số lượng xuất bán.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** Hệ thống tự động thực thi.
- **Nguồn:** [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-004`, `BR-INV-016`); `PosDAO.decrementOnHand():905-926`, `PosDAO.insertPosMovement():929-953`.
- **Tham chiếu:** `FR-POS-02`, `FR-INV-02`, `US-POS-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-01`, `TC-SAL-03`.

#### `BR-SAL-013`: Phương thức Thanh toán tại Quầy và Điều kiện Xác nhận Thu tiền
- **Phát biểu quy tắc:** Mỗi giao dịch bán lẻ tại quầy bắt buộc phải chỉ định một phương thức thanh toán hợp lệ thuộc danh mục cho phép gồm: **Tiền mặt (`TIEN_MAT`)**, **Chuyển khoản (`CHUYEN_KHOAN`)** hoặc **Thẻ (`THE`)**. Nhân viên thu ngân có trách nhiệm thu đủ 100% tổng tiền hóa đơn từ khách hàng trước khi bấm xác nhận hoàn tất giao dịch.
- **Điều kiện áp dụng:** Bước chọn phương thức thanh toán và bấm "Hoàn tất bán hàng" tại quầy POS.
- **Hành vi bắt buộc:**
  - Mặc định trên giao diện POS, phương thức `TIEN_MAT` được chọn sẵn để tối ưu tốc độ thao tác.
  - Máy chủ kiểm tra giá trị `paymentMethod` gửi lên. Nếu giá trị rỗng hoặc không nằm trong 3 giá trị `{'TIEN_MAT', 'CHUYEN_KHOAN', 'THE'}`, hệ thống từ chối giao dịch với mã lỗi `INVALID_PAYMENT_METHOD`.
  - Hệ thống POS v1.0 ghi nhận thanh toán toàn phần (100% `total_amount`) theo một phương thức duy nhất cho mỗi hóa đơn; không hỗ trợ thanh toán thiếu (ghi nợ) hoặc tách nhiều phương thức thanh toán trên cùng một hóa đơn.
  - Đối với `CHUYEN_KHOAN` (như quét mã QR ngân hàng tại quầy) hoặc `THE` (quẹt máy POS ngân hàng), nhân viên thu ngân phải kiểm tra kết quả báo có hoặc biên lai máy quẹt thẻ thành công trước khi bấm "Hoàn tất bán hàng" để hệ thống chốt hóa đơn và trừ tồn kho.
- **Tác động tồn kho & số tiền:** Ghi nhận doanh thu theo phương thức thanh toán tương ứng để phục vụ đối soát doanh thu cuối ngày.
- **Ngoại lệ:** Nếu việc chuyển khoản hoặc quẹt thẻ của khách hàng bị thất bại tại quầy và khách không đổi sang tiền mặt, nhân viên không bấm hoàn tất thanh toán (hoặc bấm "Xóa giỏ hàng"); khi đó không có giao dịch bán nào được ghi nhận và tồn kho không bị trừ.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-024`); `PosDAO.PAYMENT_METHODS`, `PosDAO.completeSale():266-274`, `pos/dashboard.jsp:236-248`.
- **Tham chiếu:** `FR-POS-04`, `US-POS-04`, `PERM-POS-04`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-11`.

#### `BR-SAL-014`: Chống Ghi nhận Trùng Giao dịch và Kiểm soát Tranh chấp Đồng thời
- **Phát biểu quy tắc:** Hệ thống phải đảm bảo mỗi thao tác thanh toán của nhân viên chỉ tạo ra tối đa một giao dịch bán hàng duy nhất, và khi nhiều quầy thu ngân cùng bán những đơn vị tồn kho cuối cùng của một sản phẩm tại cùng một thời điểm, tổng số lượng xuất bán không bao giờ được vượt quá số lượng khả dụng thực tế.
- **Điều kiện áp dụng:** Mọi yêu cầu gửi biểu mẫu thanh toán (`POST /pos?action=checkout`) và các giao dịch diễn ra đồng thời trên nhiều máy trạm.
- **Hành vi bắt buộc:**
  - **Chống bấm đúp và gửi lại biểu mẫu (Idempotency Token):**
    - Mỗi lần hiển thị màn hình giỏ hàng POS, hệ thống sinh mới một mã `posCheckoutToken` duy nhất trong phiên và gắn vào biểu mẫu thanh toán.
    - Ngay khi nhận yêu cầu `action=checkout`, hệ thống đối chiếu mã gửi lên với mã trong phiên và **hủy mã đó ngay lập tức** trước khi xử lý.
    - Nếu nhân viên bấm đúp chuột, nhấn F5 tải lại trang, hoặc gửi lại yêu cầu cũ sau khi mất kết nối, mã token không còn khớp; hệ thống chặn ngay yêu cầu lặp lại với mã lỗi `INVALID_TOKEN` mà không thực hiện trừ kho hay tạo đơn lần thứ hai.
  - **Xử lý tranh chấp đồng thời giữa nhiều quầy (Concurrency Control):**
    - Trong giao dịch thanh toán, các sản phẩm trong giỏ được khóa theo thứ tự mã sản phẩm tăng dần (`product_id ASC`) và các lô khả dụng được khóa theo thứ tự FEFO (`expiry_date ASC, batch_id ASC`).
    - Nếu hai nhân viên cùng bấm bán mặt hàng cuối cùng: Quầy thứ nhất giữ khóa trước sẽ phân bổ lô, trừ tồn kho và hoàn tất hóa đơn; Quầy thứ hai sau khi chờ mở khóa sẽ đọc được số lượng tồn mới đã về $0$, tự động nhận mã lỗi `INSUFFICIENT_STOCK` và hoàn tác giao dịch an toàn.
- **Tác động tồn kho & số tiền:** Triệt tiêu 100% rủi ro trừ tồn kho hai lần cho một lần mua hoặc bán âm kho khi cao điểm.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`, Hệ thống tự động.
- **Nguồn:** [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-013`, `BR-INV-014`); `PosServlet.handleMain():141`, `PosServlet.handleCheckout():327-335`, `PosDAO.lockProducts()`, `PosDAO.lockAllocatableBatches()`.
- **Tham chiếu:** `FR-POS-01`, `FR-POS-02`, `US-POS-01`, `US-POS-02`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-08`, `TC-SAL-13`.

#### `BR-SAL-015`: Nội dung Chứng từ Hóa đơn Bán lẻ, Tra cứu và In lại Hóa đơn
- **Phát biểu quy tắc:** Sau khi giao dịch bán lẻ hoàn tất, hệ thống cung cấp chứng từ Hóa đơn bán lẻ chi tiết có đầy đủ thông tin mặt hàng, thông tin xác nhận đơn thuốc (nếu có) và **bảng truy xuất Số lô – Hạn sử dụng thực tế đã phân bổ**. Thao tác xem lại hoặc in lại hóa đơn là thao tác chỉ đọc, hoàn toàn không làm phát sinh giao dịch mới hay trừ tồn kho lần nữa.
- **Điều kiện áp dụng:** Khi hoàn tất thanh toán chuyển sang màn hình chi tiết hóa đơn (`/pos?action=detail&id=...`) hoặc khi tra cứu từ lịch sử bán hàng (`/pos?action=history`).
- **Hành vi bắt buộc:**
  - Thông tin bắt buộc hiển thị trên chứng từ hóa đơn bán lẻ (`pos-detail.jsp`):
    1. **Thông tin chung:** Mã đơn bán (`#sale_transaction_id`), Ngày giờ bán (`sale_datetime`), Họ tên nhân viên thu ngân (`staff_name`), Phương thức thanh toán, Trạng thái (`Hoàn tất`).
    2. **Thông tin xác nhận Đơn thuốc (hiển thị khi đơn có thuốc `KE_DON`):** Trạng thái *"Đã kiểm tra"*, Bác sĩ kê đơn (`prescriber`), Cơ sở y tế (`healthcare_facility`), Người kiểm tra và Thời điểm kiểm tra (`validated_at`).
    3. **Danh sách sản phẩm:** Tên thuốc, Mã SKU, Đơn vị tính (`selling_unit`), Nhãn phân loại (`OTC` / `Rx`), Đơn giá, Số lượng, Thành tiền từng dòng và Tổng tiền hóa đơn (`₫`).
    4. **Bảng Phân bổ Lô hàng (FEFO Traceability):** Tên sản phẩm, Số lô (`batch_number`), Hạn dùng (`expiry_date`) và Số lượng lấy ra từ từng lô.
  - Việc in hóa đơn thực hiện qua chức năng in của trình duyệt kết nối máy in hóa đơn. Nếu máy in kẹt giấy, hết giấy hoặc mất kết nối, giao dịch bán hàng đã `HOAN_TAT` trong cơ sở dữ liệu vẫn giữ nguyên hiệu lực; nhân viên chỉ cần khắc phục máy in và mở lại trang chi tiết hóa đơn để in lại không giới hạn số lần.
- **Tác động tồn kho & số tiền:** Xem hoặc in lại hóa đơn không tác động đến tồn kho và số tiền.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-025`); `PosServlet.handleDetail()`, `PosServlet.handleHistory()`, `pos/pos-detail.jsp`.
- **Tham chiếu:** `FR-POS-05`, `US-POS-05`, `PERM-POS-05`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-17`.

#### `BR-SAL-016`: Quy tắc Hủy Giỏ hàng Nháp, Tính Bất biến của Hóa đơn Hoàn tất và Xử lý Sai sót Sau Bán
- **Phát biểu quy tắc:** Người dùng chỉ được phép sửa số lượng, xóa mặt hàng hoặc hủy toàn bộ giao dịch khi đơn hàng còn đang ở giai đoạn **Giỏ hàng tạm (`Session Cart`)** trước khi bấm thanh toán. Một khi giao dịch đã chuyển sang trạng thái **Hoàn tất (`HOAN_TAT`)**, hóa đơn bị khóa cứng vĩnh viễn: nghiêm cấm sửa đổi, xóa hoặc hủy trực tiếp hóa đơn bán lẻ đã hoàn tất.
- **Điều kiện áp dụng:** Mọi thao tác hủy giỏ hàng hoặc yêu cầu xử lý sai sót sau khi hóa đơn đã chốt.
- **Hành vi bắt buộc:**
  - **Trước thời điểm trừ tồn (Giai đoạn Giỏ hàng tạm):** Nhân viên có thể bấm "Xóa" từng dòng (`action=remove`) hoặc "Xóa giỏ hàng" (`action=clear`) bất kỳ lúc nào mà không cần nhập lý do. Hệ thống giải phóng giỏ hàng trong phiên và không ghi nhận bất kỳ biến động kho nào.
  - **Sau thời điểm trừ tồn và hoàn tất (`HOAN_TAT`):**
    - Giao diện và tầng xử lý không cung cấp bất kỳ chức năng sửa, hủy hay xóa nào đối với bản ghi `sale_transactions` đã hoàn tất.
    - Nếu phát hiện sai sót kiểm đếm kho sau bán hàng, việc điều chỉnh số lượng tồn kho phải được thực hiện bởi Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`) thông qua nghiệp vụ **Điều chỉnh tồn kho (`Inventory Adjustment`)** có ghi nhận lý do kiểm toán rõ ràng theo [`08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-007`).
    - Nếu khách hàng yêu cầu đổi hoặc trả lại hàng sau khi đã mua, việc tiếp nhận hay từ chối (đặc biệt lưu ý quy định GPP hạn chế nhận lại thuốc đã rời khỏi quầy để đảm bảo điều kiện bảo quản) phải tuân thủ quy trình riêng tại tài liệu [`12_RETURN_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/12_RETURN_RULES.md), tuyệt đối không xóa hóa đơn gốc.
- **Tác động tồn kho & số tiền:** Bảo vệ tính toàn vẹn tuyệt đối của lịch sử doanh thu và sổ cái xuất nhập tồn.
- **Ngoại lệ:** Không có ngoại lệ cho phép xóa cứng hoặc sửa trực tiếp hóa đơn `HOAN_TAT`.
- **Vai trò liên quan:** `NHAN_VIEN`, `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md), [`02_Requirement/08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md) (`BR-INV-012`); `PosServlet.java`, `pos/pos-detail.jsp:31`.
- **Tham chiếu:** `FR-POS-01`, `FR-INV-04`, `US-POS-01`, `US-INV-04`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-14`, `TC-SAL-15`, `TC-SAL-16`.

#### `BR-SAL-017`: Lưu vết Kiểm toán Toàn diện cho Giao dịch Bán lẻ và Đơn thuốc
- **Phát biểu quy tắc:** Mọi giao dịch bán lẻ hoàn tất tại quầy phải lưu vết đầy đủ, bất biến và liên kết chặt chẽ giữa 4 lớp dữ liệu: **Giao dịch bán (`sale_transactions`)**, **Chi tiết mặt hàng & Lô xuất (`sale_items` & `sale_item_batch_allocations`)**, **Hồ sơ kiểm tra đơn thuốc (`prescriptions`)**, và **Nhật ký biến động kho (`inventory_movements`)**.
- **Điều kiện áp dụng:** Mọi giao dịch bán lẻ hoàn tất tại quầy POS.
- **Hành vi bắt buộc:**
  - Truy vết nhân sự và thời gian: Lưu chính xác `staff_id` (nhân viên thu ngân), `sale_datetime` (thời điểm bán), `validated_by` và `validated_at` (người và thời điểm duyệt đơn thuốc Rx), cùng `performed_by` và `created_at` trên nhật ký biến động kho.
  - Truy vết hai chiều (Bi-directional Traceability):
    - Từ một mã hóa đơn (`sale_transaction_id`), hệ thống truy xuất được toàn bộ các lô thuốc (`batch_number`, `expiry_date`) đã giao cho khách.
    - Ngược lại, từ một lô thuốc bất kỳ (`batch_id`) trong kho, hệ thống truy xuất được toàn bộ các hóa đơn bán lẻ đã xuất từ lô đó thông qua bảng `sale_item_batch_allocations` và `inventory_movements` (phục vụ truy xuất khẩn cấp khi có lệnh thu hồi lô thuốc từ Cục Quản lý Dược).
- **Tác động tồn kho & số tiền:** Không tác động trực tiếp; đảm bảo khả năng đối soát 100% giữa sổ kho và sổ doanh thu.
- **Ngoại lệ:** Không có ngoại lệ.
- **Vai trò liên quan:** `NHAN_VIEN`, `CHU_QUAN_QUAN_TRI`.
- **Nguồn:** [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) (`BRQ-018`, `BRQ-023`, `BRQ-025`); `PosDAO.completeSale()`, `db_vi_full.sql:372, 563, 773, 804, 839`.
- **Tham chiếu:** `FR-POS-02`, `FR-POS-03`, `FR-POS-05`, `FR-SYS-05`.
- **Trạng thái:** `VERIFIED`.
- **Tình huống kiểm chứng:** `TC-SAL-01`, `TC-SAL-06`.

---

## 8. VÒNG ĐỜI VÀ MA TRẬN CHUYỂN TRẠNG THÁI GIAO DỊCH BÁN (LIFECYCLE & STATE MACHINE)

### 8.1. Sơ đồ Vòng đời Giao dịch Bán lẻ tại Quầy POS

```mermaid
stateDiagram-v2
    [*] --> GIO_HANG_TAM : Nhân viên thêm thuốc đầu tiên vào giỏ (Session Cart)
    GIO_HANG_TAM --> GIO_HANG_TAM : Thêm thuốc / Cập nhật SL / Xóa dòng
    GIO_HANG_TAM --> [*] : Xóa toàn bộ giỏ hàng (action=clear)
    GIO_HANG_TAM --> CHO_XU_LY : Bấm "Hoàn tất bán hàng" (Hợp lệ Token + Thuốc + Rx + Đủ tồn FEFO)
    GIO_HANG_TAM --> GIO_HANG_TAM : Kiểm tra thất bại (Thiếu Rx / Hết hàng / Trùng Token) -> Giữ nguyên giỏ
    CHO_XU_LY --> HOAN_TAT : Ghi dòng bán + Phân bổ lô + Trừ tồn On-Hand + Ghi Movement + Commit
    CHO_XU_LY --> GIO_HANG_TAM : Lỗi CSDL giữa chừng -> Rollback toàn bộ về giỏ hàng tạm
    HOAN_TAT --> [*] : Xuất / Xem / In lại Hóa đơn (Bất biến - Chỉ đọc)
```

### 8.2. Ma trận Chuyển trạng thái Giao dịch Bán lẻ POS

| Trạng thái Hiện tại | Hành động / Sự kiện | Điều kiện Kiểm tra Bắt buộc | Trạng thái Tiếp theo | Vai trò Thực hiện | Tác động Tồn kho |
| :--- | :--- | :--- | :--- | :---: | :---: |
| *(Chưa có giỏ)* | Thêm thuốc vào giỏ (`add`) | Thuốc `HOAT_DONG`, không phải `HAN_CHE`, $1 \le Q \le \text{Saleable}$ | `GIO_HANG_TAM` *(Session)* | `NHAN_VIEN` | Không tác động |
| `GIO_HANG_TAM` | Sửa số lượng (`update-qty`) | $1 \le Q_{\text{mới}} \le \text{Saleable}$ (Nếu $Q_{\text{mới}} \le 0$ thì xóa dòng) | `GIO_HANG_TAM` *(Session)* | `NHAN_VIEN` | Không tác động |
| `GIO_HANG_TAM` | Xóa toàn bộ giỏ (`clear`) | Người dùng bấm xóa giỏ hàng | *(Trống)* | `NHAN_VIEN` | Không tác động |
| `GIO_HANG_TAM` | Bấm Thanh toán (`checkout`) nhưng vi phạm điều kiện | Sai token, thiếu thông tin Rx, thuốc bị ngừng bán, hoặc tổng tồn khả dụng không đủ | `GIO_HANG_TAM` *(Giữ nguyên giỏ, báo lỗi)* | Hệ thống chặn | Không tác động |
| `GIO_HANG_TAM` | Bấm Thanh toán (`checkout`) hợp lệ | Token hợp lệ, đủ thông tin Rx (nếu có `KE_DON`), khóa và phân bổ đủ lô FEFO | `CHO_XU_LY` *(Trong Transaction)* | Hệ thống tự động | Đang khóa dòng lô (`FOR UPDATE`) |
| `CHO_XU_LY` | Hoàn tất ghi dữ liệu & trừ kho | Ghi thành công `sale_items`, `allocations`, trừ `on_hand`, ghi `BAN_TAI_QUAY` | `HOAN_TAT` *(Đã Commit)* | Hệ thống tự động | **Giảm On-Hand & Giảm Saleable** |
| `CHO_XU_LY` | Xảy ra lỗi hệ thống khi đang ghi | Lỗi SQL / mất kết nối cơ sở dữ liệu trước khi commit | `GIO_HANG_TAM` *(Rollback CSDL)* | Hệ thống tự động | Không tác động (Hoàn tác 100%) |
| `HOAN_TAT` | Xem chi tiết / In lại hóa đơn (`detail`) | Hóa đơn tồn tại trong hệ thống | `HOAN_TAT` *(Chỉ đọc)* | `NHAN_VIEN` | Không tác động |
| `HOAN_TAT` | Yêu cầu Sửa hoặc Hủy hóa đơn | Hóa đơn đã chốt sổ kho và doanh thu | **BỊ CHẶN TUYỆT ĐỐI** | Không ai có quyền | Không tác động |

---

## 9. MA TRẬN SỰ KIỆN VÀ TÁC ĐỘNG ĐẾN BÁN HÀNG, KHO, THANH TOÁN (EVENT-DRIVEN IMPACT MATRIX)

| Mã Sự kiện | Tên Sự kiện Nghiệp vụ | Trạng thái Giao dịch Bán | Tác động Tồn Vật lý (`On-Hand`) | Tác động Tồn Giữ chỗ (`Reserved`) | Tác động Tồn Khả dụng (`Saleable`) | Tác động Thanh toán / Doanh thu | Ghi nhận Nhật ký Kiểm toán |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **EVT-SAL-01** | Tìm kiếm thuốc tại quầy POS | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-SAL-02** | Thêm thuốc / Sửa số lượng trong giỏ POS | `GIO_HANG_TAM` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-SAL-03** | Xóa dòng thuốc hoặc Xóa giỏ hàng POS | Trống / Giảm dòng | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |
| **EVT-SAL-04** | Hoàn tất bán hàng chỉ có thuốc OTC | `HOAN_TAT` | **GIẢM (-Q)** | **KHÔNG ĐỔI (0)** | **GIẢM (-Q)** | **Ghi nhận Thu đủ (+Tổng tiền)** | Ghi `sale_transactions`, `allocations`, `BAN_TAI_QUAY` |
| **EVT-SAL-05** | Hoàn tất bán hàng có thuốc kê đơn (`KE_DON`) | `HOAN_TAT` | **GIẢM (-Q)** | **KHÔNG ĐỔI (0)** | **GIẢM (-Q)** | **Ghi nhận Thu đủ (+Tổng tiền)** | Ghi thêm bản ghi `prescriptions` + `BAN_TAI_QUAY` |
| **EVT-SAL-06** | Thanh toán thất bại do thiếu tồn kho hoặc thiếu Rx | Giữ `GIO_HANG_TAM` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động (Đã Rollback) |
| **EVT-SAL-07** | Bấm đúp chuột / Gửi lại yêu cầu thanh toán trùng | Đã xử lý ở lần 1 | **BỊ CHẶN (0)** | Không tác động | **BỊ CHẶN (0)** | **BỊ CHẶN (0)** | Chặn ngay bằng `posCheckoutToken` |
| **EVT-SAL-08** | Xem lại lịch sử / In lại hóa đơn bán lẻ | `HOAN_TAT` | Không tác động | Không tác động | Không tác động | Không tác động | Không tác động |

---

## 10. CÔNG THỨC TÍNH TIỀN, PHÂN BỔ LÔ VÀ VÍ DỤ MINH HỌA (FORMULAS & EXAMPLES)

### 10.1. Hệ thống Công thức Chuẩn hóa tại Quầy POS

1. **Tồn kho khả dụng để bán tại quầy của sản phẩm $P$:**
   $$\text{Saleable}(P) = \sum_{b \in \text{Allocatable}(P)} (b.\text{on\_hand\_quantity} - b.\text{reserved\_quantity})$$
2. **Số lượng phân bổ trên từng lô $b_k$ theo thứ tự FEFO ($k = 1, 2, \dots, m$):**
   $$\text{allocated}(b_k) = \min\left(b_k.\text{on\_hand\_quantity} - b_k.\text{reserved\_quantity},\; Q_{\text{yêu cầu}} - \sum_{j=1}^{k-1} \text{allocated}(b_j)\right)$$
   Bảo đảm bất biến:
   $$\sum_{k=1}^{m} \text{allocated}(b_k) = Q_{\text{yêu cầu}}$$
3. **Thành tiền dòng hàng thứ $i$ (`sale_items.subtotal`):**
   $$\text{subtotal}_i = Q_{i} \times \text{selling\_price}_i$$
4. **Tổng tiền hóa đơn phải thanh toán (`sale_transactions.total_amount`):**
   $$\text{total\_amount} = \sum_{i=1}^{n} \text{subtotal}_i$$
5. **Tiền thừa trả lại khách (Khi thanh toán bằng Tiền mặt — tính nhẩm/hiển thị hỗ trợ tại quầy):**
   $$\text{change\_amount} = \text{cash\_received} - \text{total\_amount} \quad (\text{với } \text{cash\_received} \ge \text{total\_amount})$$

---

### 10.2. Ví dụ Minh họa Tổng hợp: Phân bổ Tách Nhiều Lô FEFO, Kiểm tra Đơn thuốc Rx & Tính Tiền Hóa đơn

#### Bối cảnh Dữ liệu Kho Hiện tại (Ngày giao dịch: `02/11/2026`):
1. **Sản phẩm 1: Paracetamol 500mg (`PARA500`)**
   - Phân loại: `KHONG_KE_DON` (OTC) | Đơn vị cơ bản: `Hộp` | Giá bán niêm yết: `25.000 đ/Hộp`.
   - Các lô đang có trong kho:
     - Lô `PARA-B01`: HSD `01/11/2026` (Đã hết hạn), `on_hand = 10`, `reserved = 0` $\rightarrow$ **Bị loại khỏi `ALLOCATABLE`**.
     - Lô `PARA-B02`: HSD `15/12/2026` (`SAP_HET_HAN`), `on_hand = 5`, `reserved = 2` (đang giữ cho đơn online) $\rightarrow$ Khả dụng bán tại quầy: $5 - 2 = 3\text{ Hộp}$.
     - Lô `PARA-B03`: HSD `20/06/2027` (`CO_SAN`), `on_hand = 20`, `reserved = 0` $\rightarrow$ Khả dụng bán tại quầy: $20 - 0 = 20\text{ Hộp}$.
   - **Tổng Tồn khả dụng (`Saleable`) của `PARA500`:** $3 + 20 = 23\text{ Hộp}$.
2. **Sản phẩm 2: Amoxicillin 500mg (`AMOX500`)**
   - Phân loại: `KE_DON` (Rx) | Đơn vị cơ bản: `Hộp` | Giá bán niêm yết: `95.000 đ/Hộp`.
   - Lô đang có trong kho:
     - Lô `AMOX-A01`: HSD `10/09/2027` (`CO_SAN`), `on_hand = 15`, `reserved = 0` $\rightarrow$ Khả dụng bán tại quầy: $15\text{ Hộp}$.

#### Yêu cầu Mua hàng của Khách tại Quầy:
Khách hàng đưa đơn thuốc của **Bệnh viện Bạch Mai** (Bác sĩ kê đơn: **BS. Nguyễn Văn An**) và yêu cầu mua:
- `PARA500`: **5 Hộp**.
- `AMOX500`: **2 Hộp**.
- Phương thức thanh toán khách chọn: **Chuyển khoản (`CHUYEN_KHOAN`)**.

#### Kết quả Xử lý của Hệ thống PharmaFlow:
1. **Kiểm tra Đơn thuốc Rx:** Vì trong giỏ có `AMOX500` (`KE_DON`), nhân viên nhập Bác sĩ: *"BS. Nguyễn Văn An"*, Cơ sở y tế: *"Bệnh viện Bạch Mai"* và tích chọn *"Tôi đã kiểm tra đơn thuốc hợp lệ"*. Hệ thống xác thực hợp lệ.
2. **Phân bổ Lô Tự động theo FEFO:**
   - Đối với **5 Hộp `PARA500`**:
     - Bỏ qua lô `PARA-B01` (vì đã hết hạn ngày `01/11/2026`).
     - Xét lô có HSD sớm nhất còn khả dụng là `PARA-B02` (HSD `15/12/2026`): Chỉ lấy tối đa phần khả dụng là **3 Hộp** (tuyệt đối không chạm vào 2 hộp đang `reserved` cho khách online). Số lượng còn thiếu: $5 - 3 = 2\text{ Hộp}$.
     - Tự động nhảy sang lô kế tiếp `PARA-B03` (HSD `20/06/2027`): Lấy tiếp **2 Hộp**. Số lượng còn thiếu: $0$.
   - Đối với **2 Hộp `AMOX500`**:
     - Lấy trọn **2 Hộp** từ lô `AMOX-A01` (HSD `10/09/2027`).
3. **Tính toán Tiền Hóa đơn:**
   - Dòng 1 (`PARA500`): $5 \times 25.000 = 125.000\text{ đ}$.
   - Dòng 2 (`AMOX500`): $2 \times 95.000 = 190.000\text{ đ}$.
   - **Tổng tiền phải thanh toán (`total_amount`):** $125.000 + 190.000 = \mathbf{315.000\text{ đ}}$.
4. **Cập nhật Tồn kho & Nhật ký Biến động (`inventory_movements`):**
   - Lô `PARA-B02`: `on_hand` giảm từ $5 \rightarrow 2$ (`reserved` giữ nguyên $2$, `saleable` về $0$). Ghi 1 dòng `BAN_TAI_QUAY` ($-3$).
   - Lô `PARA-B03`: `on_hand` giảm từ $20 \rightarrow 18$ (`reserved = 0`, `saleable = 18`). Ghi 1 dòng `BAN_TAI_QUAY` ($-2$).
   - Lô `AMOX-A01`: `on_hand` giảm từ $15 \rightarrow 13$ (`reserved = 0`, `saleable = 13`). Ghi 1 dòng `BAN_TAI_QUAY` ($-2$).
5. **Bảng Phân bổ Lô hiển thị trên Hóa đơn để Nhân viên lấy thuốc giao khách:**
   - `Paracetamol 500mg` — Lô `PARA-B02` (HSD `2026-12-15`): **3 Hộp**.
   - `Paracetamol 500mg` — Lô `PARA-B03` (HSD `2027-06-20`): **2 Hộp**.
   - `Amoxicillin 500mg` — Lô `AMOX-A01` (HSD `2027-09-10`): **2 Hộp**.

---

## 11. PHÂN QUYỀN THAO TÁC NGHIỆP VỤ (ROLE-BASED ACCESS CONTROL - RBAC)

Đối chiếu giữa [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) và cơ chế kiểm soát thực tế tại `PosServlet.java`:

| Mã Quyền | Hành động Nghiệp vụ | Nhân Viên / Dược Sĩ Quầy (`NHAN_VIEN`) | Chủ Nhà Thuốc (`CHU_QUAN_QUAN_TRI`) | Shipper (`NHAN_VIEN_GIAO_HANG`) | Khách Hàng (`KHACH_HANG`) | Ghi chú & Ràng buộc Kiểm soát |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| `PERM-POS-01` | Truy cập màn hình POS & Tìm kiếm thuốc | **CHO PHÉP** | *Xem Mục 15 (Điểm 01)* | CẤM | CẤM | Kiểm tra `requireStaff()` tại `PosServlet` |
| `PERM-POS-01` | Thêm, sửa số lượng, xóa giỏ hàng POS | **CHO PHÉP** | *Xem Mục 15 (Điểm 01)* | CẤM | CẤM | Thao tác trên `Session Cart` |
| `PERM-POS-02` | Phân bổ lô xuất kho theo FEFO | **HỆ THỐNG TỰ ĐỘNG** | **HỆ THỐNG TỰ ĐỘNG** | CẤM | CẤM | Không cho phép chọn hoặc đổi lô thủ công tại quầy |
| `PERM-POS-03` | Kiểm tra & Xác nhận Đơn thuốc Rx tại quầy | **CHO PHÉP (Bắt buộc)** | *Xem Mục 15 (Điểm 01)* | CẤM | CẤM | Bắt buộc khi giỏ hàng có mặt hàng `KE_DON` |
| `PERM-POS-04` | Xác nhận thu tiền & Hoàn tất hóa đơn POS | **CHO PHÉP** | *Xem Mục 15 (Điểm 01)* | CẤM | CẤM | Yêu cầu tài khoản có `staff_profiles` hợp lệ |
| `PERM-POS-05` | Xem lịch sử bán hàng, xem & in lại hóa đơn | **CHO PHÉP** | **CHO PHÉP (Qua Báo cáo)** | CẤM | CẤM | Hóa đơn đã hoàn tất chỉ cho phép đọc và in lại |
| *(Khóa quyền)* | Sửa đơn giá bán lẻ hoặc giảm giá tại quầy | **CẤM TUYỆT ĐỐI** | **CẤM TẠI QUẦY POS** | CẤM | CẤM | Chủ quán chỉ đổi giá niêm yết tại module Danh mục |
| *(Khóa quyền)* | Sửa hoặc Hủy hóa đơn POS đã hoàn tất | **CẤM TUYỆT ĐỐI** | **CẤM TUYỆT ĐỐI** | CẤM | CẤM | Hóa đơn `HOAN_TAT` là dữ liệu kiểm toán bất biến |

---

## 12. TÌNH HUỐNG VÀ KỊCH BẢN KIỂM CHỨNG (TEST SCENARIOS & VERIFICATION)

Bảng dưới đây bao quát đầy đủ 18 tình huống kiểm chứng cốt lõi theo yêu cầu nghiệp vụ:

| Mã Kịch bản | Tình huống Kiểm chứng | Tiền điều kiện & Dữ liệu Đầu vào | Hành động Thực hiện | Kết quả Mong đợi & Tác động Kho / Thanh toán | Quy tắc Liên quan |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-SAL-01** | **1. Bán hàng hợp lệ thông thường** | Thuốc OTC `PARA500` giá 25.000 đ, khả dụng 20 hộp. Giỏ hàng có 2 hộp. Chọn `TIEN_MAT`. | Nhân viên bấm "Hoàn tất bán hàng". | Tạo đơn `HOAN_TAT`, tổng tiền 50.000 đ. Tồn `On-Hand` và `Saleable` giảm 2 hộp. Ghi 1 dòng `BAN_TAI_QUAY`. Xóa giỏ tạm. | `BR-SAL-002`, `BR-SAL-010`, `BR-SAL-011`, `BR-SAL-012` |
| **TC-SAL-02** | **2. Bán bằng đơn vị khác đơn vị quản lý tồn / Số lượng lẻ** | Thuốc quản lý theo `Hộp`. Người dùng cố nhập số lượng thập phân `0.5` hộp hoặc yêu cầu bán theo đơn vị chưa khai báo. | Gửi yêu cầu thêm vào giỏ hoặc cập nhật số lượng. | Hệ thống chỉ nhận số nguyên dương theo `selling_unit` (`Hộp`). Từ chối số thập phân; nếu nhập $\le 0$ khi sửa giỏ thì xóa dòng khỏi giỏ. Kho không đổi. | `BR-SAL-004` |
| **TC-SAL-03** | **3. Một dòng bán được phân bổ từ nhiều lô (Multi-batch FEFO)** | Thuốc A có Lô 1 (HSD `2026-12-01`, khả dụng 3) và Lô 2 (HSD `2027-05-01`, khả dụng 10). Khách mua 5 hộp. | Bấm "Hoàn tất bán hàng". | Hóa đơn có 1 dòng sản phẩm (SL: 5), nhưng tạo 2 dòng `sale_item_batch_allocations`: Lô 1 xuất 3 (chuyển `HET_HANG`), Lô 2 xuất 2. Ghi 2 dòng `BAN_TAI_QUAY`. | `BR-SAL-005`, `BR-SAL-008`, `BR-SAL-012` |
| **TC-SAL-04** | **4. Thuốc hoặc lô không đủ điều kiện bán (`HAN_CHE` / `NGUNG_HOAT_DONG` / `BI_KHOA`)** | Thuốc `REST001` có loại `HAN_CHE`, hoặc thuốc đang trong giỏ vừa bị Admin đổi sang `NGUNG_HOAT_DONG`, hoặc lô duy nhất bị khóa `BI_KHOA`. | Thử thêm vào giỏ hoặc bấm "Hoàn tất bán hàng". | Hệ thống chặn giao dịch với lỗi `RESTRICTED_NOT_ALLOWED`, `PRODUCT_INACTIVE` hoặc `INSUFFICIENT_STOCK`. Không trừ tồn kho, không thu tiền. | `BR-SAL-003`, `BR-SAL-007` |
| **TC-SAL-05** | **5. Lô hết hạn trong lúc lập giao dịch** | Nhân viên thêm 5 hộp Thuốc B vào giỏ lúc 23:58. Qua 00:01 ngày mới, lô duy nhất của Thuốc B chạm ngày hết hạn (`expiry_date <= CURDATE()`). | Nhân viên bấm "Hoàn tất bán hàng" lúc 00:02. | Hệ thống kiểm tra lại `ALLOCATABLE` dưới khóa, loại bỏ lô vừa hết hạn, báo lỗi `INSUFFICIENT_STOCK` và rollback. Tuyệt đối không xuất thuốc hết hạn. | `BR-SAL-007` |
| **TC-SAL-06** | **6. Thuốc kê đơn (`KE_DON`) nhưng thiếu điều kiện kiểm tra** | Giỏ hàng có 1 hộp kháng sinh `AMOX500` (`KE_DON`) và 1 hộp Vitamin C (`KHONG_KE_DON`). Nhân viên để trống tên Bác sĩ hoặc không tích checkbox xác nhận. | Bấm "Hoàn tất bán hàng". | Hệ thống chặn toàn bộ đơn hàng với mã lỗi `PRESCRIPTION_DETAILS_REQUIRED` hoặc `PRESCRIPTION_CONFIRMATION_REQUIRED`. Giữ nguyên giỏ hàng, kho không đổi. | `BR-SAL-006` |
| **TC-SAL-07** | **7. Không đủ tồn kho khả dụng (Do vướng hàng giữ chỗ Online)** | Lô thuốc có `on_hand = 10`, nhưng `reserved = 7` (cho đơn online), suy ra `Saleable = 3`. Khách tại quầy hỏi mua 5 hộp. | Nhập số lượng 5 và bấm Thêm hoặc Thanh toán. | Hệ thống từ chối với lỗi `INSUFFICIENT_STOCK (max 3)`. Không xâm phạm 7 hộp đang giữ chỗ cho đơn online. | `BR-SAL-007` |
| **TC-SAL-08** | **8. Hai nhân viên cùng bán số hàng cuối cùng** | Thuốc C chỉ còn đúng 2 hộp khả dụng. Quầy 1 và Quầy 2 cùng đưa 2 hộp vào giỏ và bấm "Hoàn tất bán hàng" cùng lúc. | Hai yêu cầu chạy đồng thời vào `completeSale`. | Nhờ khóa `FOR UPDATE` theo thứ tự cố định: Quầy đến trước mua thành công 2 hộp (`Saleable` về 0); Quầy đến sau nhận lỗi `INSUFFICIENT_STOCK` và rollback. Không bị âm kho. | `BR-SAL-014` |
| **TC-SAL-09** | **9. Thay đổi giá khi giao dịch còn nháp** | Thuốc D đang trong giỏ tạm với giá hiển thị 40.000 đ. Trước khi nhân viên bấm thanh toán, Chủ quán cập nhật giá niêm yết lên 45.000 đ. | Nhân viên bấm "Hoàn tất bán hàng" (hoặc cố tình sửa HTML gửi giá 10.000 đ). | Hệ thống đọc lại `selling_price` trực tiếp từ CSDL dưới khóa, chốt hóa đơn theo giá mới 45.000 đ (bỏ qua hoàn toàn giá từ trình duyệt). | `BR-SAL-009` |
| **TC-SAL-10** | **10. Giảm giá theo dòng và toàn hóa đơn** | Khách hàng đề nghị giảm giá 10% tại quầy POS. | Nhân viên tìm cách nhập chiết khấu trên màn hình POS. | Hệ thống v1.0 khóa cố định giá niêm yết tại quầy, không có ô nhập chiết khấu dòng/hóa đơn để tránh thất thoát. Tổng tiền tính đúng $\sum (Q \times \text{selling\_price})$. | `BR-SAL-009`, `BR-SAL-010` |
| **TC-SAL-11** | **11. Thanh toán thất bại hoặc phương thức thanh toán không hợp lệ** | Khách quẹt thẻ báo lỗi tại máy POS ngân hàng, hoặc request gửi lên mã phương thức thanh toán lạ (`CONG_NO`). | Gửi yêu cầu hoặc hủy thao tác thu tiền. | Nếu gửi mã phương thức sai: Hệ thống chặn với lỗi `INVALID_PAYMENT_METHOD`. Nếu khách chưa trả được tiền: Nhân viên không bấm hoàn tất, tồn kho không bị trừ. | `BR-SAL-013` |
| **TC-SAL-12** | **12. Lỗi giữa chừng hoặc mất kết nối sau khi bấm thanh toán** | Nhân viên bấm "Hoàn tất bán hàng", nhưng kết nối mạng chập chờn khiến trình duyệt không nhận được trang phản hồi (hoặc lỗi SQL xảy ra ở bước 7). | Kiểm tra lại trạng thái đơn và tồn kho. | Nếu lỗi xảy ra trước commit: CSDL tự động rollback 100%, tồn kho chưa trừ. Nếu đã commit nhưng đứt mạng: Token đã hủy, nhân viên mở "Lịch sử bán hàng" thấy ngay đơn `HOAN_TAT` vừa tạo. | `BR-SAL-011`, `BR-SAL-014` |
| **TC-SAL-13** | **13. Nhấn xác nhận nhiều lần hoặc bấm F5 gửi lại yêu cầu** | Nhân viên bấm đúp liên tiếp vào nút "Hoàn tất bán hàng" hoặc bấm nút Back/Refresh để gửi lại form thanh toán. | Gửi 2 request có cùng `posCheckoutToken`. | Request đầu tiên đốt cháy token và tạo đơn thành công. Request thứ hai bị chặn ngay lập tức với lỗi `INVALID_TOKEN`. Chỉ tạo 1 hóa đơn và chỉ trừ kho 1 lần. | `BR-SAL-014` |
| **TC-SAL-14** | **14. Hủy trước và sau thời điểm trừ tồn** | Trường hợp A: Đơn còn ở giỏ hàng tạm. Trường hợp B: Đơn đã bấm thanh toán và chuyển sang `HOAN_TAT`. | A: Bấm "Xóa giỏ hàng". B: Tìm cách hủy đơn đã hoàn tất. | A: Giỏ hàng được xóa sạch ngay, không ảnh hưởng kho. B: Hóa đơn `HOAN_TAT` bị khóa chỉ đọc, không cho phép hủy hoặc xóa trực tiếp. | `BR-SAL-016` |
| **TC-SAL-15** | **15. Xử lý sai sót sau thanh toán** | Sau khi chốt hóa đơn `HOAN_TAT`, nhân viên phát hiện gõ nhầm số lượng từ 1 hộp thành 2 hộp. | Yêu cầu điều chỉnh lại số liệu tồn kho. | Không được sửa/xóa hóa đơn gốc. Chủ nhà thuốc thực hiện nghiệp vụ Điều chỉnh tồn kho (`Inventory Adjustment`) kèm lý do giải trình rõ ràng để cân đối lại tồn kho. | `BR-SAL-016` |
| **TC-SAL-16** | **16. Khách trả hàng sau khi đã hoàn tất bán** | Khách đã mua thuốc rời khỏi quầy, sau đó mang thuốc quay lại xin trả. | Nhân viên kiểm tra quy định xử lý hàng trả. | Không thực hiện hủy hóa đơn tại màn hình POS. Chuyển sang xử lý theo quy định tại `12_RETURN_RULES.md` (tuân thủ nguyên tắc GPP đối với thuốc đã rời quầy). | `BR-SAL-016` |
| **TC-SAL-17** | **17. In lỗi hoặc in lại hóa đơn** | Khi đang in hóa đơn `#105`, máy in bị hết giấy. Nhân viên lắp giấy xong và bấm In lại 3 lần. | Mở `/pos?action=detail&id=105` và thực hiện lệnh in. | Hiển thị nguyên vẹn thông tin hóa đơn và bảng lô FEFO. Cả 3 lần in lại đều không tạo đơn bán mới, không trừ tồn kho và không cộng trùng doanh thu. | `BR-SAL-015` |
| **TC-SAL-18** | **18. Người dùng không đủ quyền hoặc thiếu hồ sơ nhân viên** | Trường hợp A: Khách hàng/Shipper truy cập `/pos`. Trường hợp B: Tài khoản `NHAN_VIEN` mới tạo nhưng chưa có bản ghi trong `staff_profiles`. | A: Truy cập `/pos`. B: Bấm "Hoàn tất bán hàng". | A: Bị chặn và đẩy về màn hình đăng nhập. B: Giao dịch bị từ chối với lỗi `STAFF_PROFILE_MISSING`, không cho phép bán hàng khi chưa rõ định danh nhân sự. | `BR-SAL-001` |

---

## 13. RANH GIỚI VÀ PHỤ THUỘC VỚI CÁC TÀI LIỆU KHÁC (BOUNDARIES & DEPENDENCIES)

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                 ĐẦU VÀO NGHIỆP VỤ TRỰC TIẾP                                     │
│  • 06_MEDICINE_RULES.md     : Trạng thái HOAT_DONG, phân loại OTC/Rx/HAN_CHE, giá selling_price │
│  • 07_BATCH_EXPIRY_RULES.md : Điều kiện lô ALLOCATABLE, thứ tự FEFO (expiry ASC, batch_id ASC)  │
│  • 08_INVENTORY_RULES.md    : Công thức Saleable = OnHand - Reserved, biến động BAN_TAI_QUAY    │
└───────────────────────────────────────────────┬─────────────────────────────────────────────────┘
                                                │
                                                ▼
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                          10_SALES_RULES.md (Bán lẻ tại Quầy POS)                                │
│  • Quản lý giỏ hàng tạm tại quầy, khóa giá niêm yết, chống gửi trùng (Checkout Token).          │
│  • Bắt buộc thẩm tra đơn thuốc ngoại viện đối với mặt hàng KE_DON.                              │
│  • Thực thi giao dịch nguyên tử: Phân bổ FEFO -> Ghi đơn -> Trừ tồn -> Xuất hóa đơn kèm số lô.  │
└───────┬───────────────────────────┬───────────────────────────┬─────────────────────────────────┘
        │                           │                           │
        ▼                           ▼                           ▼
┌───────────────────────┐ ┌───────────────────────────┐ ┌─────────────────────────────────────────┐
│ 11_PRESCRIPTION_RULES │ │ 12_RETURN & 14_PAYMENT    │ │ 15_REPORT & 16_AUDIT_RULES              │
│ • Quy định chi tiết   │ │ • Đối soát tiền mặt,      │ │ • Tính doanh thu bán lẻ tại quầy.       │
│   tiêu chuẩn đơn thuốc│ │   chuyển khoản, thẻ.      │ │ • Tính giá vốn COGS theo đúng lô FEFO   │
│   và lưu trữ hồ sơ Rx.│ │ • Chính sách đổi trả sau  │ │   đã xuất trong sale_item_batch_alloc.  │
│                       │ │   bán theo chuẩn GPP.     │ │ • Truy vết kiểm toán toàn hệ thống.     │
└───────────────────────┘ └───────────────────────────┘ └─────────────────────────────────────────┘
```

- **Ranh giới với [`06_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_MEDICINE_RULES.md):** `SALES_RULES` chỉ tiêu thụ thông tin trạng thái, phân loại thuốc, đơn vị tính và giá bán từ danh mục thuốc; không định nghĩa lại quy tắc tạo/sửa thuốc.
- **Ranh giới với [`07_BATCH_EXPIRY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_BATCH_EXPIRY_RULES.md) & [`08_INVENTORY_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/08_INVENTORY_RULES.md):** `SALES_RULES` kế thừa nguyên vẹn định nghĩa lô khả dụng (`ALLOCATABLE`), công thức tồn 3 tầng và quy tắc sắp xếp FEFO; chịu trách nhiệm kích hoạt sự kiện `BAN_TAI_QUAY` khi hoàn tất đơn bán.
- **Ranh giới với `11_PRESCRIPTION_RULES.md` (hoặc `11_ECOMMERCE_RULES.md`):** `SALES_RULES` quy định cổng kiểm tra bắt buộc tại quầy thu ngân khi giỏ hàng có thuốc `KE_DON`. Nếu dự án tách riêng tài liệu chuyên sâu về nghiệp vụ đơn thuốc (`PRESCRIPTION_RULES`), các tiêu chuẩn pháp lý chi tiết của một đơn thuốc hợp lệ (thời hạn đơn thuốc 5 ngày, chữ ký bác sĩ, liều dùng) sẽ được tham chiếu tại đó.
- **Ranh giới với `12_RETURN_RULES.md`:** `SALES_RULES` kết thúc khi hóa đơn đạt trạng thái `HOAN_TAT`. Mọi yêu cầu trả hàng từ khách lẻ sau thời điểm này thuộc phạm vi của `RETURN_RULES`.
- **Ranh giới với `13_PRICING_DISCOUNT_RULES.md` & `14_PAYMENT_RULES.md`:** `SALES_RULES` quy định việc khóa giá niêm yết và xác nhận phương thức thanh toán tại quầy; việc quản trị chính sách giá hoặc đối soát dòng tiền/cổng thanh toán thuộc về hai tài liệu tương ứng.
- **Ranh giới với `15_REPORT_CALCULATION_RULES.md`:** `SALES_RULES` cung cấp dữ liệu đầu vào là doanh thu hóa đơn (`sale_transactions.total_amount`) và lượng xuất từng lô (`sale_item_batch_allocations.quantity`); việc tổng hợp doanh thu thuần, tính giá vốn COGS từ `cost_price` của lô và tính lợi nhuận gộp thuộc về `REPORT_CALCULATION_RULES`.

---

## 14. MA TRẬN TRUY VẾT YÊU CẦU NGHIỆP VỤ (REQUIREMENTS TRACEABILITY MATRIX - RTM)

| Mã Business Rule | Yêu cầu Nghiệp vụ (BRD) | Yêu cầu Chức năng (FRS) | User Story liên quan | Quyền Hạn (RBAC) | Thực thể CSDL / Mã nguồn Căn cứ | Trạng thái Nghiệp vụ |
| :---: | :---: | :---: | :---: | :---: | :--- | :---: |
| `BR-SAL-001` | `BRQ-021` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `PosServlet.requireStaff()`, `PosDAO.resolveStaffId()`, `staff_profiles` | 🟢 `VERIFIED` |
| `BR-SAL-002` | `BRQ-021` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `sale_transactions`, `PosDAO.insertSale()` | 🟢 `VERIFIED` |
| `BR-SAL-003` | `BRQ-004`, `BRQ-007` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `products`, `PosDAO.findProductsForPos()`, `PosDAO.completeSale()` | 🟢 `VERIFIED` |
| `BR-SAL-004` | `BRQ-006`, `BRQ-021` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `products.selling_unit`, `PosServlet.handleAdd()`, `handleUpdateQty()` | 🟢 `VERIFIED` |
| `BR-SAL-005` | `BRQ-021` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `PosServlet.handleAdd():247-269`, `PosCartItem.java` | 🟢 `VERIFIED` |
| `BR-SAL-006` | `BRQ-004`, `BRQ-023` | `FR-POS-03` | `US-POS-03` | `PERM-POS-03` | `prescriptions`, `PosDAO.completeSale():333-350, 395-405` | 🟢 `VERIFIED` |
| `BR-SAL-007` | `BRQ-015`, `BRQ-016`, `BRQ-017` | `FR-POS-02`, `FR-INV-01` | `US-POS-02`, `US-INV-01` | `PERM-POS-02` | `InventoryDAO.ALLOCATABLE`, `PosDAO.getSaleableQuantity()` | 🟢 `VERIFIED` |
| `BR-SAL-008` | `BRQ-013`, `BRQ-014` | `FR-POS-02` | `US-POS-02` | `PERM-POS-02` | `sale_item_batch_allocations`, `PosDAO.lockAllocatableBatches()` | 🟢 `VERIFIED` |
| `BR-SAL-009` | `BRQ-022` | `FR-POS-01` | `US-POS-01` | `PERM-POS-01` | `products.selling_price`, `PosDAO.lockProducts()`, `completeSale():328` | 🟢 `VERIFIED` |
| `BR-SAL-010` | `BRQ-021`, `BRQ-024` | `FR-POS-01`, `FR-POS-04` | `US-POS-01`, `US-POS-04` | `PERM-POS-04` | `sale_items.subtotal`, `sale_transactions.total_amount` | 🟢 `VERIFIED` |
| `BR-SAL-011` | `BRQ-016`, `BRQ-021` | `FR-POS-01`, `FR-POS-02` | `US-POS-01` | `PERM-POS-04` | `PosDAO.completeSale()`, `sale_transactions.status` | 🟢 `VERIFIED` |
| `BR-SAL-012` | `BRQ-014`, `BRQ-017`, `BRQ-018` | `FR-POS-02`, `FR-INV-02` | `US-POS-02`, `US-INV-02` | `PERM-POS-02` | `PosDAO.decrementOnHand()`, `PosDAO.insertPosMovement()` | 🟢 `VERIFIED` |
| `BR-SAL-013` | `BRQ-024` | `FR-POS-04` | `US-POS-04` | `PERM-POS-04` | `PosDAO.PAYMENT_METHODS`, `sale_transactions.payment_method` | 🟢 `VERIFIED` |
| `BR-SAL-014` | `BRQ-016`, `BRQ-021` | `FR-POS-01`, `FR-POS-02` | `US-POS-01`, `US-POS-02` | `PERM-POS-04` | `PosServlet.SESSION_TOKEN`, `PosDAO.lockProducts()`, `FOR UPDATE` | 🟢 `VERIFIED` |
| `BR-SAL-015` | `BRQ-025` | `FR-POS-05` | `US-POS-05` | `PERM-POS-05` | `PosServlet.handleDetail()`, `pos/pos-detail.jsp`, `receipts` | 🟢 `VERIFIED` |
| `BR-SAL-016` | `BRQ-007`, `BRQ-018`, `BRQ-019` | `FR-POS-01`, `FR-INV-04` | `US-POS-01`, `US-INV-04` | `PERM-POS-01`, `PERM-INV-05` | `PosServlet.handleClear()`, `pos/pos-detail.jsp:31` | 🟢 `VERIFIED` |
| `BR-SAL-017` | `BRQ-018`, `BRQ-023`, `BRQ-025` | `FR-POS-02`, `FR-POS-03`, `FR-SYS-05` | `US-POS-02`, `US-POS-03`, `US-POS-05` | `PERM-POS-05`, `PERM-INV-08` | `sale_transactions`, `sale_item_batch_allocations`, `prescriptions`, `inventory_movements` | 🟢 `VERIFIED` |

---

## 15. MÂU THUẪN, GIẢ ĐỊNH VÀ CÂU HỎI CẦN XÁC NHẬN (CONFLICTS, ASSUMPTIONS & OPEN QUESTIONS)

| STT | Vấn đề / Điểm Mâu thuẫn hoặc Chưa Chốt | Hiện trạng trong Tài liệu & Mã nguồn | Phân tích & Giả định Chuyên môn của BA | Câu hỏi Cần Chủ Nhà thuốc / PO Xác nhận |
| :---: | :--- | :--- | :--- | :--- |
| **01** | **Quyền trực tiếp đứng quầy bán hàng POS của Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`)** | Tài liệu [`04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md) đánh dấu `[X]` cho cả Chủ quán và Nhân viên ở nhóm quyền `PERM-POS-01` $\rightarrow$ `05`. Tuy nhiên, mã nguồn `PosServlet.requireStaff()` hiện đang khóa cứng chỉ cho phép duy nhất vai trò `NHAN_VIEN` (*"Roles: NHAN_VIEN only — the counter is a staff tool (do NOT widen to CHU_QUAN_QUAN_TRI)"*). | Trong mô hình phân tách nhiệm vụ (Segregation of Duties), Chủ quán dùng tài khoản Quản trị để giám sát và dùng tài khoản Nhân viên khi trực tiếp đứng ca bán hàng. | Chủ nhà thuốc có muốn giữ nguyên quy tắc tách biệt tài khoản (Admin không trực tiếp bán POS) như code hiện tại, hay muốn mở cho tài khoản `CHU_QUAN_QUAN_TRI` (có `staff_profiles`) được bán hàng trực tiếp tại `/pos`? |
| **02** | **Ghi nhận bản ghi vào bảng `receipts` khi hoàn tất bán** | Trong CSDL `db_vi_full.sql` có bảng `receipts` (`receipt_id`, `sale_transaction_id`, `issued_at`), nhưng `PosDAO.completeSale()` và `PosServlet.handleDetail()` hiện đang hiển thị hóa đơn trực tiếp từ `sale_transactions` mà chưa chèn dòng vào bảng `receipts`. | `sale_transaction_id` hiện đã đóng vai trò là số hóa đơn duy nhất trên giao diện `pos-detail.jsp`. | Dự án có cần hệ thống tự động sinh thêm bản ghi trong bảng `receipts` khi hoàn tất đơn bán hoặc khi nhân viên bấm lệnh In hóa đơn hay không? |
| **03** | **Lưu trữ thông tin Bệnh nhân / Người mua thuốc kê đơn (`KE_DON`)** | Bảng `prescriptions` hiện lưu `healthcare_facility`, `prescriber`, `validated_by`, `validated_at` (chưa có trường Tên bệnh nhân hoặc Mã đơn thuốc quốc gia). | Nhân viên nhà thuốc lưu giữ bản chụp/sổ theo dõi đơn thuốc giấy tại quầy và ghi nhận Bác sĩ + Cơ sở y tế trên hệ thống để hậu kiểm. | Nhà thuốc có yêu cầu bổ sung thêm trường *Họ tên bệnh nhân* hoặc *Mã số đơn thuốc* vào khung kiểm tra đơn thuốc tại quầy POS trong các phiên bản tới không? |
| **04** | **Quy đổi tách lẻ đơn vị (Hộp $\rightarrow$ Vỉ $\rightarrow$ Viên) ngay tại quầy POS** | Danh mục `products` hiện quản lý một đơn vị bán cơ bản duy nhất (`selling_unit`). Không có bảng hệ số quy đổi đa đơn vị tự động tại màn hình POS. | Giả định mọi mặt hàng khi khai báo đã được chọn đơn vị bán lẻ nhỏ nhất phù hợp (hoặc tách mã SKU riêng nếu bán cả Hộp và Vỉ). | Nhà thuốc có nhu cầu tính năng "Xé lẻ hộp sang vỉ/viên tự động tại quầy POS" cho giai đoạn nâng cấp tiếp theo không? |

---

## 16. LỊCH SỬ THAY ĐỔI TÀI LIỆU (REVISION HISTORY)

| Phiên bản | Ngày cập nhật | Người thực hiện | Nội dung thay đổi chi tiết |
| :---: | :---: | :---: | :--- |
| **v1.0** | 02/11/2026 | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) | **Khởi tạo tài liệu Quy tắc Nghiệp vụ Bán lẻ tại Quầy POS (`10_SALES_RULES.md`)**:<br>- Thiết lập 17 Business Rules chi tiết (`BR-SAL-001` $\rightarrow$ `BR-SAL-017`) chia thành 6 nhóm nghiệp vụ cốt lõi.<br>- Chuẩn hóa quy tắc kiểm duyệt đơn thuốc ngoại viện bắt buộc đối với mặt hàng `KE_DON` và chặn bán mặt hàng `HAN_CHE`.<br>- Đặc tả cơ chế phân bổ lô xuất tự động theo FEFO (`expiry_date ASC, batch_id ASC`), tách nhiều lô và trừ trực tiếp tồn vật lý (`BAN_TAI_QUAY`) không xâm phạm tồn giữ chỗ (`reserved_quantity`).<br>- Xác lập quy tắc khóa giá bán niêm yết từ CSDL, cơ chế chống gửi trùng bằng `posCheckoutToken` và khóa đồng thời chống bán vượt tồn.<br>- Xây dựng sơ đồ vòng đời, ma trận chuyển trạng thái, ma trận 8 sự kiện tác động, ví dụ tính toán thực tế và 18 kịch bản kiểm chứng (`TC-SAL-01` $\rightarrow$ `TC-SAL-18`).<br>- Ghi nhận 4 điểm khác biệt/câu hỏi cần xác nhận giữa tài liệu phân quyền và mã nguồn thực tế. |
