# NGUYÊN TẮC QUẢN TRỊ DỰ ÁN PHARMAFLOW (03_PROJECT_RULES)
### PROJECT GOVERNANCE RULES & SYSTEM OPERATIONAL PRINCIPLES
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-POL-PR-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Thẩm quyền biên soạn** | Senior Software Architect, Business Analyst & Software Governance Specialist |
| **Ngày ban hành** | 26/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - `01_Planning/01_Project_Overview.md`<br>- `01_Planning/02_PROJECT_SCOPE.md`<br>- `01_Planning/03_MODULE_LIST.md`<br>- `00_police/01_README.md` & `02_AI_INSTRUCTIONS.md`<br>- `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>- `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`<br>- `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`<br>- `02_Requirement/04_ROLES_PERMISSIONS.md`<br>- `05_Development/Pharma_Flow-main/rule.md` (Locked Tech Stack & Coding Standards)<br>- `05_Development/Pharma_Flow-main/db_vi_full.sql` (Schema CSDL thực tế) |

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | 28/09/2026 | Nhóm Quản trị Kỹ thuật G3 | Dự thảo các nguyên tắc vận hành và kỷ luật kỹ thuật ban đầu | Bản nháp nội bộ |
| **v0.5** | 18/10/2026 | Nhóm Quản trị Kỹ thuật G3 | Tích hợp các nguyên tắc bảo vệ giao dịch ACID, phân quyền RBAC và chuẩn GPP | Bản xem xét kỹ thuật |
| **v1.0** | 26/10/2026 | Senior Architect & Governance Lead | Chuẩn hóa hệ thống 38 Nguyên tắc Dự án (PR-001 đến PR-038) trên 10 trụ cột; phân định rõ quy tắc phê duyệt và quy tắc đề xuất; gắn kết chặt chẽ với Codebase thực tế | Trình duyệt Hội đồng |

---

## 1. PURPOSE & SCOPE (MỤC ĐÍCH & PHẠM VI ÁP DỤNG)

### 1.1. Mục đích Tài liệu
Tài liệu **Nguyên tắc Quản trị Dự án (Project Rules — PR)** này xác lập hệ thống các nguyên tắc, chuẩn mực kỷ luật và rào chắn kỹ thuật (Guardrails) **BẮT BUỘC PHẢI TUÂN THỦ** xuyên suốt toàn bộ vòng đời phát triển phần mềm (SDLC) của dự án **PharmaFlow**.

Tài liệu là khế ước kỹ thuật tối cao nhằm:
1. Duy trì tính nhất quán tuyệt đối giữa Mục tiêu Nghiệp vụ, Kiến trúc Hệ thống, Quy chuẩn CSDL và Mã nguồn thực tế.
2. Ngăn chặn triệt để tình trạng lệch lạc kiến trúc (*Architecture Drift*), phá vỡ ngăn xếp công nghệ (*Tech Stack Pollution*) và tự tiện mở rộng phạm vi (*Scope Creep*).
3. Đảm bảo mọi dòng mã, mọi câu lệnh SQL và mọi tương tác của AI Coding Assistants đều đặt sự an toàn dữ liệu và tuân thủ pháp luật Dược học lên hàng đầu.

### 1.2. Phạm vi Áp dụng
- **Đối tượng chịu sự điều chỉnh:** Toàn bộ thành viên nhóm phát triển (Architects, Developers, BAs, Testers), các tác nhân trí tuệ nhân tạo (AI Coding Assistants: Claude, Gemini, Cursor, Copilot, ChatGPT,...), và Quản trị viên dự án.
- **Không gian áp dụng:** Toàn bộ repository `FA26_ISP392_IS2005_G3` (gồm các thư mục tài liệu `00_police/`, `01_Planning/`, `02_Requirement/`, `03_Design/` và toàn bộ mã nguồn, cấu hình build, database script trong `05_Development/Pharma_Flow-main/`).

---

## 2. CẤU TRÚC ĐỊNH DANH NGUYÊN TẮC (RULE TEMPLATE)

Mỗi nguyên tắc trong tài liệu này được cấu trúc theo định dạng chuẩn hóa:
```
Mã Nguyên tắc:      PR-XXX (Số thứ tự 3 chữ số từ PR-001 đến PR-038)
Tên Nguyên tắc:     [Tên ngắn gọn, rõ nghĩa]
Mô tả (Description):[Phát biểu chuẩn mực: "Hệ thống BẮT BUỘC / TUYỆT ĐỐI KHÔNG / CHỈ ĐƯỢC..."]
Lý do (Rationale):  [Căn cứ nghiệp vụ, kỹ thuật hoặc pháp lý]
Thực thi (Enforce): [Cơ chế cưỡng chế trong Code, CSDL, Filter hoặc Quy trình nghiệm thu]
Tài liệu liên quan: [Đường dẫn tới các tài liệu BRD, FRS, NFRS, RPM hoặc rule.md]
Trạng thái:         [APPROVED / BASELINE] hoặc [PROPOSED / PENDING CONFIRMATION]
```

---

## 3. NỘI DUNG 10 TRỤ CỘT NGUYÊN TẮC DỰ ÁN (PROJECT RULES SPECIFICATION)

---

### TRỤ CỘT I: NGUYÊN TẮC DỰ ÁN CỐT LÕI (PROJECT PRINCIPLES)

#### PR-001 [`APPROVED`]: Đặt An toàn Người bệnh & Pháp lý Dược lên Hàng đầu (Patient Safety First)
- **Mô tả:** Mọi quyết định thiết kế kiến trúc, thuật toán và luồng giao diện đều phải ưu tiên sự an toàn của người bệnh và sự tuân thủ pháp luật Dược Việt Nam hơn sự tiện lợi hay doanh thu.
- **Lý do:** Thuốc là mặt hàng kinh doanh có điều kiện, ảnh hưởng trực tiếp tới tính mạng con người. Sai sót trong bán thuốc quá hạn hoặc bán sai thuốc kê đơn dẫn đến trách nhiệm hình sự.
- **Thực thi:** Khóa cấm bán thuốc quá hạn trên toàn hệ thống; chặn hoàn toàn bán online thuốc kê đơn Rx; bắt buộc ghi nhận đơn bác sĩ tại quầy.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-05, BR-06, BR-15).

#### PR-002 [`APPROVED`]: Đơn nguồn Chân lý trong Quản lý Dữ liệu (Single Source of Truth)
- **Mô tả:** Cơ sở dữ liệu MySQL (`db_vi_full.sql`) và tầng Backend Servlet/DAO là cơ quan thẩm quyền duy nhất xác định giá trị tồn kho, giá bán, trạng thái đơn hàng và quyền hạn người dùng.
- **Lý do:** Trình duyệt phía Client (JavaScript/DOM) có thể bị can thiệp, chỉnh sửa thông qua DevTools. Dữ liệu từ Client gửi lên chỉ là "yêu cầu", không phải là "sự thật".
- **Thực thi:** Backend luôn truy vấn lại CSDL để tính tiền, trừ kho, kiểm tra trạng thái lô; tuyệt đối không tin tưởng các tham số giá tiền, số lượng tồn kho hay role do Client submit.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 7.2).

#### PR-003 [`APPROVED`]: Minh bạch Kỹ thuật Dựa trên Bằng chứng (Evidence-Based Engineering)
- **Mô tả:** Mọi tuyên bố về việc một tính năng đã hoàn thành, một lỗi đã được khắc phục hoặc mã nguồn đã vượt qua kiểm thử **BẮT BUỘC** phải có bằng chứng thực tế từ việc chạy lệnh hoặc đối chiếu mã nguồn.
- **Lý do:** Ngăn chặn việc báo cáo sai lệch tiến độ, loại bỏ tình trạng "chức năng chỉ chạy trên slide hoặc tài liệu nháp".
- **Thực thi:** Quy tắc vàng cho AI: *"Never claim tests passed unless actually executed"*. Nếu không có công cụ chạy lệnh kiểm thử, AI phải ghi rõ "Đã rà soát cú pháp, cần kiểm thử thực thi trên máy chủ".
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 10).

---

### TRỤ CỘT II: TUÂN THỦ YÊU CẦU & RANH GIỚI PHẠM VI (REQUIREMENT COMPLIANCE)

#### PR-004 [`APPROVED`]: Tuân thủ Ranh giới Phạm vi Cố định v1.0 (Strict Scope Boundary)
- **Mô tả:** Phiên bản v1.0 của PharmaFlow chỉ tập trung hoàn thiện và bàn giao **21 Use Cases In-Scope** và giải quyết **6 Use Cases Partial**.
- **Lý do:** Tránh phân tán nguồn lực vào các tính năng viễn cảnh, bảo đảm hệ thống cốt lõi đạt chất lượng ổn định cao nhất trước ngày nghiệm thu.
- **Thực thi:** Mọi yêu cầu lập trình mới phải đối chiếu với `01_Planning/02_PROJECT_SCOPE.md`. Nếu tính năng thuộc nhóm Out-of-Scope (AI Gemini, DAV Sync, Quản lý ca tiền mặt, Đổi trả), lập tức từ chối triển khai mã nguồn và chuyển sang tài liệu đề xuất.
- **Tài liệu liên quan:** `01_Planning/02_PROJECT_SCOPE.md` (Mục 3 & 4).

#### PR-005 [`APPROVED`]: Cấm Tự tiện Bổ sung Yêu cầu Nghiệp vụ (No Unverified Feature Creep)
- **Mô tả:** Lập trình viên và các tác nhân AI **TUYỆT ĐỐI KHÔNG ĐƯỢC TỰ BỊA ĐẶT** các yêu cầu nghiệp vụ, trường dữ liệu hoặc luồng xử lý mới mà chưa có trong tài liệu Yêu cầu (`BRD`, `FRS`).
- **Lý do:** Tự ý thêm tính năng làm tăng độ phức tạp của CSDL, gây lỗi tương thích ngược và làm sai lệch tài liệu thiết kế đã nộp cho Giảng viên.
- **Thực thi:** Mọi thay đổi về hành vi chức năng phải xuất phát từ chỉ dẫn trực tiếp của User hoặc tài liệu yêu cầu được duyệt.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 6).

#### PR-006 [`APPROVED`]: Cô lập Tính năng Nghiên cứu & Roadmap (Roadmap Isolation)
- **Mô tả:** Các tính năng định hướng tương lai (AI Gemini tương tác thuốc, Dự báo PO bằng AI, Liên thông Cổng Dược) chỉ được phép tồn tại ở dạng tài liệu phân tích hoặc lớp trừu tượng mô phỏng; không được làm ảnh hưởng đến mã nguồn chạy thực tế của hệ thống.
- **Lý do:** Hệ thống không có API endpoint thật và tài khoản Cổng Dược Quốc gia. Việc viết code giả tạo có thể làm treo hệ thống khi gọi API không phản hồi.
- **Thực thi:** Không nhúng các lệnh gọi HTTP bên ngoài vào luồng bán hàng quầy POS hay luồng nhập kho.
- **Tài liệu liên quan:** `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md` (Phân hệ 10).

---

### TRỤ CỘT III: TÍNH TOÀN VẸN NGHIỆP VỤ DƯỢC & GPP (BUSINESS INTEGRITY)

#### PR-007 [`APPROVED`]: Cấm Bán Online Thuốc Kê đơn (Rx Online Prohibition Rule)
- **Mô tả:** Thuốc có phân loại `product_type = 'THUOC_KE_DON'` (Rx) **TUYỆT ĐỐI KHÔNG ĐƯỢC PHÉP** thêm vào giỏ hàng hoặc đặt mua qua kênh trực tuyến Storefront.
- **Lý do:** Tuân thủ Điều 6, Khoản 3 của Luật Dược số 105/2016/QH13 và quy định của Cục Quản lý Dược Việt Nam.
- **Thực thi:** Trên giao diện JSP: Vô hiệu hóa nút "Thêm vào giỏ", hiển thị nhãn cảnh báo đỏ. Tại Servlet `CartServlet.java`: Kiểm tra `product.isPrescription()`, nếu đúng thì từ chối thêm vào giỏ và ném lỗi 400 Bad Request.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-06).

#### PR-008 [`APPROVED`]: Kiểm soát Đơn thuốc Bác sĩ tại Quầy POS (Rx Verification at POS)
- **Mô tả:** Khi giỏ hàng tại quầy POS có chứa thuốc kê đơn, giao diện POS **BẮT BUỘC** phải yêu cầu Dược sĩ nhập thông tin đơn thuốc: Họ tên Bác sĩ, Bệnh viện/Cơ sở y tế, Họ tên Bệnh nhân và Chẩn đoán trước khi nút thanh toán được kích hoạt.
- **Lý do:** Đảm bảo trách nhiệm pháp lý của người bán thuốc và phục vụ công tác truy xuất nguồn gốc đơn thuốc khi có thanh tra y tế.
- **Thực thi:** Form nhập thông tin đơn thuốc trong `pos/dashboard.jsp`; lưu vào bảng `prescriptions` và liên kết với `sale_transactions`.
- **Tài liệu liên quan:** `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md` (FR-POS-03).

#### PR-009 [`APPROVED`]: Xuất kho Theo Lô và Hạn dùng FEFO Tuyệt đối (Strict FEFO Dispatch)
- **Mô tả:** Hệ thống **BẮT BUỘC** phải tự động gợi ý và phân bổ số lượng xuất bán từ các lô thuốc còn hạn sử dụng gần nhất (`First-Expired, First-Out`).
- **Lý do:** Tối ưu hóa vòng quay hàng tồn kho, triệt tiêu nguy cơ thuốc cận hạn bị bỏ quên nằm chết trên kệ gây thiệt hại tài chính.
- **Thực thi:** Câu lệnh SQL trong `PosDAO.java` và `OnlineOrderDAO.java` luôn có mệnh đề:  
  `ORDER BY expiry_date ASC, id ASC`.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-11, BR-14).

#### PR-010 [`APPROVED`]: Khóa Lô Thuốc Quá hạn Tự động (Auto-Lock on Expiry)
- **Mô tả:** Lô thuốc có ngày hết hạn nhỏ hơn ngày hiện tại (`expiry_date < CURRENT_DATE`) **BẮT BUỘC** phải tự động chuyển sang trạng thái `EXPIRED` và lập tức bị loại khỏi danh sách tồn khả dụng.
- **Lý do:** Nghiêm cấm bán thuốc quá hạn sử dụng theo Luật Dược 2016; bảo vệ tính mạng người tiêu dùng.
- **Thực thi:** Mọi câu lệnh truy vấn tồn bán hàng đều có điều kiện lọc bắt buộc:  
  `WHERE status = 'ACTIVE' AND expiry_date >= CURRENT_DATE`.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-15, BR-18).

#### PR-011 [`APPROVED`]: Cấm Áp dụng Khuyến mại, Chiết khấu đối với Thuốc Kê đơn (No Rx Promotion)
- **Mô tả:** Thuật toán tính tiền giỏ hàng **TUYỆT ĐỐI KHÔNG ĐƯỢC PHÉP** áp dụng voucher giảm giá, mã khuyến mại hoặc trừ điểm thưởng loyalty lên giá trị của các mặt hàng thuốc kê đơn (Rx).
- **Lý do:** Tuân thủ Điều 107 của Luật Dược số 105/2016/QH13 nghiêm cấm mọi hành vi khuyến mại thuốc chữa bệnh kê đơn dưới mọi hình thức.
- **Thực thi:** Hàm tính tổng tiền tại `PosServlet` và `CartServlet` chỉ áp dụng chiết khấu trên tổng tiền của các sản phẩm nhóm OTC và TPCN.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-20, Mục 7).

#### PR-012 [`APPROVED`]: Kiểm soát Hạn sử dụng khi Tiếp nhận Hàng Nhập kho (Receipt Expiry Threshold)
- **Mô tả:** Không cho phép nhân viên nhập kho các lô thuốc có hạn sử dụng còn lại dưới **6 tháng** (180 ngày) tính từ ngày tạo phiếu nhập kho.
- **Lý do:** Thuốc có hạn dùng quá ngắn sẽ rất khó tiêu thụ hết tại cơ sở bán lẻ tư nhân, tiềm ẩn rủi ro tồn ứ thuốc cận hạn.
- **Thực thi:** Kiểm tra logic validation tại `GoodsReceiptServlet.java`; hiển thị cảnh báo đỏ và chặn submit nếu không có phê duyệt đặc cách của Chủ nhà thuốc.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-12).

---

### TRỤ CỘT IV: TÍNH TOÀN VẸN DỮ LIỆU & GIAO DỊCH KHO (DATA INTEGRITY)

#### PR-013 [`APPROVED`]: Ràng buộc Tồn kho Không Âm Tuyệt đối (Strict Non-Negative Inventory)
- **Mô tả:** Hệ thống **TUYỆT ĐỐI KHÔNG ĐƯỢC PHÉP** để số lượng tồn kho khả dụng (`available_quantity`) hoặc tồn kho thực tế (`on_hand_quantity`) giảm xuống dưới 0 trong bất kỳ tình huống nào.
- **Lý do:** Tồn kho âm là dấu hiệu của việc vỡ kiểm soát dữ liệu, gây sai lệch báo cáo tài chính và mất khả năng theo dõi số lô.
- **Thực thi:** Kiểm tra số lượng trước khi trừ; ném ngoại lệ và rollback giao dịch nếu số lượng xuất lớn hơn số lượng tồn của lô.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-16).

#### PR-014 [`APPROVED`]: Giao dịch Nguyên tử Bắt buộc cho Thao tác Đa bảng (Mandatory ACID Transactions)
- **Mô tả:** Mọi quy trình nghiệp vụ ghi vào từ 2 bảng CSDL trở lên (Bán hàng quầy POS, Nhập kho Goods Receipt, Giữ kho Online, Hủy đơn hoàn kho) **BẮT BUỘC** phải được bọc trong một JDBC Transaction duy nhất.
- **Lý do:** Đảm bảo tính nguyên tử (Atomicity): hoặc tất cả các bảng đều được cập nhật thành công, hoặc toàn bộ giao dịch được hoàn tác (Rollback) về trạng thái ban đầu khi xảy ra lỗi.
- **Thực thi:** Sử dụng mẫu chuẩn: `conn.setAutoCommit(false);` $\rightarrow$ thực thi các câu lệnh $\rightarrow$ `conn.commit();` và bọc trong khối `catch (Exception e) { conn.rollback(); }`.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 8.1).

#### PR-015 [`APPROVED`]: Khóa Dòng Bi quan Chống Bán đè Tồn kho (Pessimistic Locking)
- **Mô tả:** Khi thực hiện trừ tồn kho tại quầy hoặc giữ kho cho đơn online, câu lệnh đọc số lượng của lô thuốc **BẮT BUỘC** phải sử dụng mệnh đề khóa dòng `FOR UPDATE`.
- **Lý do:** Ngăn chặn hiện tượng Race Condition khi hai giao dịch đồng thời (ví dụ: 1 dược sĩ tại quầy và 1 khách hàng online) cùng đọc và trừ cùng một hộp thuốc cuối cùng trên kệ.
- **Thực thi:** `SELECT quantity, reserved_quantity FROM inventory_batches WHERE id = ? FOR UPDATE;`
- **Tài liệu liên quan:** `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md` (NFR-REL-02).

#### PR-016 [`APPROVED`]: Phân định Tồn kho 3 Tầng Đa kênh (Three-Tier Inventory Model)
- **Mô tả:** Dữ liệu số lượng hàng hóa trong hệ thống luôn phân tách rõ ràng thành 3 chỉ số độc lập:
  $$\text{Số lượng Khả dụng (Available)} = \text{Tồn Thực tế (On-Hand)} - \text{Tồn Giữ chỗ Online (Reserved)}$$
- **Lý do:** Tách bạch rạch ròi giữa hàng đang có trên kệ và hàng đã được khách online mua nhưng chưa kịp đóng gói đi giao.
- **Thực thi:** Bán quầy trừ trực tiếp `On-Hand`; Đặt hàng online tăng `Reserved`; Shipper nhận đơn trừ `On-Hand` và giảm `Reserved`.
- **Tài liệu liên quan:** `01_Planning/01_Project_Overview.md` (Mục 1.3), `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-17).

