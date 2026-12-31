# ĐẶC TẢ CÂU CHUYỆN NGƯỜI DÙNG HỆ THỐNG PHARMAFLOW (06_USER_STORIES)
### USER STORIES SPECIFICATION (USS)
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
##### Dự án: PharmaFlow — Smart Pharmacy Inventory & POS System

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| **MỤC THÔNG TIN** | **CHI TIẾT ĐẶC TẢ** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-REQ-USS-v1.0` |
| **Tên tài liệu** | Đặc tả Câu chuyện Người dùng Hệ thống PharmaFlow (06_USER_STORIES.md) |
| **Dự án (Project)** | PharmaFlow — Smart Inventory & POS Management System for Private Pharmacies |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 (FA26) |
| **Nhóm thực hiện** | Nhóm 03 (Group 3) |
| **Vai trò biên soạn** | Senior Business Analyst, Product Owner & Requirements Engineer |
| **Phiên bản (Version)** | v1.0 — Baseline Release |
| **Trạng thái phê duyệt** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Ngày phát hành** | 28/10/2026 |
| **Phạm vi tài liệu** | Toàn bộ các yêu cầu người dùng dưới góc nhìn 4 vai trò, ánh xạ trực tiếp sang BRQ, FR và RPM |
| **Tài liệu tham chiếu căn cứ** | 1. `01_Planning/01_Project_Overview.md`<br>2. `01_Planning/02_PROJECT_SCOPE.md`<br>3. `01_Planning/03_MODULE_LIST.md`<br>4. `00_police/01_README.md`<br>5. `00_police/02_AI_INSTRUCTIONS.md`<br>6. `00_police/03_PROJECT_RULES.md`<br>7. `00_police/04_DOCUMENT_RULES.md`<br>8. `00_police/05_CHANGE_MANAGEMENT.md`<br>9. `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>10. `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`<br>11. `02_Requirement/04_ROLES_PERMISSIONS.md`<br>12. `02_Requirement/05_BUSINESS_REQUIREMENTS.md`<br>13. `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`<br>14. Mã nguồn thực tế `05_Development/Pharma_Flow-main/` |
| **Tài liệu thiếu hụt (`[MISSING]`)** | - `03_Design/USER_FLOWS.md` (`[MISSING]`): Chưa có bản vẽ chi tiết các bước tương tác UI; khắc phục bằng cách căn cứ vào 7 luồng SWL và mã nguồn Controller.<br>- `02_Requirement/ACCEPTANCE_CRITERIA.md` (`[MISSING]`): Tiêu chí nghiệm thu chi tiết từng màn hình chưa ban hành; tài liệu này cung cấp các kịch bản chính và ngoại lệ làm tiền đề xây dựng. |

---

## 2. MỤC ĐÍCH & PHẠM VI (PURPOSE & SCOPE)

### 2.1. Mục đích Tài liệu
Tài liệu **User Stories Specification (USS)** này chuyển tải các mục tiêu kinh doanh cấp cao (Business Requirements) và các đặc tả kỹ thuật hệ thống (Functional Requirements) thành các câu chuyện người dùng (User Stories) súc tích, trực quan, lấy con người làm trung tâm. 

Tài liệu đóng vai trò là:
1. **Tiếng nói của Người dùng (Voice of the User):** Phản ánh chính xác nhu cầu công việc hàng ngày của từng vai trò (Chủ nhà thuốc, Dược sĩ quầy, Nhân viên giao hàng và Khách hàng).
2. **Kế hoạch Phát triển Sprint (Agile Product Backlog):** Cung cấp các đơn vị công việc độc lập, có thể ước lượng, có thể kiểm thử (INVEST Criteria) cho đội ngũ phát triển.
3. **Cơ sở Xây dựng Tiêu chí Nghiệm thu (Acceptance Criteria):** Cung cấp kịch bản chính (Main Flow) và kịch bản ngoại lệ (Exception Flows) để làm đầu vào cho việc biên soạn tài liệu `ACCEPTANCE_CRITERIA.md` và thiết kế kịch bản kiểm thử (Test Cases).

### 2.2. Phạm vi Nghiệp vụ
Bao quát toàn bộ **10 Epics nghiệp vụ** của hệ thống PharmaFlow tương ứng với 24 chức năng đã triển khai (`IN-SCOPE`), 3 chức năng triển khai một phần (`PARTIALLY IMPLEMENTED`) và 9 chức năng thuộc lộ trình mở rộng (`OUT-OF-SCOPE FOR v1.0`), bảo đảm không có bất kỳ câu chuyện nào nằm ngoài ranh giới đã quy định tại [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md).

---

## 3. CÁC VAI TRÒ NGƯỜI DÙNG ĐÃ XÁC MINH (USER ROLES)

Hệ thống PharmaFlow tuân thủ nghiêm ngặt 4 vai trò người dùng được lưu trữ chính thức trong cơ sở dữ liệu (`roles` table) và mã nguồn kiểm soát phiên (`AuthenController.java`):

```
┌────────────────────────────────────────────────────────────────────────┐
│                   HỆ THỐNG 4 VAI TRÒ NGƯỜI DÙNG PHARMAFLOW             │
├─────────┬──────────────────────┬───────────────────────────────────────┤
│ Mã Role │ Tên Vai trò Trong CSDL│ Mô tả Vị trí & Trách nhiệm Nghiệp vụ │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-01 │ CHU_QUAN_QUAN_TRI    │ Chủ nhà thuốc / Quản trị viên tối cao │
│         │ (Pharmacy Owner)     │ - Nắm giữ quyền lực tối cao về quản   │
│         │                      │   trị nhân sự và phân quyền.          │
│         │                      │ - Độc quyền duyệt đơn mua hàng (PO).  │
│         │                      │ - Độc quyền xem báo cáo tài chính,    │
│         │                      │   giá vốn, lãi gộp và chốt kiểm kê.   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-02 │ NHAN_VIEN            │ Dược sĩ / Nhân viên bán lẻ tại quầy   │
│         │ (Pharmacy Staff)     │ - Trực tiếp thao tác trên màn hình    │
│         │                      │   bán lẻ POS (quét barcode, thu tiền).│
│         │                      │ - Đối soát đơn thuốc kê đơn (Rx).     │
│         │                      │ - Nhập kho theo số lô và hạn dùng.    │
│         │                      │ - Tiếp nhận, đóng gói đơn online.     │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-03 │ NHAN_VIEN_GIAO_HANG  │ Nhân viên giao vận tận nơi (Shipper)  │
│         │ (Delivery Shipper)   │ - Nhận các đơn hàng online đã đóng gói│
│         │                      │ - Giao hàng tới tận tay người nhận.   │
│         │                      │ - Thu tiền mặt COD và hoàn thuốc về   │
│         │                      │   quầy nếu giao không thành công.     │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ ROLE-04 │ KHACH_HANG           │ Khách hàng / Bệnh nhân trực tuyến     │
│         │ (Online Customer)    │ - Tra cứu danh mục thuốc không kê đơn.│
│         │                      │ - Đặt hàng trực tuyến trên website.   │
│         │                      │ - Thanh toán online qua VNPAY/SePay.  │
│         │                      │ - Theo dõi hành trình đơn hàng.       │
└─────────┴──────────────────────┴───────────────────────────────────────┘
```

---

## 4. TIÊU CHUẨN SOẠN THẢO USER STORY (STORY WRITING STANDARDS)

### 4.1. Cấu trúc Phát biểu Chuẩn hóa
Mọi User Story trong PharmaFlow bắt buộc phải tuân theo cú pháp:
> **"Là một [Vai trò người dùng], tôi muốn [Hành động hoặc Tính năng mong muốn], để [Lợi ích hoặc Giá trị nghiệp vụ mang lại]."**

### 4.2. Bộ Tiêu chí INVEST
Mỗi User Story được xây dựng đáp ứng đầy đủ 6 nguyên tắc chất lượng Agile:
- **I (Independent - Độc lập):** Hạn chế tối đa sự ràng buộc chéo; có thể phân tách thành các task phát triển riêng biệt.
- **N (Negotiable - Có thể thương lượng):** Diễn đạt nhu cầu cốt lõi, không trói buộc vào một giải pháp giao diện cố định.
- **V (Valuable - Có giá trị):** Luôn chỉ rõ giá trị mang lại cho người dùng hoặc hiệu quả vận hành nhà thuốc.
- **E (Estimable - Có thể ước lượng):** Đủ rõ ràng để đội ngũ lập trình có thể ước lượng độ phức tạp (Story Points).
- **S (Small - Vừa vặn):** Quy mô nằm gọn trong một Sprint phát triển ngắn (1 đến 2 tuần).
- **T (Testable - Có thể kiểm thử):** Chứa đựng đầy đủ tiền điều kiện, luồng xử lý và ngoại lệ để QA viết kịch bản kiểm thử.

---

## 5. DANH MỤC EPICS & PHÂN HỆ NGHIỆP VỤ (EPICS & MODULES)

Hệ thống được tổ chức thành **10 Epics nghiệp vụ lớn**, bao trùm toàn bộ chuỗi giá trị vận hành nhà thuốc:

| Mã Epic | Tên Epic Nghiệp vụ | Phân hệ Tương ứng | Phạm vi Trách nhiệm |
| :---: | :--- | :---: | :--- |
| **EPIC-SYS** | Quản trị Hệ thống, Định danh & Phân quyền | `MOD-SYS` | Đăng ký, kích hoạt email, đăng nhập 4 vai trò, quản lý tài khoản nhân viên. |
| **EPIC-CAT** | Danh mục Dược phẩm & Nhà Cung Cấp | `MOD-CAT` | Quản lý sản phẩm, nhóm thuốc, phân loại Rx/OTC, hồ sơ nhà cung ứng. |
| **EPIC-PUR** | Mua hàng & Nhập kho theo Số Lô (SWL 2.4) | `MOD-PUR` | Lập PO, duyệt PO của Admin, tiếp nhận hàng theo Lô và HSD. |
| **EPIC-INV** | Quản trị Kho Dược, FEFO & Cảnh báo (SWL 2.5, 2.6, 2.7) | `MOD-INV` | Quản trị tồn kho 3 tầng, trạng thái lô, cảnh báo hạn dùng, điều chỉnh kho, kiểm kê. |
| **EPIC-POS** | Bán lẻ tại Quầy POS & Kiểm soát Rx (SWL 2.3) | `MOD-POS` | Bán hàng tốc độ cao, quét barcode, tự động nhặt lô FEFO, kiểm soát đơn thuốc Rx, thanh toán quầy. |
| **EPIC-ECO** | Cửa hàng Trực tuyến & Đặt hàng E-Commerce (SWL 2.1)| `MOD-ECO` | Xem sản phẩm OTC, chặn bán online thuốc Rx, giỏ hàng, giữ kho tự động, cổng thanh toán VNPAY/SePay. |
| **EPIC-FUL** | Điều phối Đóng gói & Giao vận Tận nơi (SWL 2.2) | `MOD-FUL` | Dược sĩ đóng gói đơn online, shipper nhận đơn, giao hàng COD, xử lý hoàn kho khi giao thất bại. |
| **EPIC-REP** | Báo cáo Quản trị & Phân tích Kinh doanh | `MOD-REP` | Dashboard doanh thu, báo cáo lãi gộp, báo cáo giá vốn lô xuất bán, giá trị tồn kho. |
| **EPIC-CRM** | Chăm sóc Khách hàng & Hồ sơ Bệnh nhân | `MOD-CRM` | Tra cứu khách hàng quầy, lịch sử mua hàng, tích điểm thành viên, lưu tiền sử dị ứng thuốc. |
| **EPIC-EXT** | Mở rộng Tuân thủ GPP, Liên thông Cổng Dược & AI | `MOD-EXT` | Cảnh báo tương tác thuốc DDI, dự báo nhu cầu bằng AI, đồng bộ Cổng Dược Quốc Gia DAV (Phase 2). |

