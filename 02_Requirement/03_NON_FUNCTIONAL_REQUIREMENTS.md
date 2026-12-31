# ĐẶC TẢ YÊU CẦU PHI CHỨC NĂNG HỆ THỐNG PHARMAFLOW (03_NON_FUNCTIONAL_REQUIREMENTS)
### NON-FUNCTIONAL REQUIREMENTS SPECIFICATION (NFRS)
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-REQ-NFRS-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Tác giả (Authors)** | Senior System Analyst & Software Architect (Group 3) |
| **Ngày ban hành** | 26/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - `01_Planning/01_Project_Overview.md`<br>- `01_Planning/02_PROJECT_SCOPE.md`<br>- `00_police/01_README.md` & `02_AI_INSTRUCTIONS.md`<br>- `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>- `05_Development/Pharma_Flow-main/rule.md` (Locked Tech Stack & Coding Standards) |

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | 25/09/2026 | Nhóm SA G3 | Dự thảo các tiêu chuẩn phi chức năng ban đầu về hiệu năng và bảo mật | Bản nháp kỹ thuật |
| **v0.5** | 15/10/2026 | Nhóm SA G3 | Bổ sung ràng buộc giao dịch ACID, khóa dòng chống Race Condition và chuẩn mực GPP | Bản xem xét kỹ thuật |
| **v1.0** | 26/10/2026 | Senior SA & Solution Architect | Chuẩn hóa hệ thống tiêu chí NFR theo chuẩn ISO/IEC 25010; gắn nhãn `[VERIFIED]`, `[PROPOSED]`, `[PENDING CONFIRMATION]`; đo lường cụ thể bằng các chỉ số định lượng | Trình duyệt Hội đồng |

---

## 1. MỤC ĐÍCH TÀI LIỆU (PURPOSE)

Tài liệu **Đặc tả Yêu cầu Phi Chức năng (Non-Functional Requirements Specification — NFRS)** này quy định các tiêu chuẩn chất lượng kỹ thuật, thuộc tính kiến trúc, chỉ số đo lường hiệu năng, mức độ an toàn bảo mật, tính khả dụng và khả năng vận hành của hệ thống **PharmaFlow**.

Tài liệu đảm bảo hệ thống không chỉ thực hiện đúng và đủ các chức năng nghiệp vụ mà còn phải:
1. Đảm bảo tốc độ đáp ứng tức thì tại quầy bán lẻ POS, không gây ùn ứ khách hàng.
2. Bảo vệ tuyệt đối tính toàn vẹn của dữ liệu tồn kho dược phẩm và dữ liệu giao dịch tài chính.
3. Chống lại các nguy cơ an ninh mạng và bảo vệ thông tin sức khỏe của bệnh nhân theo quy định pháp luật.
4. Đảm bảo khả năng bảo trì, mở rộng và tuân thủ chuẩn công nghệ đã khóa (Locked Stack).

---

## 2. PHẠM VI ÁP DỤNG (SCOPE)

Các yêu cầu phi chức năng trong tài liệu này áp dụng cho toàn bộ các thành phần của hệ thống PharmaFlow:
- **Tầng Ứng dụng & Trình diễn:** Web Container Apache Tomcat 10.1+, Jakarta Servlet 6.0, JSP/JSTL 3.0, mã JavaScript phía Client.
- **Tầng Dữ liệu:** Hệ quản trị CSDL MySQL 8.0, cấu hình Engine InnoDB, Connection Pool JDBC.
- **Tầng Hạ tầng & Môi trường:** Môi trường phát triển cục bộ (Local Development), Máy chủ Triển khai thử nghiệm (Staging Server) và Tích hợp ngoại vi cổng VNPAY Sandbox.

---

## 3. PHÂN LOẠI & HỆ THỐNG MÃ ĐỊNH DANH (NFR TAXONOMY)

Các yêu cầu phi chức năng được xây dựng dựa trên tiêu chuẩn quốc tế **ISO/IEC 25010 (Software Quality Model)** và phân loại theo 6 nhóm chính:

$$\textbf{NFR-[CATEGORY]-[STT]}$$

| Mã Nhóm | Phân loại Thuộc tính Chất lượng | Mô tả Phạm vi Kiểm soát |
|:---:|:---|:---|
| **PERF** | Hiệu năng & Khả năng Chịu tải (Performance & Scalability) | Thời gian phản hồi, thông lượng xử lý, số người dùng đồng thời. |
| **SEC** | An ninh & Bảo mật Thông tin (Security & Authorization) | Xác thực, mã hóa, phân quyền RBAC, chống tấn công OWASP Top 10. |
| **REL** | Độ Tin cậy & Toàn vẹn Dữ liệu (Reliability & Data Integrity) | Tính sẵn sàng, giao dịch ACID, khóa chống xung đột, sao lưu phục hồi. |
| **USA** | Tính Khả dụng & Trải nghiệm Người dùng (Usability & UX) | Tốc độ thao tác quầy, hỗ trợ phím tắt, giao diện thân thiện, tiếng Việt. |
| **CMP** | Tuân thủ Quy chế Dược & Pháp luật (Regulatory Compliance) | Chuẩn GPP (TT 02/2018), Luật Dược 2016, Nghị định 13/2023/NĐ-CP. |
| **MAI** | Khả năng Bảo trì & Kiến trúc Mã nguồn (Maintainability) | Tuân thủ MVC thuần, Clean Code, cấm Scriptlet, cấm framework cồng kềnh. |

---

## 4. CHI TIẾT CÁC YÊU CẦU PHI CHỨC NĂNG (NFR SPECIFICATIONS)

---

### NHÓM 1: HIỆU NĂNG & KHẢ NĂNG CHỊU TẢI (PERFORMANCE & SCALABILITY)

#### NFR-PERF-01 [`VERIFIED`]: Thời gian Phản hồi Bán lẻ tại Quầy POS
- **Mô tả:** Thao tác quét mã vạch và thêm sản phẩm vào giỏ hàng tại quầy bán lẻ POS phải phản hồi tức thì để dược sĩ phục vụ khách hàng nhanh chóng.
- **Chỉ số đo lường:** Thời gian từ lúc máy quét quang học đọc mã vạch (hoặc nhập phím Enter) đến khi tên thuốc, số lô và đơn giá hiển thị trên màn hình giỏ hàng phải **$\le 500$ mili-giây** (trong điều kiện tải mạng nội bộ bình thường).
- **Căn cứ kỹ thuật:** Đánh chỉ mục (`Index`) trên cột `barcode` và `sku` trong bảng `products`; tối ưu hóa câu lệnh SQL trong `PosDAO.java`.

#### NFR-PERF-02 [`VERIFIED`]: Thời gian Phản hồi Trang Web Trực tuyến
- **Mô tả:** Thời gian tải và hiển thị các trang duyệt sản phẩm trên kênh online Storefront.
- **Chỉ số đo lường:**
  - Trang chủ (`/home`) và Trang danh mục thuốc (`/products`): Thời gian phản hồi phía máy chủ (Server Response Time) **$\le 1.0$ giây**; Thời gian hiển thị hoàn chỉnh trên trình duyệt (First Contentful Paint) **$\le 2.0$ giây**.
  - Thao tác chuyển hướng thanh toán VNPAY: Tạo URL chuyển hướng trong vòng **$\le 1.5$ giây**.

#### NFR-PERF-03 [`VERIFIED`]: Khả năng Xử lý Đồng thời (Concurrency)
- **Mô tả:** Hệ thống phải duy trì hoạt động ổn định khi có nhiều người dùng đồng thời truy cập phục vụ cho quy mô nhà thuốc tư nhân và chuỗi nhỏ.
- **Chỉ số đo lường:** Hỗ trợ tối thiểu **50 – 100 người dùng đồng thời (Concurrent Active Sessions)** mà không gây lỗi quá tải máy chủ (HTTP 503) hoặc tràn bộ nhớ JVM Heap (OOM).

#### NFR-PERF-04 [`VERIFIED`]: Tốc độ Truy vấn Báo cáo Doanh thu & Tồn kho
- **Mô tả:** Thời gian tính toán và xuất dữ liệu báo cáo thống kê trên Dashboard quản trị.
- **Chỉ số đo lường:** Truy vấn tổng hợp doanh thu và lợi nhuận gộp theo tháng/quý phải hoàn tất trong **$\le 1.5$ giây** đối với cơ sở dữ liệu có quy mô dưới 500.000 dòng giao dịch.

---

### NHÓM 2: AN NINH & BẢO MẬT THÔNG TIN (SECURITY & ACCESS CONTROL)

#### NFR-SEC-01 [`VERIFIED`]: Triệt tiêu Lỗ hổng SQL Injection (SQLi)
- **Mô tả:** Ngăn chặn tuyệt đối mọi hình thức tấn công tiêm mã độc SQL vào cơ sở dữ liệu.
- **Tiêu chuẩn kỹ thuật bắt buộc:** 100% các thao tác truy vấn CSDL trong toàn bộ 20 file DAO **PHẢI** sử dụng `java.sql.PreparedStatement` với tham số dấu chấm hỏi `?`. Nghiêm cấm tuyệt đối việc cộng chuỗi trong mã SQL.

#### NFR-SEC-02 [`VERIFIED`]: Phòng chống Tấn công XSS (Cross-Site Scripting)
- **Mô tả:** Bảo vệ người dùng khỏi việc bị thực thi mã JavaScript độc hại khi xem dữ liệu trên giao diện web.
- **Tiêu chuẩn kỹ thuật bắt buộc:** Toàn bộ dữ liệu hiển thị trên JSP phải thông qua cơ chế escaping mặc định của Expression Language (EL) hoặc thẻ JSTL `<c:out value="..." escapeXml="true" />`. Không chèn dữ liệu thô chưa qua lọc vào DOM.

#### NFR-SEC-03 [`VERIFIED`]: Băm Mật khẩu An toàn (Password Hashing)
- **Mô tả:** Bảo vệ an toàn thông tin đăng nhập của người dùng trong cơ sở dữ liệu.
- **Tiêu chuẩn kỹ thuật:** Mật khẩu người dùng không bao giờ được lưu trữ dưới dạng văn bản rõ (plaintext). Bắt buộc băm một chiều bằng thuật toán SHA-256 có bổ sung chuỗi muối ngẫu nhiên (Salt).

#### NFR-SEC-04 [`VERIFIED`]: Kiểm soát Quyền Hạn tại Backend (Authoritative RBAC)
- **Mô tả:** Ngăn chặn việc vượt quyền truy cập chức năng bằng cách gõ trực tiếp URL trình duyệt.
- **Tiêu chuẩn kỹ thuật:** Mọi Servlet trong các phân hệ `/admin/*`, `/staff/*`, `/pos/*`, `/shipper/*` **BẮT BUỘC** phải kiểm tra đối tượng `User` trong Session và xác thực mã quyền `role_id` ở phương thức `doGet()` và `doPost()`. Nếu người dùng không đủ quyền, trả về mã trạng thái HTTP 403 Forbidden.

#### NFR-SEC-05 [`VERIFIED`]: Quản lý Phiên làm việc An toàn (Session Management)
- **Mô tả:** Ngăn ngừa việc chiếm quyền điều khiển phiên làm việc (Session Hijacking).
- **Tiêu chuẩn kỹ thuật:** Thời gian hết hạn phiên làm việc (Session Timeout) được cấu hình cố định là **30 phút** không tương tác. Hủy bỏ hoàn toàn session khi người dùng bấm Đăng xuất.

#### NFR-SEC-06 [`VERIFIED`]: Toàn vẹn Giao dịch Thanh toán VNPAY (Checksum Verification)
- **Mô tả:** Chống giả mạo số tiền và trạng thái thanh toán từ bên ngoài.
- **Tiêu chuẩn kỹ thuật:** Toàn bộ dữ liệu phản hồi từ VNPAY qua Return URL và IPN phải được xác thực chữ ký số băm bảo mật `HMAC-SHA512` bằng Secret Key của dự án trước khi ghi nhận trạng thái đơn hàng.

---

### NHÓM 3: ĐỘ TIN CẬY & TOÀN VẸN DỮ LIỆU (RELIABILITY & DATA INTEGRITY)

#### NFR-REL-01 [`VERIFIED`]: Tuân thủ Giao dịch Nguyên tử (ACID Compliance)
- **Mô tả:** Bảo đảm dữ liệu luôn ở trạng thái nhất quán, không xảy ra lỗi một phần (partial failure).
- **Tiêu chuẩn kỹ thuật:** Mọi quy trình nghiệp vụ ghi vào từ 2 bảng trở lên (Bán hàng quầy POS, Nhập kho Goods Receipt, Giữ kho Online, Hủy đơn hoàn kho) **BẮT BUỘC** phải được bọc trong một khối giao dịch JDBC duy nhất:
  - Bắt đầu với `conn.setAutoCommit(false)`.
  - Thành công: `conn.commit()`.
  - Có bất kỳ Exception nào: `conn.rollback()`.

#### NFR-REL-02 [`VERIFIED`]: Khóa Dòng Chống Bán đè Tồn kho (Race Condition Prevention)
- **Mô tả:** Ngăn chặn việc hai giao dịch bán hàng (hoặc 1 quầy POS và 1 đơn Online) cùng lúc đọc và trừ một lô thuốc dẫn đến việc bán quá số lượng thực tế trong kho.
- **Tiêu chuẩn kỹ thuật:** Khi thực hiện trừ kho hoặc giữ kho, câu lệnh SQL đọc dữ liệu lô bắt buộc phải sử dụng mệnh đề khóa bi quan:  
  `SELECT quantity, reserved_quantity FROM inventory_batches WHERE id = ? FOR UPDATE;`

#### NFR-REL-03 [`VERIFIED`]: Ràng buộc Không Tồn kho Âm (Non-Negative Stock)
- **Mô tả:** Bảo vệ tính đúng đắn của tài sản kho dược phẩm.
- **Tiêu chuẩn kỹ thuật:** Không cho phép bất kỳ giao dịch nào làm `on_hand_quantity < 0` hoặc `available_quantity < 0`. Nếu số lượng yêu cầu lớn hơn tồn khả dụng, giao dịch lập tức bị hủy bỏ và ném ngoại lệ `InsufficientStockException`.

#### NFR-REL-04 [`PROPOSED`]: Sao lưu & Khôi phục Dữ liệu (Backup & Recovery)
- **Mô tả:** Bảo đảm dữ liệu không bị mất mát khi xảy ra sự cố phần cứng máy chủ.
- **Tiêu chuẩn kỹ thuật:**
  - Mục tiêu điểm phục hồi dữ liệu (**RPO — Recovery Point Objective**): $\le 1$ giờ (thất thoát tối đa 1 giờ giao dịch).
  - Mục tiêu thời gian phục hồi hệ thống (**RTO — Recovery Time Objective**): $\le 2$ giờ để khôi phục hoàn toàn hoạt động của nhà thuốc.
  - Cấu hình sao lưu tự động CSDL MySQL (Daily mysqldump).

---

### NHÓM 4: TÍNH KHẢ DỤNG & TRẢI NGHIỆM NGƯỜI DÙNG (USABILITY & UX)

#### NFR-USA-01 [`VERIFIED`]: Tối ưu hóa Thao tác Bán lẻ Quầy POS (Ergonomic UX)
- **Mô tả:** Thiết kế giao diện quầy thuốc phục vụ thao tác làm việc cường độ cao của Dược sĩ.
- **Tiêu chuẩn:**
  - Hỗ trợ nhập liệu liên tục bằng máy quét mã vạch mà không cần dùng chuột để bấm chọn ô tìm kiếm.
  - Phím tắt tiện ích: `F2` tìm thuốc, `F4` thanh toán, `F8` hủy đơn, `ESC` đóng popup.
  - Thông báo phản hồi trực quan (Flash message màu xanh khi thành công, màu đỏ khi có lỗi).

#### NFR-USA-02 [`VERIFIED`]: Ngôn ngữ Giao diện & Định dạng Chuẩn Việt Nam
- **Mô tả:** Hệ thống phục vụ người tiêu dùng và nhân viên y tế tại Việt Nam.
- **Tiêu chuẩn:**
  - 100% nhãn nút bấm, thông báo lỗi và tài liệu hướng dẫn trên giao diện là Tiếng Việt chuẩn mực.
  - Định dạng tiền tệ: Hiển thị chuẩn `100.000 VNĐ` (phân cách hàng nghìn bằng dấu chấm).
  - Định dạng ngày tháng: Hiển thị chuẩn `dd/MM/yyyy` đối với ngày sản xuất và hạn sử dụng.

#### NFR-USA-03 [`VERIFIED`]: Thiết kế Thích ứng Giao diện (Responsive Design)
- **Mô tả:** Hệ thống hoạt động tốt trên các loại màn hình khác nhau tùy theo vai trò người dùng:
  - Giao diện Admin & Quầy POS: Tối ưu cho màn hình máy tính để bàn / Laptop (độ phân giải tối thiểu $1366 \times 768$).
  - Giao diện Shipper & Khách hàng Storefront: Tự động co giãn (Responsive) hoạt động mượt mà trên điện thoại di động thông minh (màn hình từ 375px trở lên).

---

### NHÓM 5: TUÂN THỦ QUY CHẾ DƯỢC & PHÁP LUẬT (REGULATORY COMPLIANCE)

#### NFR-CMP-01 [`VERIFIED`]: Tuân thủ Chuẩn Thực hành Tốt Nhà thuốc (GPP Compliance)
- **Căn cứ:** Thông tư 02/2018/TT-BYT của Bộ Y Tế.
- **Tiêu chuẩn:**
  - Quản lý và lưu trữ dữ liệu xuất, nhập, tồn kho chi tiết theo từng Số lô sản xuất và Hạn dùng.
  - Thực thi nguyên tắc xuất kho FEFO (First-Expired, First-Out).
  - Tự động phát hiện và khóa các lô thuốc hết hạn, cảnh báo thuốc cận hạn trước 30/60/90 ngày.

#### NFR-CMP-02 [`VERIFIED`]: Tuân thủ Quy định Pháp lý về Thuốc Kê đơn (Rx Compliance)
- **Căn cứ:** Luật Dược số 105/2016/QH13.
- **Tiêu chuẩn:**
  - Nghiêm cấm bán thuốc kê đơn qua mạng Internet (chặn nút thêm vào giỏ đối với sản phẩm Rx trên Storefront).
  - Bắt buộc kiểm soát và lưu vết thông tin đơn thuốc bác sĩ tại quầy POS.

#### NFR-CMP-03 [`PROPOSED`]: Bảo vệ Dữ liệu Cá nhân Y tế & Khách hàng
- **Căn cứ:** Nghị định 13/2023/NĐ-CP của Chính phủ.
- **Tiêu chuẩn:** Dữ liệu hồ sơ bệnh nhân, lịch sử mua thuốc và thông tin tiền sử dị ứng được bảo mật phân quyền; nghiêm cấm trích xuất hoặc chia sẻ dữ liệu bệnh nhân cho mục đích thương mại ngoài phạm vi chăm sóc y tế.

---

### NHÓM 6: KHẢ NĂNG BẢO TRÌ & CHUẨN MỰC KIẾN TRÚC (MAINTAINABILITY)

#### NFR-MAI-01 [`VERIFIED`]: Khóa Chặt Ngăn xếp Công nghệ (Locked Architecture)
- **Tiêu chuẩn:** Dự án sử dụng thuần túy Java 17 LTS, Jakarta EE 10 (`jakarta.*`), Servlet/JSP (Model-2 MVC), JDBC thuần (Custom DAO) và MySQL 8.0. Tuyệt đối không cho phép đưa vào Spring Boot, Hibernate, JPA hoặc các framework SPA bên ngoài.

#### NFR-MAI-02 [`VERIFIED`]: Chuẩn mực Lập trình Giao diện (Zero-Scriptlet Rule)
- **Tiêu chuẩn:** 100% mã nguồn trong các file `.jsp` tại thư mục `web/WEB-INF/views/` không chứa bất kỳ khối Java Scriptlet nào (`<% ... %>`). Mọi logic điều kiện và lặp duyệt bắt buộc dùng JSTL Core tags (`<c:if>`, `<c:forEach>`) và Expression Language (EL).

#### NFR-MAI-03 [`VERIFIED`]: Mẫu Thiết kế PRG (Post-Redirect-Get)
- **Tiêu chuẩn:** 100% các thao tác gửi dữ liệu thay đổi trạng thái (POST) thành công đều phải sử dụng `response.sendRedirect(...)` để chống lỗi người dùng bấm F5 gây nộp trùng giao dịch.

---

## 5. BẢNG TỔNG HỢP & MA TRẬN ĐÁNH GIÁ ĐỊNH LƯỢNG NFR

| Mã NFR | Thuộc tính Chất lượng | Tiêu chí Định lượng (Metric) | Công cụ / Phương pháp Xác minh | Trạng thái |
|:---:|:---|:---|:---|:---:|
| **NFR-PERF-01** | Tốc độ quét mã vạch POS | $\le 500\text{ ms}$ trên mỗi lượt quét | Kiểm thử hiệu năng thực tế tại quầy | 🟢 `VERIFIED` |
| **NFR-PERF-02** | Thời gian phản hồi trang web | $\le 1.0\text{ s}$ tải trang danh mục | Chrome DevTools Network Tab | 🟢 `VERIFIED` |
| **NFR-PERF-03** | Khả năng chịu tải đồng thời | $\ge 50$ phiên làm việc đồng thời | Apache JMeter Load Test | 🟢 `VERIFIED` |
| **NFR-PERF-04** | Tốc độ báo cáo doanh thu | $\le 1.5\text{ s}$ cho 500.000 dòng dữ liệu | MySQL Explain Query Analyzer | 🟢 `VERIFIED` |
| **NFR-SEC-01** | Chống lỗi SQL Injection | 0 lỗ hổng (100% PreparedStatement) | SonarQube / Rà soát Code thủ công | 🟢 `VERIFIED` |
| **NFR-SEC-02** | Chống tấn công XSS | 100% output JSP được escape | Kiểm thử thâm nhập OWASP ZAP | 🟢 `VERIFIED` |
| **NFR-SEC-03** | Mã hóa mật khẩu người dùng | SHA-256 + Salt một chiều | Kiểm tra bảng `users` trong MySQL | 🟢 `VERIFIED` |
| **NFR-SEC-04** | Kiểm soát phân quyền RBAC | 100% chặn truy cập URL trái quyền | Kiểm thử ma trận phân quyền 4 vai trò | 🟢 `VERIFIED` |
| **NFR-SEC-05** | Hết hạn phiên làm việc | Tự động hủy sau 30 phút idle | Kiểm tra cấu hình `web.xml` / Tomcat | 🟢 `VERIFIED` |
| **NFR-SEC-06** | Xác thực chữ ký VNPAY | HMAC-SHA512 checksum khớp 100% | Kiểm thử callback sandbox VNPAY | 🟢 `VERIFIED` |
| **NFR-REL-01** | Tính toàn vẹn giao dịch | Rollback 100% khi có Exception | Unit Test mô phỏng lỗi ngắt kết nối | 🟢 `VERIFIED` |
| **NFR-REL-02** | Khóa chống bán đè tồn kho | 0 trường hợp tồn kho bị sai lệch | JMeter kiểm thử 2 request bán cùng lúc | 🟢 `VERIFIED` |
| **NFR-REL-03** | Ràng buộc không tồn âm | Tồn kho $\ge 0$ trong mọi tình huống | Kiểm thử biên (Boundary Value Test) | 🟢 `VERIFIED` |
| **NFR-USA-01** | Tiện ích quầy bán lẻ POS | Thao tác 1 chạm, hỗ trợ phím tắt | Kiểm thử chấp nhận người dùng (UAT) | 🟢 `VERIFIED` |
| **NFR-USA-02** | Ngôn ngữ & Định dạng | 100% Tiếng Việt, chuẩn VNĐ, ngày VN | Rà soát giao diện người dùng | 🟢 `VERIFIED` |
| **NFR-CMP-01** | Tuân thủ quy chuẩn GPP | Quản lý Lô, Hạn dùng, FEFO | Đối chiếu Thông tư 02/2018/TT-BYT | 🟢 `VERIFIED` |
| **NFR-CMP-02** | Kiểm soát thuốc kê đơn Rx | Cấm bán online thuốc Rx | Đối chiếu Luật Dược số 105/2016/QH13 | 🟢 `VERIFIED` |
| **NFR-MAI-01** | Tuân thủ Locked Tech Stack | 0 thư viện ngoài phạm vi cho phép | Rà soát `build.xml` và `lib/` | 🟢 `VERIFIED` |
| **NFR-MAI-02** | Cấm viết Scriptlet trong JSP | 0 khối thẻ `<% ... %>` trong views | Grep kiểm tra toàn bộ thư mục `web/` | 🟢 `VERIFIED` |

---

## 6. TÀI LIỆU LIÊN QUAN (RELATED DOCUMENTS)

- [`02_Requirement/01_BUSINESS_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/01_BUSINESS_REQUIREMENTS.md) — Yêu cầu nghiệp vụ nền tảng.
- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md) — Yêu cầu chức năng chi tiết.
- [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) & [`02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md) — Quy chuẩn điều hành kỹ thuật.
- [`05_Development/Pharma_Flow-main/rule.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/rule.md) — Quy tắc lập trình chi tiết của codebase.

---

## 7. CÁC VẤN ĐỀ CẦN XÁC NHẬN (OPEN QUESTIONS & DECISION POINTS)

| Mã Điểm | Vấn đề Phi Chức năng Cần Xác nhận | Đề xuất của Nhóm Kiến trúc (SA Proposal) | Trạng thái |
| :---: | :--- | :--- | :---: |
| **OQ-NFR-01** | **Thời hạn Lưu trữ Nhật ký Biến động Kho (`NFR-CMP-01`):** Bảng `inventory_movements` nên được lưu trữ trong bao lâu trước khi thực hiện nén hoặc lưu trữ lạnh (Cold Storage)? | Đề xuất: Giữ nguyên vẹn tối thiểu **3 năm** trong CSDL MySQL theo đúng quy định lưu vết hồ sơ thanh tra GPP của Bộ Y Tế. | `PENDING CONFIRMATION` |
| **OQ-NFR-02** | **Cơ chế Mã hóa Dữ liệu Nhạy cảm khi Lưu kho (Data Encryption at Rest):** Có cần mã hóa mức cột (Column-level encryption) cho số điện thoại và địa chỉ bệnh nhân không? | Đề xuất: Chưa áp dụng mã hóa cột trong v1.0 để đảm bảo tốc độ tìm kiếm nhanh tại quầy POS; thay vào đó bảo vệ bằng kiểm soát phân quyền RBAC nghiêm ngặt. | `PENDING CONFIRMATION` |
| **OQ-NFR-03** | **Cấu hình Giới hạn Tải Tệp Đơn thuốc:** Dung lượng tối đa cho tệp đơn thuốc đính kèm là bao nhiêu để không gây nghẽn băng thông máy chủ? | Đề xuất: Giới hạn tối đa **5 MB/tệp**, định dạng hỗ trợ: JPG, PNG, PDF. | `PENDING CONFIRMATION` |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu `03_NON_FUNCTIONAL_REQUIREMENTS.md` là cam kết chất lượng của đội ngũ phát triển đối với hệ thống PharmaFlow. Mọi kiểm thử chấp nhận hệ thống (UAT) phải đối chiếu trực tiếp với các tiêu chuẩn định lượng tại đây.