#### PR-017 [`APPROVED`]: Lưu vết Biến động Kho Bất biến (Immutable Audit Trail)
- **Mô tả:** 100% mọi biến động tăng hoặc giảm số lượng tồn kho **BẮT BUỘC** phải tự động tạo một bản ghi tương ứng trong bảng `inventory_movements`.
- **Lý do:** Đảm bảo khả năng truy vết kiểm toán mọi lít thuốc, hộp thuốc; phục vụ đối soát khi kiểm kê phát hiện chênh lệch.
- **Thực thi:** Mọi phương thức cập nhật kho trong `InventoryDAO`, `PosDAO`, `GoodsReceiptDAO` đều có câu lệnh `INSERT INTO inventory_movements(...)`.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-19).

#### PR-018 [`APPROVED`]: Cấm Xóa Cứng Dữ liệu Nghiệp vụ (Soft-Delete Enforcement)
- **Mô tả:** **TUYỆT ĐỐI NGHIÊM CẤM** sử dụng lệnh `DELETE` vật lý đối với các bảng nghiệp vụ cốt lõi (`products`, `categories`, `suppliers`, `inventory_batches`, `sale_transactions`, `online_orders`).
- **Lý do:** Xóa cứng sẽ làm đứt gãy khóa ngoại (Foreign Key Constraints), phá hỏng tính toàn vẹn của lịch sử giao dịch và làm sai lệch báo cáo doanh thu kế toán.
- **Thực thi:** Xóa bỏ chuyển thành cập nhật trạng thái: `is_active = FALSE` hoặc `status = 'INACTIVE'`.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 8.2).