---

## 6. BẢNG TRA CỨU NHANH CÂU CHUYỆN NGƯỜI DÙNG (USER STORY CATALOG)

| Mã Story | Tên Câu chuyện Người dùng | Epic / Module | Vai trò Tác nhân | Mức độ Ưu tiên | Trạng thái Triển khai |
| :---: | :--- | :---: | :---: | :---: | :---: |
| **US-SYS-01** | Đăng ký tài khoản khách hàng trực tuyến | `EPIC-SYS` | Khách hàng | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-SYS-02** | Xác thực tài khoản qua liên kết email | `EPIC-SYS` | Khách hàng | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-SYS-03** | Đăng nhập đa vai trò và phân quyền điều hướng | `EPIC-SYS` | Tất cả 4 vai trò | MUST HAVE | 🟢 `VERIFIED` |
| **US-SYS-04** | Đặt lại mật khẩu an toàn qua email | `EPIC-SYS` | Khách hàng / Nhân viên | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-SYS-05** | Quản lý và phân quyền tài khoản nhân viên | `EPIC-SYS` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-CAT-01** | Quản lý danh mục nhóm dược phẩm | `EPIC-CAT` | Chủ nhà thuốc | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-CAT-02** | Khai báo thông tin dược phẩm và phân loại Rx | `EPIC-CAT` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-CAT-03** | Quản lý hồ sơ đối tác nhà cung cấp | `EPIC-CAT` | Chủ nhà thuốc | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-PUR-01** | Đề xuất đơn đặt hàng mua (Draft PO) | `EPIC-PUR` | Dược sĩ quầy | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-PUR-02** | Phê duyệt chính thức đơn đặt hàng mua | `EPIC-PUR` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-PUR-03** | Nhập kho hàng hóa theo Số lô và Hạn dùng | `EPIC-PUR` | Dược sĩ quầy | MUST HAVE | 🟢 `VERIFIED` |
| **US-INV-01** | Theo dõi tồn kho 3 tầng theo thời gian thực | `EPIC-INV` | Chủ tiệm / Dược sĩ | MUST HAVE | 🟢 `VERIFIED` |
| **US-INV-02** | Quản lý trạng thái và vòng đời lô thuốc | `EPIC-INV` | Chủ tiệm / Dược sĩ | MUST HAVE | 🟢 `VERIFIED` |
| **US-INV-03** | Nhận cảnh báo thuốc cận hạn và tồn kho thấp | `EPIC-INV` | Chủ tiệm / Dược sĩ | MUST HAVE | 🟢 `VERIFIED` |
| **US-INV-04** | Điều chỉnh số lượng tồn kho có ghi nhận lý do | `EPIC-INV` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-INV-05** | Thực hiện kiểm kê kho và cân đối chênh lệch | `EPIC-INV` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-POS-01** | Bán lẻ tại quầy bằng thao tác quét mã vạch | `EPIC-POS` | Dược sĩ quầy | MUST HAVE | 🟢 `VERIFIED` |
| **US-POS-02** | Tự động phân bổ lô xuất kho theo hạn gần (FEFO) | `EPIC-POS` | Dược sĩ quầy | MUST HAVE | 🟢 `VERIFIED` |
| **US-POS-03** | Bắt buộc đối soát đơn thuốc khi bán thuốc Rx | `EPIC-POS` | Dược sĩ quầy | MUST HAVE | 🟡 `PARTIALLY IMPLEMENTED` |
| **US-POS-04** | Thanh toán tiền mặt và chuyển khoản VietQR | `EPIC-POS` | Dược sĩ quầy | MUST HAVE | 🟢 `VERIFIED` |
| **US-POS-05** | In biên lai bán lẻ chứa thông tin Lô và HSD | `EPIC-POS` | Dược sĩ quầy | SHOULD HAVE | 🟡 `PARTIALLY IMPLEMENTED` |
| **US-ECO-01** | Tìm kiếm sản phẩm và xem cảnh báo thuốc kê đơn | `EPIC-ECO` | Khách hàng | MUST HAVE | 🟢 `VERIFIED` |
| **US-ECO-02** | Quản lý giỏ hàng mua sắm trực tuyến | `EPIC-ECO` | Khách hàng | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-ECO-03** | Đặt hàng online và tự động giữ chỗ tồn kho | `EPIC-ECO` | Khách hàng | MUST HAVE | 🟢 `VERIFIED` |
| **US-ECO-04** | Thanh toán trực tuyến an toàn qua VNPAY / SePay | `EPIC-ECO` | Khách hàng | MUST HAVE | 🟢 `VERIFIED` |
| **US-FUL-01** | Tiếp nhận và đóng gói đơn hàng trực tuyến | `EPIC-FUL` | Dược sĩ quầy | MUST HAVE | 🟢 `VERIFIED` |
| **US-FUL-02** | Shipper tiếp nhận đơn và giao hàng tận nơi | `EPIC-FUL` | Shipper | MUST HAVE | 🟢 `VERIFIED` |
| **US-FUL-03** | Cập nhật kết quả giao hàng và hoàn kho khi thất bại | `EPIC-FUL` | Shipper / Dược sĩ | MUST HAVE | 🟢 `VERIFIED` |
| **US-REP-01** | Theo dõi bảng điều khiển doanh số hôm nay | `EPIC-REP` | Chủ nhà thuốc | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-REP-02** | Phân tích doanh thu và lợi nhuận gộp theo lô | `EPIC-REP` | Chủ nhà thuốc | MUST HAVE | 🟢 `VERIFIED` |
| **US-CRM-01** | Tra cứu thông tin và lịch sử mua của khách tại quầy | `EPIC-CRM` | Dược sĩ quầy | SHOULD HAVE | 🟢 `VERIFIED` |
| **US-CRM-02** | Tích điểm thành viên và đổi quà chiết khấu | `EPIC-CRM` | Khách hàng / Dược sĩ | COULD HAVE | 🟡 `PARTIALLY IMPLEMENTED` |
| **US-EXT-01** | Cảnh báo tương tác thuốc bất lợi (DDI) | `EPIC-EXT` | Dược sĩ quầy | WON'T HAVE | 🔴 `PROPOSED / OUT-OF-SCOPE` |
| **US-EXT-02** | Đồng bộ hóa đơn lên Cổng Dược Quốc Gia (DAV) | `EPIC-EXT` | Chủ nhà thuốc | COULD HAVE | 🔴 `PROPOSED / OUT-OF-SCOPE` |
| **US-EXT-03** | Dự báo số lượng đặt mua hàng PO bằng AI | `EPIC-EXT` | Chủ nhà thuốc | WON'T HAVE | 🔴 `PROPOSED / OUT-OF-SCOPE` |

---

## 7. CHI TIẾT CÂU CHUYỆN NGƯỜI DÙNG (USER STORY DETAILS)

---

### PHÂN HỆ 01: QUẢN TRỊ HỆ THỐNG, ĐỊNH DANH & PHÂN QUYỀN (EPIC-SYS)

#### US-SYS-01: Đăng ký tài khoản khách hàng trực tuyến
- **Story ID:** `US-SYS-01`
- **Story Name:** Đăng ký tài khoản người mua thuốc trực tuyến
- **Epic / Module:** `EPIC-SYS` / `MOD-SYS`
- **User Role:** `KHACH_HANG` (Khách hàng vãng lai)
- **User Story Statement:**
  > *"Là một khách hàng mới, tôi muốn đăng ký tài khoản bằng email, số điện thoại và mật khẩu, để có thể lưu địa chỉ nhận hàng và đặt mua các sản phẩm chăm sóc sức khỏe trên website."*
- **Business Value:** Mở rộng tệp khách hàng số, thu thập dữ liệu liên hệ phục vụ giao vận và chăm sóc khách hàng.
- **Related BRQ ID:** [`BRQ-002`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-002-xác-thực-người-dùng--kích-hoạt-tài-khoản-an-toàn)
- **Related FR ID:** `FR-SYS-01`
- **Preconditions:** Khách hàng truy cập trang chủ và nhấn liên kết "Đăng ký".
- **Main Scenario:**
  1. Khách hàng nhập Họ tên, Email, Số điện thoại và Mật khẩu (thỏa mãn tối thiểu 8 ký tự, có chữ hoa, chữ thường và chữ số).
  2. Bấm "Tạo tài khoản".
  3. Hệ thống kiểm tra dữ liệu: Email và SĐT chưa từng tồn tại trong CSDL.
  4. Hệ thống băm mật khẩu bằng Salted SHA-256, lưu tài khoản với trạng thái `INACTIVE` và tạo mã xác thực gửi qua email.
  5. Màn hình hiển thị thông báo hướng dẫn mở hộp thư để kích hoạt tài khoản.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Email hoặc SĐT đã tồn tại):* Hệ thống báo lỗi "Email hoặc số điện thoại đã được đăng ký, vui lòng đăng nhập hoặc sử dụng tính năng quên mật khẩu".
  - *Ngoại lệ 2 (Mật khẩu yếu):* Hệ thống hiển thị cảnh báo yêu cầu bổ sung ký tự viết hoa hoặc chữ số.
- **Priority:** `SHOULD HAVE`
- **Dependencies:** Cấu hình SMTP gửi mail.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development/Pharma_Flow-main` (`AuthenController.java`, `UserDAO.java`, `register.jsp`).

#### US-SYS-03: Đăng nhập đa vai trò và phân quyền điều hướng
- **Story ID:** `US-SYS-03`
- **Story Name:** Đăng nhập xác thực và phân quyền truy cập theo vai trò
- **Epic / Module:** `EPIC-SYS` / `MOD-SYS`
- **User Role:** Tất cả 4 vai trò (`CHU_QUAN_QUAN_TRI`, `NHAN_VIEN`, `NHAN_VIEN_GIAO_HANG`, `KHACH_HANG`)
- **User Story Statement:**
  > *"Là một người dùng hệ thống, tôi muốn đăng nhập bằng tài khoản và mật khẩu của mình, để truy cập đúng các tính năng làm việc tương ứng với vị trí công việc của tôi."*
- **Business Value:** Đảm bảo nguyên tắc bảo mật phân quyền (RBAC), bảo vệ dữ liệu giá vốn và báo cáo doanh thu khỏi các truy cập trái phép.
- **Related BRQ ID:** [`BRQ-001`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-001-phân-quyền-truy-cập-dựa-trên-vai-trò-nghiêm-ngặt-strict-rbac), [`BRQ-003`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-003-bảo-vệ-mật-khẩu--kiểm-soát-phiên-làm-việc-quầy)
- **Related FR ID:** `FR-SYS-03`
- **Preconditions:** Người dùng đã có tài khoản đang ở trạng thái `ACTIVE`.
- **Main Scenario:**
  1. Người dùng nhập Email và Mật khẩu tại màn hình đăng nhập.
  2. Bấm "Đăng nhập".
  3. Hệ thống xác thực mật khẩu băm, thiết lập Session và kiểm tra quyền hạn (`role_name`).
  4. Hệ thống tự động chuyển hướng đến đúng không gian làm việc:
     - `CHU_QUAN_QUAN_TRI` $\rightarrow$ Bảng điều khiển Quản trị (`/admin/dashboard`).
     - `NHAN_VIEN` $\rightarrow$ Giao diện bán lẻ POS (`/pos/dashboard`).
     - `NHAN_VIEN_GIAO_HANG` $\rightarrow$ Danh sách đơn giao hàng (`/shipper/delivery-list`).
     - `KHACH_HANG` $\rightarrow$ Trang chủ mua sắm trực tuyến (`/home`).
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Sai thông tin đăng nhập):* Hệ thống thông báo "Tên đăng nhập hoặc mật khẩu không chính xác".
  - *Ngoại lệ 2 (Tài khoản bị khóa):* Nếu `status = 'INACTIVE'`, hệ thống chặn đăng nhập và báo "Tài khoản của bạn đã bị vô hiệu hóa, vui lòng liên hệ Quản lý".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `users`, `roles`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development/Pharma_Flow-main` (`AuthenController.java`, `UserDAO.java`, `login.jsp`).

#### US-SYS-05: Quản lý và phân quyền tài khoản nhân viên
- **Story ID:** `US-SYS-05`
- **Story Name:** Chủ nhà thuốc quản lý tài khoản và phân vai nhân sự
- **Epic / Module:** `EPIC-SYS` / `MOD-SYS`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn tạo tài khoản, gán vai trò nhân viên quầy hoặc nhân viên giao hàng, và khóa tài khoản khi nhân sự nghỉ việc, để kiểm soát chặt chẽ quyền truy cập vào hệ thống."*
- **Business Value:** Quản trị nhân sự nội bộ an toàn, bảo vệ dữ liệu khi có biến động nhân sự.
- **Related BRQ ID:** [`BRQ-001`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-001-phân-quyền-truy-cập-dựa-trên-vai-trò-nghiêm-ngặt-strict-rbac)
- **Related FR ID:** `FR-SYS-05`
- **Preconditions:** Đăng nhập với vai trò `CHU_QUAN_QUAN_TRI`.
- **Main Scenario:**
  1. Chủ nhà thuốc vào trang "Quản lý nhân viên".
  2. Bấm "Thêm nhân viên mới", điền Họ tên, Email, SĐT, chọn vai trò (`NHAN_VIEN` hoặc `NHAN_VIEN_GIAO_HANG`).
  3. Bấm "Lưu". Hệ thống tạo tài khoản, sinh mật khẩu tạm thời và gửi thông tin về email nhân viên.
  4. Khi cần, Chủ tiệm có thể nhấn nút "Khóa tài khoản" để lập tức ngăn chặn nhân viên đó đăng nhập.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Nhân viên cố truy cập trang này):* Nếu người dùng có vai trò `NHAN_VIEN` cố truy cập đường dẫn `/admin/staff-accounts`, hệ thống tự động redirect về trang chủ và ghi log từ chối quyền.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `staff_profiles`, `users`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`StaffAccountServlet.java`, `StaffAccountDAO.java`).

---

### PHÂN HỆ 02: QUẢN LÝ DANH MỤC DƯỢC PHẨM & NHÀ CUNG CẤP (EPIC-CAT)

#### US-CAT-02: Khai báo thông tin dược phẩm và phân loại Rx
- **Story ID:** `US-CAT-02`
- **Story Name:** Khai báo thông tin thuốc và phân định nhóm thuốc kê đơn
- **Epic / Module:** `EPIC-CAT` / `MOD-CAT`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn thêm mới và phân loại rõ ràng từng sản phẩm thuốc là kê đơn (Rx) hay không kê đơn (OTC), để hệ thống tự động áp dụng các quy tắc kiểm soát bán hàng hợp pháp."*
- **Business Value:** Đảm bảo tuân thủ tuyệt đối Luật Dược 2016, thiết lập cơ sở dữ liệu gốc chuẩn xác cho việc bán lẻ và kiểm soát đơn thuốc.
- **Related BRQ ID:** [`BRQ-004`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-004-phân-loại-pháp-lý-dược-phẩm-bắt-buộc-rx-vs-otc-classification), [`BRQ-006`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-006-mã-định-danh-duy-nhất--quét-barcode-tốc-độ-cao), [`BRQ-007`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-007-bảo-toàn-lịch-sử-dược-phẩm-không-xóa-cứng)
- **Related FR ID:** `FR-CAT-02`
- **Preconditions:** Đăng nhập với vai trò `CHU_QUAN_QUAN_TRI`.
- **Main Scenario:**
  1. Chủ nhà thuốc vào màn hình "Quản lý sản phẩm" $\rightarrow$ Bấm "Thêm sản phẩm".
  2. Điền Tên thuốc, Hoạt chất, Hàm lượng, Barcode, SKU, Đơn vị tính cơ sở (`base_unit`), Giá niêm yết bán lẻ.
  3. Bắt buộc chọn Phân loại: `KHONG_KE_DON` (OTC), `KE_DON` (Rx) hoặc `HAN_CHE`.
  4. Bấm "Lưu". Hệ thống kiểm tra tính duy nhất của Barcode và SKU, sau đó lưu vào bảng `products`.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Trùng mã Barcode/SKU):* Hệ thống báo lỗi "Mã Barcode hoặc SKU đã tồn tại trên sản phẩm khác".
  - *Ngoại lệ 2 (Xóa thuốc đã có giao dịch):* Khi bấm xóa, hệ thống chuyển trạng thái sang `NGUNG_HOAT_DONG` (Soft Delete), không xóa vật lý khỏi CSDL.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `products`, `categories`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`AdminServlet.java`, `ProductDAO.java`).

---

### PHÂN HỆ 03: MUA HÀNG & NHẬP KHO THEO SỐ LÔ (EPIC-PUR)

#### US-PUR-02: Phê duyệt chính thức đơn đặt hàng mua (PO)
- **Story ID:** `US-PUR-02`
- **Story Name:** Chủ nhà thuốc phê duyệt đơn mua hàng gửi nhà cung cấp
- **Epic / Module:** `EPIC-PUR` / `MOD-PUR`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn xem xét và duyệt các đơn mua hàng (PO) do nhân viên đề xuất, để kiểm soát chặt chẽ ngân sách và dòng tiền nhập hàng của cơ sở."*
- **Business Value:** Ngăn ngừa việc nhập thừa thuốc gây ứ đọng vốn hoặc đặt hàng sai lệch thẩm quyền.
- **Related BRQ ID:** [`BRQ-009`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-009-phân-quyền-phê-duyệt-đơn-đặt-hàng-chính-thức-po-approval)
- **Related FR ID:** `FR-PUR-01`
- **Preconditions:** Có ít nhất một đơn PO ở trạng thái `BAN_NHAP` (Draft).
- **Main Scenario:**
  1. Chủ nhà thuốc mở danh sách "Đơn đặt hàng PO".
  2. Mở chi tiết đơn bản nháp, kiểm tra danh mục thuốc, số lượng đặt, đơn giá và tổng giá trị đơn hàng.
  3. Bấm "Phê duyệt đơn hàng".
  4. Hệ thống cập nhật trạng thái đơn sang `DA_DAT_HANG`, ghi nhận thời gian và người duyệt.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Nhân viên bấm duyệt):* Giao diện nhân viên quầy không hiển thị nút phê duyệt. Nếu cố gửi request, Servlet chặn với mã lỗi `FORBIDDEN`.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `purchase_orders`, `purchase_order_items`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`PurchaseOrderServlet.java`, `PurchaseOrderDAO.java`).

#### US-PUR-03: Nhập kho hàng hóa theo Số lô và Hạn dùng
- **Story ID:** `US-PUR-03`
- **Story Name:** Tiếp nhận hàng nhập kho theo số lô sản xuất và hạn sử dụng
- **Epic / Module:** `EPIC-PUR` / `MOD-PUR`
- **User Role:** `NHAN_VIEN` / `CHU_QUAN_QUAN_TRI`
- **User Story Statement:**
  > *"Là một dược sĩ nhận hàng, tôi muốn ghi nhận chính xác Số lô sản xuất, Ngày sản xuất, Hạn dùng và Số lượng thực nhận của từng đợt thuốc giao, để đảm bảo nguồn gốc xuất xứ và phục vụ quản lý xuất kho theo FEFO."*
- **Business Value:** Đáp ứng 100% tiêu chuẩn GPP của Bộ Y Tế về quản lý thuốc theo số lô; tạo dữ liệu cho thuật toán phân bổ hàng cận hạn.
- **Related BRQ ID:** [`BRQ-011`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-011-bắt-buộc-quản-lý-nhập-kho-theo-số-lô--hạn-dùng), [`BRQ-012`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-012-kiểm-soát-hạn-dùng-tối-thiểu-khi-tiếp-nhận-hàng)
- **Related FR ID:** `FR-PUR-02`
- **Preconditions:** Đơn hàng từ nhà cung cấp đã được giao tới quầy.
- **Main Scenario:**
  1. Dược sĩ vào màn hình "Tạo phiếu nhập kho" (từ PO hoặc nhập tự do).
  2. Chọn thuốc, nhập Số lô (`batch_number`), Hạn dùng (`expiry_date`), Số lượng thực nhận, Giá vốn nhập (`cost_price`).
  3. Bấm "Xác nhận nhập kho".
  4. Hệ thống kiểm tra: hạn dùng phải lớn hơn ngày nhập hiện tại.
  5. Hệ thống tạo bản ghi `goods_receipts`, tạo/cập nhật `inventory_batches`, tăng số lượng `on_hand_quantity` và tự động ghi nhật ký `inventory_movements` loại `NHAP_KHO`.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Thuốc đã hết hạn):* Nếu nhập hạn dùng nhỏ hơn hoặc bằng ngày hiện tại, hệ thống từ chối và báo lỗi "Không thể nhập kho thuốc đã quá hạn sử dụng".
  - *Ngoại lệ 2 (Hạn dùng dưới 6 tháng):* Hệ thống hiển thị cảnh báo vàng "Lô thuốc có hạn dùng dưới 180 ngày, cần xác nhận đặc cách".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `goods_receipts`, `inventory_batches`, `inventory_movements`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`GoodsReceiptServlet.java`, `GoodsReceiptDAO.java`).

---

### PHÂN HỆ 04: QUẢN TRỊ KHO DƯỢC & CÂN ĐỐI FEFO (EPIC-INV)

#### US-INV-01: Theo dõi tồn kho 3 tầng theo thời gian thực
- **Story ID:** `US-INV-01`
- **Story Name:** Quản trị tồn kho 3 tầng chống bán trùng hàng đa kênh
- **Epic / Module:** `EPIC-INV` / `MOD-INV`
- **User Role:** `CHU_QUAN_QUAN_TRI` / `NHAN_VIEN`
- **User Story Statement:**
  > *"Là một người quản lý kho, tôi muốn xem rõ ràng số lượng Tồn thực tế trong kho (On-hand), Tồn giữ chỗ cho đơn online (Reserved) và Tồn khả dụng có thể bán (Available), để biết chính xác năng lực cung ứng mà không lo bán trùng hàng."*