---

### TRỤ CỘT V: AN NINH BẢO MẬT & PHÂN QUYỀN (SECURITY & ACCESS CONTROL)

#### PR-019 [`APPROVED`]: Phân quyền Vai trò Nghiêm ngặt (Strict RBAC Across 4 Roles)
- **Mô tả:** Quyền truy cập các tính năng trong hệ thống được phân định rõ ràng dựa trên 4 vai trò chuẩn: `CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`.
- **Lý do:** Đảm bảo nguyên tắc phân chia trách nhiệm (Separation of Duties), chống lạm quyền và bảo vệ an toàn thông tin.
- **Thực thi:** Ma trận phân quyền chi tiết được quy định tại `02_Requirement/04_ROLES_PERMISSIONS.md`.
- **Tài liệu liên quan:** `02_Requirement/04_ROLES_PERMISSIONS.md` (Mục 4 & 5).

#### PR-020 [`APPROVED`]: Kiểm soát Quyền Hạn tại Tầng Backend (Authoritative Authorization)
- **Mô tả:** Việc phân quyền bảo mật **BẮT BUỘC** phải được kiểm tra và thực thi tại tầng Servlet Controller; không bao giờ dựa vào việc ẩn nút bấm hay ẩn liên kết trên giao diện JSP.
- **Lý do:** Người dùng có thể cố tình gửi request trực tiếp bằng cách gõ URL trình duyệt hoặc sử dụng các công cụ như Postman/curl.
- **Thực thi:** Mọi Servlet kiểm tra đối tượng `User` và `role_id` trong Session ở đầu phương thức `doGet` và `doPost`; trả về lỗi HTTP 403 Forbidden nếu không đủ quyền.
- **Tài liệu liên quan:** `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md` (NFR-SEC-04).

#### PR-021 [`APPROVED`]: Cách ly Thông tin Giá vốn & Tài chính đối với Nhân viên (Cost & Financial Isolation)
- **Mô tả:** Nhân viên bán hàng (`NHAN_VIEN`) và Nhân viên giao hàng (`NHAN_VIEN_GIAO_HANG`) **TUYỆT ĐỐI KHÔNG ĐƯỢC PHÉP** xem đơn giá nhập hàng, giá vốn hàng bán (COGS), biên lợi nhuận và các báo cáo doanh thu tài chính tổng hợp.
- **Lý do:** Bảo vệ bí mật kinh doanh và chính sách giá của chủ nhà thuốc; ngăn chặn rủi ro lộ thông tin thương mại cho đối thủ.
- **Thực thi:** Toàn bộ các URL `/admin/dashboard`, `/admin/reports` chỉ cấp quyền cho `CHU_QUAN_QUAN_TRI`. Màn hình POS chỉ hiển thị giá bán lẻ niêm yết.
- **Tài liệu liên quan:** `02_Requirement/04_ROLES_PERMISSIONS.md` (Mục 5: `PERM-REP-02`, `PERM-REP-03`).

#### PR-022 [`APPROVED`]: Băm Mật khẩu An toàn và Hết hạn Phiên làm việc (Hashing & Session Timeout)
- **Mô tả:** Mật khẩu người dùng bắt buộc phải được băm một chiều bằng thuật toán SHA-256 kèm chuỗi muối (Salt). Phiên làm việc tự động hủy sau **30 phút** không tương tác.
- **Lý do:** Bảo vệ tài khoản người dùng trong trường hợp CSDL bị rò rỉ; ngăn chặn việc người khác sử dụng máy tính quầy khi nhân viên rời vị trí.
- **Thực thi:** Lớp tiện ích mã hóa trong package `util`; cấu hình `<session-timeout>30</session-timeout>` trong `web.xml`.
- **Tài liệu liên quan:** `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md` (NFR-SEC-03, NFR-SEC-05).