- **Business Value:** Giải quyết dứt điểm tình trạng quầy thuốc bán mất hàng đã được khách online đặt thành công.
- **Related BRQ ID:** [`BRQ-016`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-016-nghiêm-cấm-tồn-kho-âm-non-negative-stock-rule), [`BRQ-017`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-017-mô-hình-tồn-kho-3-tầng-đa-kênh-three-tier-stock-engine)
- **Related FR ID:** `FR-INV-01`
- **Preconditions:** Người dùng truy cập danh sách kho dược.
- **Main Scenario:**
  1. Mở trang "Quản lý tồn kho".
  2. Bảng hiển thị danh sách sản phẩm với 3 cột số lượng:
     - `On-Hand Quantity`: Số hộp thuốc thực tế đang nằm trên kệ quầy.
     - `Reserved Quantity`: Số hộp thuốc đang đóng gói chờ giao cho đơn online.
     - `Available Quantity`: $\text{On-Hand} - \text{Reserved}$ (số lượng thực sự có thể bán tại POS hoặc thêm vào giỏ web).
  3. Khi có đơn online đặt, `Reserved` tăng ngay lập tức; khi POS bán, `On-Hand` giảm ngay lập tức.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Yêu cầu bán vượt Available):* Hệ thống chặn ngay lập tức, thông báo "Số lượng khả dụng không đủ để bán".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `inventory_batches`, `inventory_reservations`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`InventoryServlet.java`, `InventoryDAO.java`).

#### US-INV-03: Nhận cảnh báo thuốc cận hạn và tồn kho thấp
- **Story ID:** `US-INV-03`
- **Story Name:** Cảnh báo sớm lô thuốc cận hạn sử dụng và tồn kho chạm đáy
- **Epic / Module:** `EPIC-INV` / `MOD-INV`
- **User Role:** `CHU_QUAN_QUAN_TRI` / `NHAN_VIEN`
- **User Story Statement:**
  > *"Là một dược sĩ, tôi muốn nhận được cảnh báo sớm về các lô thuốc sắp hết hạn (30, 60, 90 ngày) và các sản phẩm sắp hết hàng, để chủ động lên kế hoạch xả hàng hoặc lập đơn đặt mua kịp thời."*
- **Business Value:** Giảm 85% giá trị thuốc phải tiêu hủy do hết hạn, chống đứt gãy nguồn cung thuốc thiết yếu.
- **Related BRQ ID:** [`BRQ-010`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-010-tự-động-gợi-ý-đặt-hàng-khi-chạm-ngưỡng-an-toàn), [`BRQ-015`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-015-nghiêm-cấm-xuất-bán-thuốc-đã-quá-hạn-sử-dụng), [`BRQ-032`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-032-cảnh-báo-tức-thời-về-thuốc-cận-hạn-và-tồn-kho-đáy)
- **Related FR ID:** `FR-INV-03`
- **Preconditions:** Thuốc trong kho có hạn dùng tiệm cận ngưỡng cảnh báo đã cấu hình.
- **Main Scenario:**
  1. Người dùng mở trang chủ hoặc bảng điều khiển kho.
  2. Hệ thống hiển thị badge cảnh báo đỏ/vàng trên thanh công cụ.
  3. Bấm vào danh sách cảnh báo: xem rõ danh sách lô thuốc sắp hết hạn (tên thuốc, số lô, ngày hết hạn, số ngày còn lại) và danh sách mặt hàng có `available_quantity <= min_stock_alert`.
  4. Nếu lô thuốc đã quá hạn (`expiry_date <= CURRENT_DATE`), hệ thống tự động đổi trạng thái sang `HET_HAN` và khóa không cho bán.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Chủ tiệm chỉnh ngưỡng cảnh báo):* Chỉ có `CHU_QUAN_QUAN_TRI` mới có quyền lưu thay đổi số ngày cảnh báo (ví dụ đổi từ 30 ngày lên 60 ngày) tại trang `/admin/inventory-alerts?action=settings`.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `inventory_alert_settings`, `inventory_batches`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`InventoryAlertServlet.java`, `InventoryAlertDAO.java`).

#### US-INV-05: Thực hiện kiểm kê kho và cân đối chênh lệch
- **Story ID:** `US-INV-05`
- **Story Name:** Quy trình kiểm kê kho và duyệt cân bằng chênh lệch sổ sách
- **Epic / Module:** `EPIC-INV` / `MOD-INV`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ trì), `NHAN_VIEN` (Kiểm đếm)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn tạo đợt kiểm kê, cho nhân viên đếm thực tế số lượng từng lô và tự động đối soát chênh lệch, để phê duyệt cân đối lại số liệu kho và truy cứu trách nhiệm hao hụt."*
- **Business Value:** Minh bạch hóa tài sản kho, giảm tỷ lệ sai lệch kiểm kê định kỳ xuống dưới 0.5% tổng giá trị kho.
- **Related BRQ ID:** [`BRQ-018`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-018-nhật-ký-kiểm-toán-biến-động-kho-toàn-vẹn-immutable-audit-trail), [`BRQ-020`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-020-thẩm-quyền-phê-duyệt-cân-đối-chênh-lệch-sau-kiểm-kê)
- **Related FR ID:** `FR-INV-05`
- **Preconditions:** Đăng nhập với vai trò `CHU_QUAN_QUAN_TRI`.
- **Main Scenario:**
  1. Chủ tiệm tạo đợt kiểm kê mới ở trạng thái `BAN_NHAP`, bấm "Bắt đầu kiểm kê" $\rightarrow$ Hệ thống chụp snapshot số liệu tồn kho toàn bộ các lô và chuyển trạng thái `DANG_KIEM_KE`.
  2. Nhân viên đếm thuốc thực tế trên kệ và nhập số lượng đếm vào phiếu kiểm kê.
  3. Hệ thống tự động tính toán chênh lệch ($\text{Lệch} = \text{Đếm thực tế} - \text{Tồn phần mềm}$).
  4. Chủ tiệm xem xét chênh lệch, nhập giải trình và bấm "Hoàn tất kiểm kê".
  5. Hệ thống khóa các lô liên quan, cập nhật lại số lượng `on_hand_quantity` theo số đếm thực tế và tự động ghi nhật ký `DIEU_CHINH_KIEM_KE` vào `inventory_movements`.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Lô đang có hàng giữ chỗ online):* Nếu số lượng đếm thực tế nhỏ hơn số lượng đang giữ chỗ online (`actual_quantity < reserved_quantity`), hệ thống từ chối hoàn tất để tránh làm hỏng đơn online đang đóng gói.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `stocktakes`, `stocktake_items`, `inventory_batches`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`StocktakeServlet.java`, `StocktakeDAO.java`).

---

### PHÂN HỆ 05: BÁN LẺ TẠI QUẦY POS & KIỂM SOÁT ĐƠN THUỐC (EPIC-POS)

#### US-POS-01: Bán lẻ tại quầy bằng thao tác quét mã vạch
- **Story ID:** `US-POS-01`
- **Story Name:** Bán thuốc tại quầy nhanh chóng bằng máy quét barcode
- **Epic / Module:** `EPIC-POS` / `MOD-POS`
- **User Role:** `NHAN_VIEN` (Dược sĩ bán quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, tôi muốn dùng máy quét mã vạch để thêm sản phẩm vào giỏ hàng POS chỉ với một lần quét, để phục vụ khách hàng nhanh chóng và không bị nhầm lẫn thuốc."*
- **Business Value:** Rút ngắn thời gian phục vụ giao dịch xuống dưới 20 giây/đơn, triệt tiêu lỗi bán nhầm biệt dược.
- **Related BRQ ID:** [`BRQ-006`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-006-mã-định-danh-duy-nhất--quét-barcode-tốc-độ-cao), [`BRQ-021`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-021-bán-lẻ-tốc-độ-cao-qua-giao-diện-quầy-pos), [`BRQ-022`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-022-khóa-quyền-tự-ý-thay-đổi-đơn-giá-bán-tại-quầy)
- **Related FR ID:** `FR-POS-01`
- **Preconditions:** Dược sĩ mở giao diện bán hàng tại quầy (`/pos/dashboard`).
- **Main Scenario:**
  1. Dược sĩ cầm máy quét barcode quét mã vạch trên hộp thuốc.
  2. Hệ thống tìm kiếm theo barcode, kiểm tra thuốc đang hoạt động và có tồn khả dụng $> 0$.
  3. Sản phẩm tự động được thêm vào giỏ bán hàng POS với số lượng 1 và đơn giá niêm yết (trường giá bị khóa, dược sĩ không thể tự sửa).
  4. Dược sĩ có thể tăng giảm số lượng hoặc quét tiếp các mặt hàng khác.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Mã vạch không tồn tại):* Hệ thống phát âm thanh cảnh báo và hiển thị thông báo "Không tìm thấy sản phẩm có mã vạch tương ứng".
  - *Ngoại lệ 2 (Hết hàng tồn khả dụng):* Hệ thống thông báo "Sản phẩm đã hết hàng tồn kho khả dụng để bán".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `products`, `inventory_batches`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`PosServlet.java`, `PosDAO.java`).

#### US-POS-02: Tự động phân bổ lô xuất kho theo hạn gần (FEFO)
- **Story ID:** `US-POS-02`
- **Story Name:** Hệ thống tự động chọn lô thuốc có hạn dùng sớm nhất để xuất kho
- **Epic / Module:** `EPIC-POS` / `MOD-POS`
- **User Role:** `NHAN_VIEN` (Dược sĩ bán quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, tôi muốn hệ thống tự động trừ tồn kho từ các lô có hạn dùng gần nhất (FEFO), để tôi không phải mất thời gian tra cứu hạn dùng thủ công mà vẫn đảm bảo thuốc cận hạn được bán trước."*
- **Business Value:** Tự động hóa hoàn toàn quy tắc dược học FEFO, ngăn chặn việc thuốc cũ bị bỏ quên trong góc tủ.
- **Related BRQ ID:** [`BRQ-013`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-013-tính-giá-vốn-hàng-bán-cogs-theo-lô-thực-tế-xuất-kho), [`BRQ-014`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-014-nguyên-tắc-xuất-kho-fefo-tự-động-tuyệt-đối)
- **Related FR ID:** `FR-POS-02`
- **Preconditions:** Khách hàng đồng ý mua các mặt hàng trong giỏ POS.
- **Main Scenario:**
  1. Khi bấm thanh toán, hệ thống thực thi truy vấn tìm các lô thuốc khả dụng của sản phẩm theo thứ tự `expiry_date ASC, batch_id ASC`.
  2. Nếu số lượng mua cần trừ qua nhiều lô (ví dụ lô 1 còn 2 hộp, khách mua 5 hộp $\rightarrow$ trừ 2 hộp lô 1 và 3 hộp lô 2), hệ thống tự động bóc tách số lượng tương ứng.
  3. Ghi nhận chi tiết từng lô bị trừ vào bảng `sale_item_batch_allocations` kèm giá vốn thực tế của chính lô đó.
  4. Trừ trực tiếp `on_hand_quantity` của các lô tương ứng và ghi log `BAN_TAI_QUAY` vào `inventory_movements`.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Lô đã hết hạn):* Các lô có trạng thái `HET_HAN` hoặc `BI_KHOA` bị bỏ qua hoàn toàn, không bao giờ được đưa vào thuật toán phân bổ.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `sale_item_batch_allocations`, `inventory_batches`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`PosDAO.java:35`, `SaleItemBatchAllocation.java`).