#### PR-023 [`APPROVED`]: Bảo vệ Dữ liệu Cá nhân & Tiền sử Bệnh án (Data Privacy under NĐ 13/2023/NĐ-CP)
- **Mô tả:** Thông tin cá nhân khách hàng, tiền sử dị ứng thuốc và lịch sử bệnh án **CHỈ ĐƯỢC PHÉP** sử dụng phục vụ mục đích tư vấn điều trị y khoa. Nghiêm cấm trích xuất dữ liệu bệnh nhân để bán cho bên thứ ba.
- **Lý do:** Tuân thủ Nghị định 13/2023/NĐ-CP về bảo vệ dữ liệu cá nhân.
- **Thực thi:** Chỉ Dược sĩ có thẩm quyền mới được xem chi tiết tiền sử dị ứng tại quầy; không công khai thông tin bệnh nhân trên màn hình hiển thị chung.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (BR-01, Mục 7).

#### PR-024 [`APPROVED`]: Tuyệt đối Cấm Nhúng Khóa Bí mật vào Mã nguồn (Zero Hardcoded Secrets)
- **Mô tả:** Không bao giờ ghi trực tiếp mật khẩu CSDL, khóa bí mật VNPAY Hash Secret (`vnp_HashSecret`) vào mã nguồn được commit lên kho Git.
- **Lý do:** Ngăn chặn lộ lọt thông tin bảo mật khi chia sẻ mã nguồn.
- **Thực thi:** Đọc thông tin cấu hình từ biến môi trường hoặc file cấu hình riêng biệt không đẩy lên Git (`.gitignore`).
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 9).

---

### TRỤ CỘT VI: QUẢN TRỊ KIẾN TRÚC & TIÊU CHUẨN CODE (ARCHITECTURE GOVERNANCE)

#### PR-025 [`APPROVED`]: Tuân thủ Ngăn xếp Công nghệ Khóa Chặt (Locked Tech Stack)
- **Mô tả:** Hệ thống **CHỈ SỬ DỤNG DUY NHẤT** ngăn xếp: Java 17 LTS, Jakarta EE 10 (`jakarta.*`), Apache Tomcat 10.1+, MySQL 8.0 InnoDB, NetBeans Ant Web Project.
- **Lý do:** Dự án đã hoàn thiện 72.7% trên nền tảng này. Việc đưa framework mới vào sẽ gây vỡ cấu trúc và không thể nộp bài đúng chuẩn đồ án ISP392/IS2005.
- **Thực thi:** Nghiêm cấm đưa Spring, Hibernate, JPA, React, Vue, Lombok vào thư mục `lib/` hoặc file `build.xml`.
- **Tài liệu liên quan:** `00_police/01_README.md` (Mục 3.2), `05_Development/Pharma_Flow-main/rule.md` (§4).

#### PR-026 [`APPROVED`]: Kiến trúc Phân tầng Strict Model-2 MVC
- **Mô tả:** Luồng xử lý chỉ được phép di chuyển 1 chiều: `JSP` $\rightarrow$ `Servlet Controller` $\rightarrow$ `Custom DAO` $\rightarrow$ `DBContext (JDBC)` $\rightarrow$ `MySQL`.
- **Lý do:** Đảm bảo tính tách biệt mối quan tâm (Separation of Concerns), dễ bảo trì, dễ kiểm thử và phân chia công việc.
- **Thực thi:** JSP không gọi trực tiếp DAO; Controller không viết câu lệnh SQL; DAO không chứa logic điều hướng giao diện.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 7.1).

#### PR-027 [`APPROVED`]: Cấm Viết Scriptlet trong JSP (Zero-Scriptlet Rule)
- **Mô tả:** 100% các file JSP trong `web/WEB-INF/views/` **TUYỆT ĐỐI KHÔNG CHỨA** thẻ Scriptlet Java (`<% ... %>`, `<%= ... %>`).
- **Lý do:** Scriptlet vi phạm nguyên tắc tách biệt giao diện, khó bảo trì và dễ gây lỗi biên dịch JSP lúc runtime.
- **Thực thi:** Toàn bộ logic hiển thị phải sử dụng thẻ JSTL 3.0 (`<c:if>`, `<c:forEach>`) và Expression Language (`${...}`).
- **Tài liệu liên quan:** `05_Development/Pharma_Flow-main/rule.md` (§12).

#### PR-028 [`APPROVED`]: 100% Sử dụng PreparedStatement cho Truy vấn CSDL (Zero SQL Injection)
- **Mô tả:** 100% các câu lệnh SQL trong toàn bộ các class DAO **BẮT BUỘC** phải sử dụng `java.sql.PreparedStatement` với tham số dấu hỏi `?`.
- **Lý do:** Triệt tiêu hoàn toàn lỗ hổng bảo mật nghiêm trọng nhất là SQL Injection.
- **Thực thi:** Cấm triệt để việc cộng chuỗi trong SQL: `String sql = "SELECT * FROM ... WHERE id = " + id;` $\rightarrow$ Vi phạm nghiêm trọng.
- **Tài liệu liên quan:** `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md` (NFR-SEC-01).

#### PR-029 [`APPROVED`]: Mẫu Thiết kế PRG (Post-Redirect-Get) cho Thao tác Thay đổi Trạng thái
- **Mô tả:** Sau khi thực hiện thành công một thao tác POST (Tạo đơn bán, nhập kho, thêm sản phẩm), Controller **BẮT BUỘC** phải gọi `response.sendRedirect(...)`.
- **Lý do:** Ngăn chặn việc người dùng nhấn nút F5 / Refresh trên trình duyệt làm gửi lại form gây trùng lặp hóa đơn hoặc trừ kho hai lần.
- **Thực thi:** Chỉ dùng `forward()` khi hiển thị giao diện ban đầu hoặc khi có lỗi validation cần giữ lại dữ liệu nhập.
- **Tài liệu liên quan:** `05_Development/Pharma_Flow-main/rule.md` (§14).