#### US-POS-03: Bắt buộc đối soát đơn thuốc khi bán thuốc Rx
- **Story ID:** `US-POS-03`
- **Story Name:** Kiểm soát thông tin đơn thuốc bác sĩ khi bán thuốc kê đơn tại quầy
- **Epic / Module:** `EPIC-POS` / `MOD-POS`
- **User Role:** `NHAN_VIEN` (Dược sĩ bán quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, khi bán thuốc thuộc nhóm kê đơn (Rx), tôi muốn hệ thống yêu cầu ghi nhận tên bác sĩ và cơ sở khám bệnh, để đảm bảo tuân thủ đúng quy định pháp luật dược về bán thuốc theo đơn."*
- **Business Value:** Đảm bảo 100% giao dịch thuốc Rx có hồ sơ đối soát hợp pháp, loại trừ nguy cơ bị xử phạt hành chính khi cơ quan y tế kiểm tra.
- **Related BRQ ID:** [`BRQ-004`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-004-phân-loại-pháp-lý-dược-phẩm-bắt-buộc-rx-vs-otc-classification), [`BRQ-023`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-023-bắt-buộc-ghi-nhận-đơn-thuốc-bác-sĩ-khi-bán-thuốc-kê-đơn)
- **Related FR ID:** `FR-POS-03`
- **Preconditions:** Giỏ hàng POS có chứa ít nhất một sản phẩm có thuộc tính `product_type = 'KE_DON'`.
- **Main Scenario:**
  1. Dược sĩ thêm thuốc Rx vào giỏ hàng POS.
  2. Màn hình POS hiển thị biểu tượng cảnh báo màu đỏ "Thuốc kê đơn bắt buộc có đơn thuốc".
  3. Khi bấm "Thanh toán", hệ thống bật popup yêu cầu Dược sĩ nhập: Tên Bác sĩ kê đơn (`prescriber`), Cơ sở khám bệnh (`healthcare_facility`) và tích chọn ô "Tôi xác nhận đã kiểm tra đơn thuốc giấy hợp lệ".
  4. Bấm "Xác nhận & Tiếp tục". Hệ thống lưu thông tin vào bảng `prescriptions` và cho phép chuyển sang bước thu tiền.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Chưa nhập bác sĩ hoặc chưa tích xác nhận):* Nút thanh toán bị vô hiệu hóa; hệ thống báo lỗi `PRESCRIPTION_DETAILS_REQUIRED` hoặc `PRESCRIPTION_CONFIRMATION_REQUIRED`.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `prescriptions`, `products`.
- **Status:** `PARTIALLY IMPLEMENTED` (Logic kiểm tra text và CSDL đã hoạt động trong `PosDAO.java:337`; tính năng chụp ảnh đơn thuốc bằng camera thuộc Phase 2).
- **Source Reference:** `05_Development` (`PosServlet.java`, `PosDAO.java:337`).

---

### PHÂN HỆ 06: CỬA HÀNG TRỰC TUYẾN & ĐẶT HÀNG E-COMMERCE (EPIC-ECO)

#### US-ECO-01: Tìm kiếm sản phẩm và xem cảnh báo thuốc kê đơn
- **Story ID:** `US-ECO-01`
- **Story Name:** Duyệt thuốc trên website và chặn mua online thuốc kê đơn
- **Epic / Module:** `EPIC-ECO` / `MOD-ECO`
- **User Role:** `KHACH_HANG` (Khách hàng trực tuyến)
- **User Story Statement:**
  > *"Là một khách hàng, tôi muốn tìm kiếm thuốc và các sản phẩm sức khỏe trên website, đồng thời thấy rõ khuyến cáo đối với thuốc kê đơn, để hiểu rõ quy định mua thuốc đúng luật."*
- **Business Value:** Minh bạch thông tin sản phẩm, hướng dẫn khách hàng tuân thủ quy định pháp luật dược.
- **Related BRQ ID:** [`BRQ-005`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-005-cấm-bán-trực-tuyến-thuốc-kê-đơn-online-rx-prohibition)
- **Related FR ID:** `FR-ECO-01`
- **Preconditions:** Khách hàng truy cập website PharmaFlow.
- **Main Scenario:**
  1. Khách hàng gõ tên thuốc hoặc chọn danh mục sản phẩm.
  2. Danh sách hiển thị hình ảnh, tên thuốc, hoạt chất, quy cách và giá bán.
  3. Nếu là thuốc không kê đơn (`KHONG_KE_DON`), hiển thị nút "Thêm vào giỏ hàng".
  4. Nếu là thuốc kê đơn (`KE_DON`), hệ thống ẩn nút thêm giỏ hàng, thay thế bằng nhãn đỏ "Thuốc kê đơn (Rx) - Chỉ bán trực tiếp tại quầy khi có đơn của Bác sĩ".
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Cố tình gọi API add-to-cart với thuốc Rx):* `CartServlet.java` kiểm tra `product_type`, nếu là `KE_DON` thì chặn ngay lập tức và trả về mã lỗi `err=rx`.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `products`, `CartServlet`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`ProductServlet.java`, `CartServlet.java:130`).

#### US-ECO-03: Đặt hàng online và tự động giữ chỗ tồn kho
- **Story ID:** `US-ECO-03`
- **Story Name:** Đặt hàng trực tuyến và kích hoạt cơ chế giữ tồn kho tự động
- **Epic / Module:** `EPIC-ECO` / `MOD-ECO`
- **User Role:** `KHACH_HANG` (Khách hàng trực tuyến)
- **User Story Statement:**
  > *"Là một khách hàng đặt mua thuốc online, tôi muốn sau khi xác nhận đơn hàng, số thuốc tôi mua sẽ được hệ thống giữ chỗ ngay lập tức trong kho, để tôi chắc chắn nhận được hàng mà không bị quầy bán mất."*
- **Business Value:** Đảm bảo 100% khả năng đáp ứng đơn hàng online, triệt tiêu nguy cơ hủy đơn do thiếu hàng.
- **Related BRQ ID:** [`BRQ-017`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-017-mô-hình-tồn-kho-3-tầng-đa-kênh-three-tier-stock-engine), [`BRQ-026`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-026-động-cơ-giữ-hàng-tự-động-khi-đặt-hàng-online-reservation-engine)
- **Related FR ID:** `FR-ECO-03`
- **Preconditions:** Giỏ hàng có sản phẩm OTC và người dùng đã điền địa chỉ nhận hàng.
- **Main Scenario:**
  1. Khách hàng chọn phương thức thanh toán (COD hoặc Thanh toán trực tuyến) $\rightarrow$ Bấm "Đặt hàng".
  2. Hệ thống mở giao dịch JDBC nguyên tử, khóa các sản phẩm và lô hàng theo thứ tự ID (`SELECT ... FOR UPDATE`).
  3. Phân bổ lô theo FEFO, tăng trường `reserved_quantity` của các lô tương ứng (giữ nguyên `on_hand_quantity`).
  4. Tạo bản ghi đơn hàng `online_orders` trạng thái `CHO_XU_LY`, tạo bản ghi giữ hàng `inventory_reservations` trạng thái `DANG_GIU`.
  5. Ghi nhật ký biến động kho `GIU_HANG_ONLINE` vào bảng `inventory_movements`.
  6. Chuyển giỏ hàng sang trạng thái `DA_CHUYEN_THANH_DON` và commit giao dịch.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Thiếu tồn khả dụng khi đang checkout):* Nếu trong lúc khách bấm đặt hàng, quầy POS vừa bán hết hàng khả dụng, hệ thống rollback toàn bộ giao dịch và báo lỗi "Sản phẩm vừa hết hàng, vui lòng cập nhật lại giỏ".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `online_orders`, `inventory_reservations`, `inventory_movements`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`OnlineOrderServlet.java`, `OnlineOrderDAO.java:234`).

#### US-ECO-04: Thanh toán trực tuyến an toàn qua VNPAY / SePay
- **Story ID:** `US-ECO-04`
- **Story Name:** Thanh toán đơn hàng trực tuyến qua cổng VNPAY Sandbox hoặc SePay QR
- **Epic / Module:** `EPIC-ECO` / `MOD-ECO`
- **User Role:** `KHACH_HANG` (Khách hàng trực tuyến)
- **User Story Statement:**
  > *"Là một khách hàng, tôi muốn thanh toán đơn hàng qua cổng VNPAY hoặc quét mã SePay QR, để hoàn tất giao dịch thanh toán không tiền mặt an toàn và tiện lợi."*
- **Business Value:** Nâng cao trải nghiệm mua sắm số, đảm bảo dòng tiền vào tài khoản nhà thuốc nhanh chóng và chính xác.
- **Related BRQ ID:** [`BRQ-027`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-027-tự-động-hủy-giữ-chỗ-khi-thanh-toán-online-quá-hạn), [`BRQ-028`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-028-toàn-vẹn-giao-dịch-thanh-toán-trực-tuyến-vnpay--sepay-qr)
- **Related FR ID:** `FR-ECO-04`
- **Preconditions:** Đơn hàng online đã được tạo với phương thức `THANH_TOAN_TRUC_TUYEN`.
- **Main Scenario:**
  1. Khách hàng chọn thanh toán qua VNPAY hoặc quét mã QR SePay.
  2. Hệ thống sinh URL thanh toán có chữ ký HMAC-SHA512 chuyển hướng sang cổng thanh toán.
  3. Khách hàng thực hiện thanh toán thành công trong vòng 15 phút.
  4. Cổng thanh toán gửi callback/IPN về hệ thống.
  5. Hệ thống xác thực chữ ký số, đối soát số tiền khớp 100% với giá trị đơn hàng, sau đó cập nhật trạng thái đơn sang `DA_THANH_TOAN` và ghi nhận vào bảng `online_payments`.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Hủy hoặc quá hạn 15 phút không thanh toán):* Hệ thống cập nhật đơn sang `DA_HUY`, tự động giải phóng số lượng giữ chỗ `reserved_quantity` trở lại trạng thái khả dụng và ghi log `GIAI_PHONG_GIU_HANG`.
- **Priority:** `MUST HAVE`
- **Dependencies:** Cấu hình VNPAY Sandbox, Webhook SePay.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`VnpayPaymentServlet.java`, `VnpayPaymentDAO.java`, `SePayPaymentDAO.java`).

---

### PHÂN HỆ 07: ĐIỀU PHỐI ĐÓNG GÓI & GIAO VẬN (EPIC-FUL)

#### US-FUL-01: Tiếp nhận và đóng gói đơn hàng trực tuyến
- **Story ID:** `US-FUL-01`
- **Story Name:** Dược sĩ quầy nhặt thuốc và đóng gói đơn hàng online
- **Epic / Module:** `EPIC-FUL` / `MOD-FUL`
- **User Role:** `NHAN_VIEN` (Dược sĩ quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, tôi muốn xem danh sách đơn online mới, xem đúng số lô thuốc đã được giữ chỗ để nhặt thuốc và đóng gói niêm phong, để bàn giao cho nhân viên giao hàng một cách chính xác."*
- **Business Value:** Đảm bảo đóng gói đúng chủng loại, đúng số lô thuốc đã phân bổ theo FEFO; thuốc được niêm phong an toàn trước khi vận chuyển.
- **Related BRQ ID:** [`BRQ-026`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-026-động-cơ-giữ-hàng-tự-động-khi-đặt-hàng-online-reservation-engine)
- **Related FR ID:** `FR-FUL-01`
- **Preconditions:** Đơn hàng online đang ở trạng thái `CHO_XU_LY`.
- **Main Scenario:**
  1. Dược sĩ mở màn hình "Xử lý đơn online" (`/staff/online-orders`).
  2. Bấm "Xác nhận đơn", hệ thống chuyển trạng thái sang `DA_XAC_NHAN`.
  3. Màn hình hiển thị danh sách thuốc cần nhặt kèm chính xác Số lô (`batch_number`) đã được giữ chỗ.
  4. Dược sĩ nhặt thuốc từ kệ, kiểm tra hạn dùng, đóng gói niêm phong và bấm "Đã đóng gói - Sẵn sàng giao".
  5. Đơn hàng chuyển sang trạng thái `SAN_SANG` (Ready for Delivery) và xuất hiện trong hàng đợi của Shipper.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Hộp thuốc bị rách hỏng khi nhặt):* Dược sĩ có thể bấm từ chối đơn hoặc báo cáo sự cố để điều chỉnh kho trước khi xử lý lại.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `online_orders`, `online_order_items`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`OnlineFulfillmentServlet.java`, `OnlineFulfillmentDAO.java`).

#### US-FUL-02: Shipper tiếp nhận đơn và giao hàng tận nơi
- **Story ID:** `US-FUL-02`
- **Story Name:** Nhân viên giao hàng nhận đơn và trừ kho vật lý khi bắt đầu giao
- **Epic / Module:** `EPIC-FUL` / `MOD-FUL`
- **User Role:** `NHAN_VIEN_GIAO_HANG` (Shipper)
- **User Story Statement:**
  > *"Là một nhân viên giao hàng, tôi muốn xem các đơn hàng sẵn sàng giao, bấm nhận đơn để xem địa chỉ và số điện thoại khách hàng, để đi giao hàng và thu đúng số tiền COD."*
- **Business Value:** Xác định rõ thời điểm thuốc rời khỏi nhà thuốc để trừ tồn kho vật lý, minh bạch hóa trách nhiệm giao nhận.
- **Related BRQ ID:** [`BRQ-029`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-029-trừ-tồn-kho-vật-lý-thực-tế-khi-bàn-giao-cho-shipper)
- **Related FR ID:** `FR-FUL-02`
- **Preconditions:** Đơn hàng ở trạng thái `SAN_SANG`.
- **Main Scenario:**
  1. Shipper đăng nhập và mở trang "Danh sách đơn cần giao" (`/shipper/delivery-list`).
  2. Xem danh sách đơn, chọn đơn phù hợp và bấm "Nhận đơn đi giao".
  3. Hệ thống chuyển trạng thái đơn sang `DANG_GIAO`, gán `shipper_id` vào đơn hàng.
  4. Tại thời điểm này, hệ thống **chính thức trừ đồng thời** cả `on_hand_quantity` và `reserved_quantity` của các lô thuốc tương ứng, ghi nhật ký `BAN_ONLINE` vào `inventory_movements`.
  5. Shipper mang gói thuốc đi giao theo địa chỉ được cung cấp.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Đơn đã có shipper khác nhận trước):* Hệ thống thông báo "Đơn hàng đã được nhận bởi nhân viên giao hàng khác".
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `delivery_orders`, `inventory_batches`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`DeliveryServlet.java`, `DeliveryDAO.java:311`).

#### US-FUL-03: Cập nhật kết quả giao hàng và hoàn kho khi thất bại
- **Story ID:** `US-FUL-03`
- **Story Name:** Cập nhật trạng thái giao hàng và hoàn kho an toàn khi giao không thành công
- **Epic / Module:** `EPIC-FUL` / `MOD-FUL`
- **User Role:** `NHAN_VIEN_GIAO_HANG` / `NHAN_VIEN`
- **User Story Statement:**
  > *"Là một nhân viên giao hàng, tôi muốn cập nhật trạng thái giao thành công hoặc báo giao thất bại kèm lý do, để hệ thống đối soát tiền COD hoặc hỗ trợ Dược sĩ hoàn trả thuốc về đúng số lô ban đầu."*
- **Business Value:** Minh bạch tiền thu hộ COD, chống thất lạc hàng hóa giao không thành công.
- **Related BRQ ID:** [`BRQ-030`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-030-cơ-chế-tái-nhập-kho-khi-giao-hàng-thất-bại)
- **Related FR ID:** `FR-FUL-03`
- **Preconditions:** Đơn hàng đang ở trạng thái `DANG_GIAO`.
- **Main Scenario:**
  - *Trường hợp Giao thành công:* Shipper bấm "Giao thành công", xác nhận đã thu đủ tiền COD (nếu có). Đơn hàng chuyển sang `HOAN_TAT`.
  - *Trường hợp Giao thất bại:* Shipper chọn lý do (Khách không nghe máy, Khách từ chối nhận hàng, Sai địa chỉ) $\rightarrow$ Đơn chuyển sang `THAT_BAI`.
  - Shipper mang gói thuốc về quầy bàn giao lại cho Dược sĩ.
  - Dược sĩ kiểm tra gói hàng nguyên vẹn, bấm "Xác nhận hoàn kho" $\rightarrow$ Hệ thống tự động cộng lại số lượng `on_hand_quantity` vào đúng các số lô ban đầu trên đơn hàng.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Thuốc bị móp méo/hỏng trong vận chuyển):* Dược sĩ ghi nhận biên bản hư hỏng và chuyển sang luồng Điều chỉnh kho giảm (`Inventory Adjustment`).
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `online_orders`, `delivery_orders`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`DeliveryServlet.java`, `DeliveryDAO.java`).

---

### PHÂN HỆ 08: BÁO CÁO QUẢN TRỊ & PHÂN TÍCH KINH DOANH (EPIC-REP)

#### US-REP-02: Phân tích doanh thu và lợi nhuận gộp theo lô
- **Story ID:** `US-REP-02`
- **Story Name:** Chủ nhà thuốc xem báo cáo doanh thu và lãi gộp tính theo giá vốn lô thực tế
- **Epic / Module:** `EPIC-REP` / `MOD-REP`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn xem báo cáo doanh thu, giá vốn hàng bán (COGS) và lợi nhuận gộp theo khoảng thời gian tùy chọn, để đánh giá chính xác hiệu quả kinh doanh của cơ sở."*
- **Business Value:** Cung cấp số liệu tài chính trung thực tuyệt đối, bảo mật bí mật kinh doanh trước nhân viên.
- **Related BRQ ID:** [`BRQ-013`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-013-tính-giá-vốn-hàng-bán-cogs-theo-lô-thực-tế-xuất-kho), [`BRQ-031`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-031-phân-tách-báo-cáo-quản-trị-và-bảo-mật-doanh-số)
- **Related FR ID:** `FR-REP-02`
- **Preconditions:** Đăng nhập với vai trò `CHU_QUAN_QUAN_TRI`.
- **Main Scenario:**
  1. Chủ nhà thuốc truy cập menu "Báo cáo kinh doanh" (`/admin/reports`).
  2. Chọn khoảng thời gian cần xem (Hôm nay, 7 ngày qua, Tháng này hoặc khoảng ngày tùy chọn).
  3. Bấm "Xem báo cáo".
  4. Hệ thống tính toán và hiển thị:
     - Tổng doanh thu theo kênh (POS vs Online).
     - Tổng giá vốn hàng bán (COGS) được tổng hợp chính xác từ giá vốn của các số lô thực tế đã xuất bán.
     - Lợi nhuận gộp ($\text{Lãi gộp} = \text{Doanh thu} - \text{COGS}$) và tỷ suất lợi nhuận.
     - Thống kê tỷ lệ thanh toán (Tiền mặt, Chuyển khoản, VNPAY).
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Nhân viên hoặc Shipper truy cập báo cáo):* Hệ thống chặn từ tầng Servlet filter (`ReportServlet.java:128`), trả về lỗi 403 Forbidden hoặc điều hướng về trang bán hàng.
- **Priority:** `MUST HAVE`
- **Dependencies:** Bảng `sale_transactions`, `sale_item_batch_allocations`, `online_orders`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`ReportServlet.java`, `ReportDAO.java`).

---

### PHÂN HỆ 09: CHĂM SÓC KHÁCH HÀNG & HỒ SƠ BỆNH NHÂN (EPIC-CRM)

#### US-CRM-01: Tra cứu thông tin và lịch sử mua của khách tại quầy
- **Story ID:** `US-CRM-01`
- **Story Name:** Dược sĩ tra cứu hồ sơ khách hàng tại quầy qua số điện thoại
- **Epic / Module:** `EPIC-CRM` / `MOD-CRM`
- **User Role:** `NHAN_VIEN` (Dược sĩ quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, tôi muốn nhập số điện thoại khách hàng tại màn hình POS để tìm kiếm hồ sơ và gắn thông tin khách vào đơn bán, để cá nhân hóa việc tư vấn và phục vụ tra cứu bảo hành sau này."*
- **Business Value:** Nâng cao chất lượng tư vấn y tế, gắn kết khách hàng thân thiết với nhà thuốc.
- **Related BRQ ID:** [`BRQ-002`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-002-xác-thực-người-dùng--kích-hoạt-tài-khoản-an-toàn)
- **Related FR ID:** `FR-CRM-01`
- **Preconditions:** Mở màn hình POS bán lẻ.
- **Main Scenario:**
  1. Dược sĩ hỏi số điện thoại của khách hàng và nhập vào ô tìm kiếm khách trên màn hình POS.
  2. Hệ thống tìm kiếm trong bảng `customer_profiles` và hiển thị Họ tên, Điểm tích lũy (nếu có).
  3. Dược sĩ bấm chọn khách hàng $\rightarrow$ Hóa đơn được liên kết với `customer_id` này.
  4. Nếu là khách hàng mới, Dược sĩ bấm "Thêm nhanh khách hàng" để lưu số điện thoại và họ tên.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Khách không muốn cung cấp thông tin):* Dược sĩ bỏ qua trường này; hệ thống tự động gán khách hàng là "Khách vãng lai" (`customer_id = NULL`).
- **Priority:** `SHOULD HAVE`
- **Dependencies:** Bảng `customer_profiles`, `users`.
- **Status:** `VERIFIED`
- **Source Reference:** `05_Development` (`PosServlet.java`, `CustomerProfileDAO.java`).

---

### PHÂN HỆ 10: MỞ RỘNG TUÂN THỦ GPP, LIÊN THÔNG DƯỢC & AI (EPIC-EXT - ROADMAP PHASE 2)