---

### TRỤ CỘT VII: TIÊU CHUẨN CHẤT LƯỢNG & KIỂM THỬ (QUALITY & TESTING)

#### PR-030 [`APPROVED`]: Tiêu chuẩn Hoàn thành Tính năng (Definition of Done - DoD)
- **Mô tả:** Một tính năng chỉ được nghiệm thu khi thỏa mãn đồng thời 4 điều kiện:
  1. Mã nguồn Java biên dịch không có lỗi (`compile errors = 0`).
  2. Giao diện JSP hiển thị đúng, responsive, không có lỗi 500 runtime.
  3. Giao dịch CSDL ghi nhận chính xác, bảo toàn tính toán tiền tệ và số lượng kho.
  4. Đã kiểm thử luồng chính (Happy Path) và kiểm tra ít nhất 2 ca biên/ngoại lệ (Edge cases).
- **Lý do:** Đảm bảo chất lượng sản phẩm bàn giao thực tế, loại bỏ mã nguồn chưa hoàn thiện.
- **Thực thi:** Rà soát checklist DoD trước khi đóng task.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 10.1).

#### PR-031 [`APPROVED`]: Quy tắc Kiểm thử Hồi quy 7 Luồng Chính (Zero-Regression for 7 SWLs)
- **Mô tả:** Bất kỳ sửa đổi hoặc bổ sung tính năng mới nào **TUYỆT ĐỐI KHÔNG ĐƯỢC** làm ảnh hưởng hay phá vỡ hoạt động của 7 luồng nghiệp vụ cốt lõi đã hoàn thành (SWL 2.1 đến SWL 2.7).
- **Lý do:** Bảo vệ thành quả phát triển nền tảng, duy trì tính ổn định của hệ thống đã kiểm thử.
- **Thực thi:** Chạy lại kịch bản kiểm thử của 7 luồng SWL sau mỗi đợt chỉnh sửa code lớn.
- **Tài liệu liên quan:** `01_Planning/02_PROJECT_SCOPE.md` (Mục 6.2).

#### PR-032 [`APPROVED`]: Cấm Nuốt Lỗi Ngoại lệ Rỗng (No Empty Catch Blocks)
- **Mô tả:** Không bao giờ viết khối bắt lỗi rỗng: `catch (Exception e) {}` mà không ghi log hoặc xử lý ngoại lệ.
- **Lý do:** Nuốt lỗi làm ẩn đi các lỗi runtime nguy hiểm, gây khó khăn cho việc gỡ lỗi (debugging) và khiến giao dịch DB có thể bị treo.
- **Thực thi:** Luôn ghi log lỗi ra console hoặc ném ngoại lệ có kiểm soát để Controller xử lý rollback giao dịch.
- **Tài liệu liên quan:** `05_Development/Pharma_Flow-main/rule.md` (§28).

---

### TRỤ CỘT VIII: KIỂM SOÁT THAY ĐỔI & THẨM QUYỀN PHÊ DUYỆT (CHANGE & APPROVAL)

#### PR-033 [`APPROVED`]: Ma trận Phân cấp Thẩm quyền Phê duyệt Thay đổi (Approval Authority Matrix)
- **Mô tả:** Mọi thay đổi kỹ thuật trong dự án phải được phân cấp thẩm quyền phê duyệt rõ ràng:

| Loại Thay đổi Kỹ thuật | Người Đề xuất | Cấp Thẩm quyền Phê duyệt Bắt buộc |
|:---|:---|:---|
| Thay đổi cấu trúc bảng CSDL (`ALTER TABLE`, đổi kiểu dữ liệu) | Developer / Architect | **Hội đồng Nhóm & Giảng viên phụ trách** |
| Xóa file mã nguồn, file cấu hình hoặc thư viện | Developer | **Technical Lead** |
| Thay đổi phạm vi tính năng (In-Scope $\leftrightarrow$ Out-of-Scope) | Business Analyst | **Project Sponsor / Product Owner** |
| Chỉnh sửa giao diện, sửa lỗi logic nhỏ trong Controller/DAO | Developer | **Peer Review (Thành viên khác trong nhóm)** |
| Thay đổi cấu hình cổng thanh toán VNPAY Sandbox | Developer | **Technical Lead** |

- **Lý do:** Tránh việc một cá nhân tự ý thay đổi schema CSDL làm gãy code của toàn bộ các thành viên khác trong nhóm.
- **Thực thi:** Các thay đổi mức 1 và mức 2 bắt buộc phải tạo pull request/văn bản xác nhận trước khi merge vào nhánh chính.
- **Tài liệu liên quan:** `00_police/01_README.md` (Mục 8).

#### PR-034 [`APPROVED`]: Đánh giá Tác động Trước khi Thực thi (Pre-Change Impact Analysis)
- **Mô tả:** Trước khi sửa đổi một Controller hay DAO đang hoạt động, lập trình viên và AI **BẮT BUỘC** phải rà soát: Sửa đổi này ảnh hưởng đến những View nào? Có làm thay đổi dữ liệu của bảng CSDL nào không?
- **Lý do:** Giảm thiểu rủi ro phát sinh lỗi ngoài ý muốn ở các module liên đới.
- **Thực thi:** Sử dụng công cụ `grep_search` để tìm kiếm toàn bộ các vị trí đang gọi phương thức dự định sửa.
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 11).

#### PR-035 [`APPROVED`]: Sửa đổi Mã nguồn Tối thiểu có Định hướng (Minimal Coherent Edits)
- **Mô tả:** Chỉ chỉnh sửa đúng những dòng mã trực tiếp giải quyết vấn đề. Tuyệt đối không tự ý format lại toàn bộ file hoặc sắp xếp lại thứ tự các hàm khi không được yêu cầu.
- **Lý do:** Format lại toàn bộ file làm Git Diff bị nhiễu hàng nghìn dòng, gây bất khả thi cho việc review code của nhóm.
- **Thực thi:** Tuân thủ công cụ chỉnh sửa theo block (`replace_file_content`).
- **Tài liệu liên quan:** `00_police/02_AI_INSTRUCTIONS.md` (Mục 11).

---

### TRỤ CỘT IX: TUÂN THỦ PHÁP LÝ & BẢO TRÌ DỰ ÁN (COMPLIANCE & MAINTENANCE)