#### US-EXT-01: Cảnh báo tương tác thuốc bất lợi bằng AI (DDI)
- **Story ID:** `US-EXT-01`
- **Story Name:** Cảnh báo tương tác thuốc tự động khi giỏ hàng có nhiều hoạt chất
- **Epic / Module:** `EPIC-EXT` / `MOD-EXT`
- **User Role:** `NHAN_VIEN` (Dược sĩ quầy)
- **User Story Statement:**
  > *"Là một dược sĩ quầy, khi bán từ 2 loại thuốc trở lên trong cùng một đơn, tôi muốn hệ thống phân tích và cảnh báo nếu có tương tác thuốc nguy hiểm (DDI), để tôi kịp thời tư vấn cho bệnh nhân tránh biến chứng nguy hiểm."*
- **Business Value:** Tăng cường tối đa an toàn dùng thuốc cho người dân, định vị PharmaFlow là phần mềm quản lý nhà thuốc thông minh hàng đầu.
- **Related BRQ ID:** [`BRQ-033`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-033-kiểm-tra-xung-đột--tương-tác-thuốc-drug-drug-interaction---ddi)
- **Related FR ID:** `FR-EXT-01`
- **Preconditions:** Giỏ hàng POS có từ 2 sản phẩm thuốc có hoạt chất khác nhau.
- **Main Scenario:**
  1. Khi thêm thuốc thứ 2 vào giỏ, hệ thống tự động trích xuất danh sách hoạt chất (`active_ingredients`).
  2. Gửi dữ liệu tới dịch vụ phân tích tương tác (Gemini AI API hoặc CSDL tương tác lâm sàng).
  3. Nếu phát hiện tương tác đối kháng hoặc làm tăng độc tính ở mức nghiêm trọng (`Severe` / `Contraindicated`), hệ thống hiển thị popup cảnh báo màu đỏ kèm khuyến cáo lâm sàng.
  4. Dược sĩ đọc cảnh báo, tư vấn đổi thuốc hoặc bấm xác nhận bỏ qua có ghi nhận lý do chuyên môn.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Mất kết nối Internet):* Hệ thống không làm gián đoạn việc bán hàng tại quầy; ghi log cảnh báo tạm thời chưa khả dụng.
- **Priority:** `WON'T HAVE FOR v1.0` (Đề xuất cho Phase 2)
- **Dependencies:** Google Gemini API, cơ sở dữ liệu Dược thư lâm sàng.
- **Status:** `PROPOSED / OUT-OF-SCOPE FOR v1.0`
- **Source Reference:** `01_Planning/02_PROJECT_SCOPE.md` (UC31); `07_Document - References/...docx`.

#### US-EXT-02: Đồng bộ hóa đơn lên Cổng Dược Quốc Gia (DAV)
- **Story ID:** `US-EXT-02`
- **Story Name:** Tự động gửi dữ liệu hóa đơn và phiếu nhập lên Cổng Dược Quốc Gia
- **Epic / Module:** `EPIC-EXT` / `MOD-EXT`
- **User Role:** `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc)
- **User Story Statement:**
  > *"Là một chủ nhà thuốc, tôi muốn hệ thống tự động đồng bộ hóa đơn bán hàng và phiếu nhập kho lên Cổng Dược Quốc Gia (DAV) trong vòng 24 giờ, để cơ sở của tôi đáp ứng đúng quy chuẩn kiểm tra GPP của Bộ Y Tế."*
- **Business Value:** Đáp ứng điều kiện tiên quyết để được cấp và duy trì chứng nhận Thực hành tốt nhà thuốc (GPP).
- **Related BRQ ID:** [`BRQ-034`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/05_BUSINESS_REQUIREMENTS.md#brq-034-đồng-bộ-dữ-liệu-với-cơ-sở-dữ-liệu-dược-quốc-gia-dav-api-sync)
- **Related FR ID:** `FR-EXT-03`
- **Preconditions:** Cơ sở được Cục Quản lý Dược cấp tài khoản định danh liên thông API.
- **Main Scenario:**
  1. Khi một hóa đơn bán lẻ hoặc phiếu nhập kho được xác nhận thành công, hệ thống đưa bản ghi vào hàng đợi đồng bộ (`sync_queue`).
  2. Background Job định kỳ đóng gói dữ liệu theo chuẩn XML/JSON của Bộ Y Tế và gửi lên máy chủ Cổng Dược Quốc Gia.
  3. Nhận phản hồi thành công $\rightarrow$ Đánh dấu trạng thái `SYNCED` kèm mã phản hồi của DAV.
- **Alternative / Exception Scenarios:**
  - *Ngoại lệ 1 (Lỗi đường truyền hoặc máy chủ DAV bảo trì):* Hệ thống tự động thử lại theo cơ chế Exponential Backoff và đánh dấu cảnh báo vàng cho Chủ tiệm nếu quá 24 giờ chưa đồng bộ được.
- **Priority:** `COULD HAVE` (Giai đoạn 2)
- **Dependencies:** API Endpoint và tài khoản thật từ Cục Quản lý Dược (Bộ Y Tế).
- **Status:** `PROPOSED / PENDING EXTERNAL CREDENTIALS`
- **Source Reference:** `01_Planning/02_PROJECT_SCOPE.md` (UC32); Thông tư 02/2018/TT-BYT.

---

## 8. TIỀN ĐIỀU KIỆN & CÁC NGOẠI LỆ QUAN TRỌNG (PRECONDITIONS & EXCEPTIONS)

Nhằm đảm bảo tính vững chắc của hệ thống, các User Stories cốt lõi bắt buộc phải xử lý triệt để 5 nhóm ngoại lệ vận hành sau:

```
┌────────────────────────────────────────────────────────────────────────┐
│                   MA TRẬN NGOẠI LỆ VẬN HÀNH BẮT BUỘC                   │
├──────────────┬─────────────────────────┬───────────────────────────────┤
│ Nhóm Ngoại lệ│ Tình huống Phát sinh    │ Hành vi Hệ thống Phải Xử lý   │
├──────────────┼─────────────────────────┼───────────────────────────────┤
│ **EX-01**    │ Giỏ POS có thuốc Rx     │ Nút thanh toán bị khóa cứng.  │
│ (Pháp lý Rx) │ nhưng chưa nhập Bác sĩ  │ Bật cảnh báo đỏ, bắt buộc điền│
│              │ hoặc chưa tích xác nhận │ tên bác sĩ + viện mới mở khóa.│
├──────────────┼─────────────────────────┼───────────────────────────────┤
│ **EX-02**    │ Lô thuốc đã quá hạn     │ Lô thuốc tự động chuyển sang  │
│ (Hết hạn HSD)│ (`expiry_date <= today`)│ trạng thái EXPIRED; biến mất  │
│              │ khi đang quét bán       │ khỏi kết quả tìm kiếm POS/Web.│
├──────────────┼─────────────────────────┼───────────────────────────────┤
│ **EX-03**    │ Đơn hàng online quá 15  │ Background job tự động hủy đơn│
│ (Quá hạn TT) │ phút không thanh toán   │ nhả reserved_quantity về lại  │
│              │ thành công qua VNPAY    │ available_quantity của lô.    │
├──────────────┼─────────────────────────┼───────────────────────────────┤
│ **EX-04**    │ Số lượng đếm thực tế    │ Hệ thống từ chối hoàn tất     │
│ (Xung đột    │ khi kiểm kê nhỏ hơn số  │ kiểm kê để bảo vệ đơn online  │
│  Kiểm kê)    │ lượng đang giữ online   │ đang chuẩn bị đóng gói.       │
├──────────────┼─────────────────────────┼───────────────────────────────┤
│ **EX-05**    │ Giao hàng thất bại      │ Thuốc hoàn về quầy được dược  │
│ (Hoàn kho    │ (khách không nhận hàng) │ sĩ kiểm định và bấm hoàn kho: │
│  Shipper)    │                         │ cộng đúng vào số lô ban đầu.  │
└──────────────┴─────────────────────────┴───────────────────────────────┘
```

---

## 9. PHÂN BỔ MỨC ĐỘ ƯU TIÊN & PHỤ THUỘC (PRIORITY & DEPENDENCIES)

### 9.1. Phân bổ Ưu tiên theo MoSCoW
- **MUST HAVE (Bắt buộc phải có để hệ thống vận hành Go-Live):**
  - Quản trị phân quyền 4 vai trò: `US-SYS-03`, `US-SYS-05`.
  - Danh mục & Phân loại Rx: `US-CAT-02`.
  - Mua hàng & Nhập kho theo Lô: `US-PUR-02`, `US-PUR-03`.
  - Quản trị tồn kho 3 tầng, FEFO & Cảnh báo: `US-INV-01`, `US-INV-02`, `US-INV-03`, `US-INV-04`, `US-INV-05`.
  - Bán lẻ POS, FEFO & Kiểm soát đơn thuốc Rx: `US-POS-01`, `US-POS-02`, `US-POS-03`, `US-POS-04`.
  - Đặt hàng online, Giữ kho tự động & Thanh toán VNPAY: `US-ECO-01`, `US-ECO-03`, `US-ECO-04`.
  - Đóng gói & Giao vận tận nơi: `US-FUL-01`, `US-FUL-02`, `US-FUL-03`.
  - Báo cáo doanh thu & Lợi nhuận gộp theo lô: `US-REP-02`.
- **SHOULD HAVE (Cần thiết, tối ưu hóa năng suất vận hành):**
  - `US-SYS-01` (Đăng ký online), `US-SYS-02` (Kích hoạt email), `US-SYS-04` (Quên mật khẩu).
  - `US-CAT-01` (Nhóm sản phẩm), `US-CAT-03` (Nhà cung cấp), `US-PUR-01` (Đề xuất PO).
  - `US-POS-05` (In biên lai GPP có Lô/HSD), `US-ECO-02` (Giỏ hàng), `US-REP-01` (Dashboard), `US-CRM-01` (Tra cứu khách quầy).
- **COULD HAVE (Bổ sung khi có điều kiện tích hợp):**
  - `US-CRM-02` (Tích điểm đổi quà), `US-EXT-02` (Mô phỏng liên thông Cổng Dược DAV).
- **WON'T HAVE FOR v1.0 (Lộ trình Phase 2):**
  - `US-EXT-01` (AI Cảnh báo tương tác thuốc DDI), `US-EXT-03` (AI Dự báo mua hàng PO).

### 9.2. Sơ đồ Phụ thuộc Luồng Nghiệp vụ (Dependency Flow)
```
[EPIC-SYS: Phân quyền RBAC]
       │
       ▼
[EPIC-CAT: Danh mục Thuốc Rx/OTC] ──> [EPIC-PUR: PO & Nhập kho theo Lô/HSD]
                                                     │
                                                     ▼
                                      [EPIC-INV: Tồn kho 3 Tầng & FEFO]
                                                     │
                   ┌─────────────────────────────────┴─────────────────────────────────┐
                   ▼                                                                   ▼
       [EPIC-POS: Bán Quầy POS & Rx]                                       [EPIC-ECO: Đặt Online & Giữ kho]
                   │                                                                   │
                   ▼                                                                   ▼
       [Hóa đơn & Doanh thu Quầy]                                          [EPIC-FUL: Đóng gói & Shipper Giao]
                   │                                                                   │
                   └─────────────────────────────────┬─────────────────────────────────┘
                                                     ▼
                                      [EPIC-REP: Báo cáo Doanh thu & Lãi gộp]
```

---

## 10. MA TRẬN TRUY XUẤT YÊU CẦU (REQUIREMENT TRACEABILITY MATRIX - RTM)

Bảng truy xuất đối soát tính nhất quán giữa Câu chuyện Người dùng (`US`), Yêu cầu Nghiệp vụ (`BRQ`), Yêu cầu Chức năng (`FR`), Quyền tác nghiệp (`PERM`), Use Case (`UC`) và Mã nguồn (`Codebase Evidence`):

| Mã Story | Mã BRQ Liên quan | Mã FR Liên quan | Quyền Phân quyền (PERM) | Use Case ID | Bằng chứng Mã nguồn Controller / DAO |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `US-SYS-01` | `BRQ-002` | `FR-SYS-01` | Khách vãng lai | UC01 | `AuthenController.java`, `UserDAO.java` |
| `US-SYS-02` | `BRQ-002` | `FR-SYS-02` | Khách vãng lai | UC01 | `AuthenController.java`, `VerificationTokenDAO.java` |
| `US-SYS-03` | `BRQ-001`, `BRQ-003` | `FR-SYS-03` | Tất cả 4 vai trò | UC02 | `AuthenController.java`, `UserDAO.java` |
| `US-SYS-04` | `BRQ-003` | `FR-SYS-04` | `PERM-SYS-06` | UC02 | `AuthenController.java`, `PasswordUtil.java` |
| `US-SYS-05` | `BRQ-001` | `FR-SYS-05` | `PERM-SYS-01` $\rightarrow$ `05` | UC09 | `StaffAccountServlet.java`, `StaffAccountDAO.java` |
| `US-CAT-01` | `BRQ-004` | `FR-CAT-01` | `PERM-CAT-05` | UC10 | `AdminServlet.java`, `CategoryDAO.java` |
| `US-CAT-02` | `BRQ-004`, `006`, `007`| `FR-CAT-02` | `PERM-CAT-01` $\rightarrow$ `03` | UC10 | `AdminServlet.java`, `ProductDAO.java` |
| `US-CAT-03` | `BRQ-008` | `FR-CAT-03` | `PERM-CAT-04` | UC11 | `AdminServlet.java`, `SupplierDAO.java` |
| `US-PUR-01` | `BRQ-010` | `FR-PUR-01` | `PERM-PUR-01`, `02` | UC13, 14 | `PurchaseOrderServlet.java`, `PurchaseOrderDAO.java`|
| `US-PUR-02` | `BRQ-009` | `FR-PUR-01` | `PERM-PUR-03` (Admin) | UC13 | `PurchaseOrderServlet.java:509` (Gate check Admin) |
| `US-PUR-03` | `BRQ-011`, `BRQ-012` | `FR-PUR-02` | `PERM-PUR-04`, `05` | UC12 | `GoodsReceiptServlet.java`, `GoodsReceiptDAO.java` |
| `US-INV-01` | `BRQ-016`, `BRQ-017` | `FR-INV-01` | `PERM-INV-01` | SWL 2.5 | `InventoryServlet.java`, `InventoryDAO.java` |
| `US-INV-02` | `BRQ-014`, `BRQ-015` | `FR-INV-02` | `PERM-INV-02` | UC25, 26 | `InventoryServlet.java`, `InventoryDAO.java` |
| `US-INV-03` | `BRQ-010`, `BRQ-032` | `FR-INV-03` | `PERM-INV-03`, `04` | UC25, 26 | `InventoryAlertServlet.java`, `InventoryAlertDAO.java`|
| `US-INV-04` | `BRQ-018`, `BRQ-019` | `FR-INV-04` | `PERM-INV-05` | SWL 2.6 | `InventoryAdjustmentServlet.java`, `InventoryAdjustmentDAO.java` |
| `US-INV-05` | `BRQ-018`, `BRQ-020` | `FR-INV-05` | `PERM-INV-06`, `07` | SWL 2.7 | `StocktakeServlet.java`, `StocktakeDAO.java` |
| `US-POS-01` | `BRQ-006`, `BRQ-021` | `FR-POS-01` | `PERM-POS-01`, `02` | UC21 | `PosServlet.java`, `PosDAO.java` |
| `US-POS-02` | `BRQ-013`, `BRQ-014` | `FR-POS-02` | `PERM-POS-02` | UC24 | `PosDAO.java:35`, `SaleItemBatchAllocation.java` |
| `US-POS-03` | `BRQ-004`, `BRQ-023` | `FR-POS-03` | `PERM-POS-03` | UC28 | `PosServlet.java`, `PosDAO.java:337` (Prescription check)|
| `US-POS-04` | `BRQ-024` | `FR-POS-04` | `PERM-POS-04` | UC22 | `PosServlet.java`, `PosDAO.java:44` |
| `US-POS-05` | `BRQ-025` | `FR-POS-05` | `PERM-POS-05` | UC23 | `pos/pos-detail.jsp` (Web Print `window.print`) |
| `US-ECO-01` | `BRQ-005` | `FR-ECO-01` | `PERM-ECO-01` | UC03 | `ProductServlet.java`, `CartServlet.java:130` |
| `US-ECO-02` | `BRQ-017` | `FR-ECO-02` | `PERM-ECO-02` | UC04 | `CartServlet.java`, `CartDAO.java` |
| `US-ECO-03` | `BRQ-017`, `BRQ-026` | `FR-ECO-03` | `PERM-ECO-03` | UC05 | `OnlineOrderServlet.java`, `OnlineOrderDAO.java:234` |
| `US-ECO-04` | `BRQ-027`, `BRQ-028` | `FR-ECO-04` | `PERM-ECO-04` | UC05 | `VnpayPaymentServlet.java`, `VnpayPaymentDAO.java` |
| `US-FUL-01` | `BRQ-026` | `FR-FUL-01` | `PERM-FUL-01`, `02` | UC06 | `OnlineFulfillmentServlet.java`, `OnlineFulfillmentDAO.java` |
| `US-FUL-02` | `BRQ-029` | `FR-FUL-02` | `PERM-FUL-03`, `04` | UC07 | `DeliveryServlet.java`, `DeliveryDAO.java:311` |
| `US-FUL-03` | `BRQ-030` | `FR-FUL-03` | `PERM-FUL-05`, `06` | SWL 2.2 | `DeliveryServlet.java`, `DeliveryDAO.java` |
| `US-REP-01` | `BRQ-031`, `BRQ-032` | `FR-REP-01` | `PERM-REP-01` | UC15 | `AdminServlet.java`, `admin/dashboard.jsp` |
| `US-REP-02` | `BRQ-013`, `BRQ-031` | `FR-REP-02` | `PERM-REP-02`, `03` | UC16 | `ReportServlet.java:128`, `ReportDAO.java` |
| `US-CRM-01` | `BRQ-002` | `FR-CRM-01` | `PERM-CRM-01` | UC18 | `ProfileServlet.java`, `CustomerProfileDAO.java` |
| `US-CRM-02` | `BRQ-024` | `FR-CRM-02` | `PERM-CRM-02` | UC20 | `PosServlet.java` (Schema sẵn, thiếu UI) |
| `US-EXT-01` | `BRQ-033` | `FR-EXT-01` | `[PROPOSED]` | UC31 | N/A (Chưa tích hợp API AI Gemini) |
| `US-EXT-02` | `BRQ-034` | `FR-EXT-03` | `[PROPOSED]` | UC32 | N/A (Chưa có endpoint Cổng Dược DAV) |
| `US-EXT-03` | `BRQ-035` | `FR-EXT-02` | `[PROPOSED]` | UC17 | N/A (Chưa có mô hình Machine Learning) |

---

## 11. CÁC VẤN ĐỀ CẦN XÁC NHẬN (OPEN QUESTIONS FOR STAKEHOLDERS)

| Mã Điểm | Vấn đề Nghiệp vụ / Kỹ thuật Cần Xác nhận | Hiện trạng trong Codebase / Đề xuất của PO | Trạng thái |
| :---: | :--- | :--- | :---: |
| **OQ-US-01** | **Trải nghiệm Nhập Đơn thuốc Rx (`US-POS-03`):** Có cần tích hợp chụp ảnh đơn thuốc bằng camera máy tính/webcam ngay tại quầy POS hay chỉ cần Dược sĩ điền thông tin text bác sĩ? | Form hiện tại chỉ hỗ trợ nhập text tên bác sĩ, bệnh viện và lưu vào bảng `prescriptions`. Đề xuất giữ nguyên form text trong v1.0. | `PENDING CONFIRMATION` |
| **OQ-US-02** | **Đổi mật khẩu lần đầu (`US-SYS-03`):** Có bắt buộc nhân viên mới tạo tài khoản phải đổi mật khẩu ngay ở lần đăng nhập đầu tiên không? | Bảng `users` chưa có cột cờ `must_change_password`. Đề xuất: Khuyến nghị nhân viên tự đổi mật khẩu qua trang profile cá nhân trong v1.0. | `PENDING CONFIRMATION` |
| **OQ-US-03** | **Thời hạn Hủy Đơn Ship COD (`US-ECO-03`):** Đơn online chọn thanh toán COD nên giữ hàng trong bao lâu nếu Dược sĩ quầy chưa bấm xác nhận đóng gói? | Đề xuất: Giữ tồn kho tối đa 4 giờ làm việc. Sau 4 giờ nếu không liên lạc được khách, đơn tự động hủy để nhả hàng cho quầy. | `PENDING CONFIRMATION` |
| **OQ-US-04** | **In Biên lai Bán lẻ POS (`US-POS-05`):** Có bắt buộc phải kết nối máy in hóa đơn nhiệt chuyên dụng qua cổng USB (lệnh ESC/POS) không? | Đang dùng lệnh in trình duyệt `window.print()`. Đề xuất giữ Web Print để chạy linh hoạt trên mọi máy tính mà không cần cài driver riêng. | `PENDING CONFIRMATION` |

---

## 12. LỊCH SỬ THAY ĐỔI TÀI LIỆU (CHANGE HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt Nội dung Thay đổi | Trạng thái Phê duyệt |
| :---: | :---: | :--- | :--- | :---: |
| **v1.0** | 28/10/2026 | Senior Business Analyst & Requirements Engineer | Xây dựng hoàn chỉnh toàn bộ 35 User Stories chuẩn hóa cho 4 vai trò trên 10 Epics; đối chiếu truy xuất RTM 1-1 với `05_BUSINESS_REQUIREMENTS.md` (BRQ), `02_FUNCTIONAL_REQUIREMENTS.md` (FR), `04_ROLES_PERMISSIONS.md` (RPM) và mã nguồn Java Servlets/DAOs thực tế. | Trình duyệt Hội đồng |

---
> **THÔNG CÁO ĐIỀU HÀNH:**  
> Tài liệu này được bảo toàn tính toàn vẹn và tuân thủ các quy tắc quản lý thay đổi quy định tại [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md). Mọi bổ sung hoặc điều chỉnh User Story phải được phản ánh vào Sổ đăng ký thay đổi của dự án.