#### PR-036 [`APPROVED`]: Định kỳ Rà soát Tuân thủ Quy chuẩn GPP (Periodic GPP Audit)
- **Mô tả:** Định kỳ cuối mỗi đợt bàn giao Milestone, nhóm phát triển phải rà soát lại các luồng nhập, xuất, cảnh báo date để đảm bảo không có lỗ hổng nghiệp vụ vi phạm Thông tư 02/2018/TT-BYT.
- **Lý do:** Bảo đảm đồ án môn học phản ánh chính xác nghiệp vụ thực tế của một nhà thuốc đạt chuẩn GPP.
- **Thực thi:** Chạy checklist đánh giá GPP trước khi bảo vệ trước Hội đồng.
- **Tài liệu liên quan:** `02_Requirement/01_BUSINESS_REQUIREMENTS.md` (Mục 7).

#### PR-037 [`APPROVED`]: Lưu trữ Hồ sơ Kiểm toán Dược phẩm Tối thiểu 3 Năm
- **Mô tả:** Toàn bộ dữ liệu phiếu nhập kho, hóa đơn bán lẻ, biên bản kiểm kê và nhật ký biến động kho `inventory_movements` **BẮT BUỘC** phải được duy trì lưu trữ toàn vẹn tối thiểu 3 năm trong CSDL.
- **Lý do:** Đáp ứng quy định về thời gian lưu trữ hồ sơ phục vụ thanh tra y tế theo chuẩn GPP.
- **Thực thi:** Không thiết lập các job tự động xóa dữ liệu giao dịch cũ; chỉ lưu trữ phân vùng khi CSDL đạt quy mô lớn.
- **Tài liệu liên quan:** `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md` (OQ-NFR-01).

#### PR-038 [`APPROVED`]: Đồng bộ Phiên bản giữa Tài liệu và Mã nguồn
- **Mô tả:** Khi có bất kỳ thay đổi nào trong mã nguồn làm thay đổi hành vi chức năng, lập trình viên **BẮT BUỘC** phải cập nhật lại tài liệu `02_FUNCTIONAL_REQUIREMENTS.md` và `01_Planning/02_PROJECT_SCOPE.md`.
- **Lý do:** Ngăn chặn việc tài liệu bị lạc hậu so với code thực tế (*Documentation Drift*).
- **Thực thi:** Đưa việc cập nhật tài liệu thành một tiêu chí bắt buộc trong Definition of Done.
- **Tài liệu liên quan:** `00_police/01_README.md` (Mục 8).

---

## 4. BẢNG TRA CỨU NHANH 38 NGUYÊN TẮC DỰ ÁN (PROJECT RULES MASTER MATRIX)

| Mã Rule | Tên Ngắn gọn Nguyên tắc | Trụ cột | Thẩm quyền | Trạng thái |
|:---:|:---|:---:|:---:|:---:|
| **PR-001** | An toàn Người bệnh & Pháp lý Dược lên hàng đầu | Cốt lõi | Toàn dự án | 🟢 `APPROVED` |
| **PR-002** | Đơn nguồn Chân lý trong Quản lý Dữ liệu | Cốt lõi | Toàn dự án | 🟢 `APPROVED` |
| **PR-003** | Minh bạch Kỹ thuật Dựa trên Bằng chứng | Cốt lõi | Toàn dự án | 🟢 `APPROVED` |
| **PR-004** | Tuân thủ Ranh giới Phạm vi Cố định v1.0 | Phạm vi | PM / BA | 🟢 `APPROVED` |
| **PR-005** | Cấm Tự tiện Bổ sung Yêu cầu Nghiệp vụ | Phạm vi | Toàn dự án | 🟢 `APPROVED` |
| **PR-006** | Cô lập Tính năng Nghiên cứu & Roadmap | Phạm vi | Architect | 🟢 `APPROVED` |
| **PR-007** | Cấm Bán Online Thuốc Kê đơn Rx | Nghiệp vụ Dược | Pháp luật Dược | 🟢 `APPROVED` |
| **PR-008** | Kiểm soát Đơn thuốc Bác sĩ tại Quầy POS | Nghiệp vụ Dược | GPP / Dược sĩ | 🟢 `APPROVED` |
| **PR-009** | Xuất kho Theo Lô và Hạn dùng FEFO Tuyệt đối | Nghiệp vụ Dược | GPP / Kho | 🟢 `APPROVED` |
| **PR-010** | Khóa Lô Thuốc Quá hạn Tự động | Nghiệp vụ Dược | Hệ thống / GPP | 🟢 `APPROVED` |
| **PR-011** | Cấm Khuyến mại đối với Thuốc Kê đơn Rx | Nghiệp vụ Dược | Pháp luật Dược | 🟢 `APPROVED` |
| **PR-012** | Kiểm soát Hạn dùng Khi Nhập kho ($\ge 6$ tháng) | Nghiệp vụ Dược | Chủ tiệm / Kho | 🟢 `APPROVED` |
| **PR-013** | Ràng buộc Tồn kho Không Âm Tuyệt đối | Dữ liệu | Database | 🟢 `APPROVED` |
| **PR-014** | Giao dịch Nguyên tử Bắt buộc (ACID Transaction) | Dữ liệu | Backend / DAO | 🟢 `APPROVED` |
| **PR-015** | Khóa Dòng Bi quan Chống Bán đè Tồn kho | Dữ liệu | Backend / DB | 🟢 `APPROVED` |
| **PR-016** | Phân định Tồn kho 3 Tầng Đa kênh | Dữ liệu | Kho / POS / Web | 🟢 `APPROVED` |
| **PR-017** | Lưu vết Biến động Kho Bất biến (Audit Trail) | Dữ liệu | Database | 🟢 `APPROVED` |
| **PR-018** | Cấm Xóa Cứng Dữ liệu Nghiệp vụ (Soft-Delete) | Dữ liệu | Database | 🟢 `APPROVED` |
| **PR-019** | Phân quyền Vai trò Nghiêm ngặt (Strict RBAC) | Bảo mật | Toàn hệ thống | 🟢 `APPROVED` |
| **PR-020** | Kiểm soát Quyền Hạn tại Tầng Backend | Bảo mật | Servlet Filter | 🟢 `APPROVED` |
| **PR-021** | Cách ly Giá vốn & Tài chính với Nhân viên | Bảo mật | Chủ tiệm | 🟢 `APPROVED` |
| **PR-022** | Băm Mật khẩu An toàn & Timeout Session 30m | Bảo mật | Hệ thống | 🟢 `APPROVED` |
| **PR-023** | Bảo vệ Dữ liệu Cá nhân & Bệnh án Bệnh nhân | Bảo mật | Nghị định 13 | 🟢 `APPROVED` |
| **PR-024** | Tuyệt đối Cấm Nhúng Secrets vào Mã nguồn | Bảo mật | Developer | 🟢 `APPROVED` |
| **PR-025** | Tuân thủ Ngăn xếp Công nghệ Khóa Chặt | Kiến trúc | Lead Architect | 🟢 `APPROVED` |
| **PR-026** | Kiến trúc Phân tầng Strict Model-2 MVC | Kiến trúc | Lead Architect | 🟢 `APPROVED` |
| **PR-027** | Cấm Viết Scriptlet trong JSP (Zero-Scriptlet) | Kiến trúc | Developer | 🟢 `APPROVED` |
| **PR-028** | 100% PreparedStatement cho Truy vấn CSDL | Kiến trúc | Developer | 🟢 `APPROVED` |
| **PR-029** | Mẫu Thiết kế PRG (Post-Redirect-Get) | Kiến trúc | Servlet | 🟢 `APPROVED` |
| **PR-030** | Tiêu chuẩn Hoàn thành Tính năng (DoD) | Chất lượng | QA / Lead | 🟢 `APPROVED` |
| **PR-031** | Quy tắc Vàng Xác thực Kiểm thử của AI | Chất lượng | AI / QA | 🟢 `APPROVED` |
| **PR-032** | Cấm Nuốt Lỗi Ngoại lệ Rỗng | Chất lượng | Developer | 🟢 `APPROVED` |
| **PR-033** | Ma trận Thẩm quyền Phê duyệt Thay đổi | Quản lý Thay đổi | Lead / PM | 🟢 `APPROVED` |
| **PR-034** | Đánh giá Tác động Trước khi Sửa đổi | Quản lý Thay đổi | Developer | 🟢 `APPROVED` |
| **PR-035** | Sửa đổi Mã nguồn Tối thiểu có Định hướng | Quản lý Thay đổi | Developer / AI | 🟢 `APPROVED` |
| **PR-036** | Định kỳ Rà soát Tuân thủ Quy chuẩn GPP | Tuân thủ | Nhóm dự án | 🟢 `APPROVED` |
| **PR-037** | Lưu trữ Hồ sơ Kiểm toán Dược phẩm $\ge 3$ năm | Tuân thủ | Database / GPP | 🟢 `APPROVED` |
| **PR-038** | Đồng bộ Phiên bản Tài liệu và Mã nguồn | Tuân thủ | Toàn nhóm | 🟢 `APPROVED` |

---

## 5. DEPENDENCIES & MAPPING (MA TRẬN PHỤ THUỘC TÀI LIỆU)

Tài liệu `03_PROJECT_RULES.md` đóng vai trò là "Bộ Luật chung" của dự án, có quan hệ ràng buộc và phụ thuộc trực tiếp với các tài liệu khác:

```
                           ┌────────────────────────────┐
                           │   00_police/01_README.md   │ (Master Entry Point)
                           └─────────────┬──────────────┘
                                         │
                                         ▼
                           ┌────────────────────────────┐
                           │ 00_police/03_PROJECT_RULES │ (BỘ LUẬT CHUNG DỰ ÁN)
                           └─────────────┬──────────────┘
                                         │
        ┌────────────────────────────────┼────────────────────────────────┐
        ▼                                ▼                                ▼
┌───────────────────────┐    ┌───────────────────────┐    ┌───────────────────────┐
│ 00_police/02_AI_...   │    │ 02_Requirement/       │    │ 05_Development/.../   │
│ (Quy tắc hành vi AI)  │    │ 01_BUSINESS_REQ...    │    │ rule.md               │
│                       │    │ 02_FUNCTIONAL_REQ...  │    │ (Quy chuẩn code chi   │
│                       │    │ 03_NON_FUNCTIONAL_... │    │  tiết trong mã nguồn) │
│                       │    │ 04_ROLES_PERMISSIONS  │    │                       │
└───────────────────────┘    └───────────────────────┘    └───────────────────────┘
```

---

## 6. OPEN QUESTIONS & CÁC VẤN ĐỀ CHỜ PHÊ DUYỆT (DECISION POINTS)

| Mã Điểm | Vấn đề Cần Ban Quản trị Xác nhận | Đề xuất của Nhóm Quản trị Kỹ thuật | Trạng thái |
| :---: | :--- | :--- | :---: |
| **OQ-PR-01** | **Thời hạn Hủy Tự động Đơn Giữ kho COD:** Đơn hàng COD chưa duyệt có nên bị hủy sau 4 giờ hay giữ tới cuối ngày làm việc? | Đề xuất: Giữ **4 giờ** làm việc để giải phóng tồn khả dụng cho quầy POS. | `PENDING CONFIRMATION` |
| **OQ-PR-02** | **Thẩm quyền Phê duyệt Ngoại lệ Nhập Hàng Cận hạn:** Có cho phép nhân viên nhập kho thuốc có date dưới 6 tháng nếu nhà cung cấp chiết khấu cao $\ge 50\%$ không? | Đề xuất: **CHỈ CÓ** Chủ nhà thuốc (`CHU_QUAN_QUAN_TRI`) mới có thẩm quyền bấm duyệt ngoại lệ; nhân viên không được tự quyết. | `PENDING CONFIRMATION` |
| **OQ-PR-03** | **Chính sách Mật khẩu Hết hạn:** Có bắt buộc nhân viên đổi mật khẩu định kỳ 90 ngày một lần hay không? | Đề xuất: Trong v1.0 chỉ bắt buộc đổi mật khẩu ở lần đăng nhập đầu tiên; tính năng đổi định kỳ 90 ngày đưa vào Phase 2. | `PENDING CONFIRMATION` |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu `03_PROJECT_RULES.md` phản ánh toàn bộ các quy tắc quản trị bắt buộc của dự án PharmaFlow. Mọi hành vi vi phạm (như tự ý cài framework ngoài, bỏ bọc transaction, bypass phân quyền backend) đều được coi là lỗi nghiêm trọng ảnh hưởng trực tiếp đến kết quả đánh giá kỹ thuật của dự án.
