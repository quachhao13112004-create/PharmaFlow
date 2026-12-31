# YÊU CẦU NGHIỆP VỤ HỆ THỐNG PHARMAFLOW (01_BUSINESS_REQUIREMENTS)
### BUSINESS REQUIREMENTS DOCUMENT (BRD)
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
##### Dự án: PharmaFlow — Smart Pharmacy Inventory & POS System (`FA26_ISP392_IS2005_G3`)

---

## 1. THÔNG TIN TÀI LIỆU (DOCUMENT INFORMATION)

| Mục | Chi tiết |
| :--- | :--- |
| **Mã tài liệu** | `PF-REQ-BRD-001` (Tên file chuẩn: `01_BUSINESS_REQUIREMENTS.md`) |
| **Tên tài liệu** | Yêu cầu Nghiệp vụ Hệ thống Quản lý Nhà thuốc PharmaFlow (Business Requirements Document — BRD) |
| **Dự án** | PharmaFlow – Hệ thống Quản lý Kho & Bán lẻ Nhà thuốc Tư nhân |
| **Học phần** | ISP392 (IS Project) — Lớp IS2005 — Nhóm 3 (Group 3) — Học kỳ Fall 2026 |
| **Cấp độ tài liệu** | Cấp 3 (Requirement Specifications per [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md)) |
| **Phiên bản** | v2.0 (Hợp nhất và Chuẩn hóa từ v1.0 và bản thảo phân tích) |
| **Trạng thái** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Tác giả** | Senior Business Analyst & Pharmacy Domain Analyst (Group 3) |
| **Người phê duyệt** | Giảng viên hướng dẫn môn học ISP392 & Chủ nhà thuốc tư nhân bảo trợ (Chưa phê duyệt) |
| **Ngày cập nhật** | 31/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) (Master Policy Entry Point)<br>- [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md) (AI Governance & Conventions)<br>- [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md) (Technical & Architecture Rules)<br>- [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md) (Documentation Standards)<br>- [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md) (Change Management Directive)<br>- [`01_Planning/01_Project_Overview.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_Project_Overview.md)<br>- [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) (Phân định phạm vi 33 Use Cases)<br>- [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md) (Danh mục 10 Module chức năng)<br>- [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md)<br>- [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md)<br>- [`02_Requirement/06_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_USER_STORIES.md)<br>- [`02_Requirement/07_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_MEDICINE_RULES.md)<br>- [`02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md)<br>- [`02_Requirement/7mainflow/`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/) (Mô tả 7 luồng nghiệp vụ SWL 2.1 – SWL 2.7)<br>- [`07_Document - References/PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx`](file:///E:/FA26_ISP392_IS2005_G3/07_Document%20-%20References/PharmaFlow_%20A%20Smart%20Inventory%20&%20Sales%20Management%20System%20for%20Private%20Pharmacies.docx) (Tài liệu gốc đề tài) |

---

## 2. MỤC ĐÍCH & PHẠM VI TÀI LIỆU (PURPOSE & SCOPE)

### 2.1. Mục đích Tài liệu
Tài liệu **Yêu cầu Nghiệp vụ (Business Requirements Document — BRD)** này định nghĩa toàn diện bài toán kinh doanh, bối cảnh thực tiễn, các vấn đề cốt lõi mà các nhà thuốc tư nhân tại Việt Nam đang gặp phải, cùng các mục tiêu chiến lược và năng lực nghiệp vụ mà hệ thống **PharmaFlow** bắt buộc phải đáp ứng.

Tài liệu trả lời cho câu hỏi trung tâm: **“Nhà thuốc cần gì và vì sao cần?”**
- **Căn cứ xác định biên giới:** Làm cơ sở chuẩn hóa phạm vi dự án, ngăn chặn hiện tượng phình đại tính năng tùy tiện (*Scope Creep*).
- **Cầu nối nghiệp vụ – kỹ thuật:** Định hướng cho việc xây dựng Đặc tả Yêu cầu Chức năng (Functional Requirements — FRS), Phi chức năng (NFR), Ma trận Phân quyền (RPM), Danh mục User Stories và các bộ Quy tắc Nghiệp vụ chi tiết (Business Rules).
- **Tiêu chuẩn nghiệm thu:** Đóng vai trò là thước đo nghiệm thu nghiệp vụ (*Business Acceptance Criteria*) giữa Đội ngũ phát triển với Giảng viên bộ môn và Chủ cơ sở nhà thuốc.

> [!NOTE]
> Tài liệu này tập trung hoàn toàn vào góc nhìn nghiệp vụ quản trị và vận hành nhà thuốc. Tài liệu **không chứa** danh sách endpoint API, thiết kế bảng dữ liệu CSDL (DDL), đặc tả giao diện (UI/UX wireframes) hoặc chỉ dẫn viết mã nguồn. Các đặc tả kỹ thuật chi tiết đó được quy định tại các tài liệu chuyên trách thuộc thư mục `02_Requirement/`, `03_Design/` và `04_Implement/`.

### 2.2. Mối quan hệ với các Tài liệu trong Hệ thống
- **Planning (`01_Planning/`):** Kế thừa mục tiêu, phạm vi 33 Use Cases từ `02_PROJECT_SCOPE.md` và 10 phân hệ từ `03_MODULE_LIST.md`.
- **Functional Requirements (`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`):** Mỗi yêu cầu nghiệp vụ (`BRQ`) tại đây sẽ được cụ thể hóa thành một hoặc nhiều yêu cầu chức năng hệ thống (`FR`).
- **User Stories (`02_Requirement/06_USER_STORIES.md`):** Thể hiện mong muốn và giá trị sử dụng của từng vai trò người dùng cụ thể đối với từng yêu cầu nghiệp vụ.
- **Domain Business Rules (`02_Requirement/07_MEDICINE_RULES.md`, v.v.):** Chi tiết hóa các ràng buộc logic, công thức tính toán và thuật toán thực thi cho từng phân hệ nghiệp vụ.

---

## 3. BỐI CẢNH & VẤN ĐỀ NGHIỆP VỤ (BUSINESS BACKGROUND & PROBLEM STATEMENT)

### 3.1. Bối cảnh Ngành Bán lẻ Dược phẩm Tư nhân tại Việt Nam
Các nhà thuốc tư nhân độc lập tại Việt Nam đóng vai trò thiết yếu trong việc chăm sóc sức khỏe ban đầu cho cộng đồng dân cư. Tuy nhiên, khác với ngành bán lẻ bách hóa thông thường, kinh doanh dược phẩm chịu sự điều chỉnh của hệ thống quy định pháp luật vô cùng nghiêm ngặt (Luật Dược 2016, Thông tư 07/2017/TT-BYT, Thông tư 52/2017/TT-BYT, Thông tư 02/2018/TT-BYT về chuẩn GPP):
- Hàng hóa ảnh hưởng trực tiếp đến tính mạng con người, có hạn sử dụng bắt buộc và yêu cầu bảo quản khắt khe.
- Thuốc phải được phân loại pháp lý rành mạch: Thuốc không kê đơn (OTC), Thuốc kê đơn (Rx) và Thuốc kiểm soát đặc biệt (gây nghiện, hướng thần, tiền chất).
- Mọi giao dịch xuất nhập đều phải lưu vết Số Lô sản xuất và Hạn sử dụng cụ thể để phục vụ truy xuất nguồn gốc khi xảy ra sự cố y khoa hoặc thanh tra đột xuất.

### 3.2. Những Vấn đề Vận hành Thực tế (Pain Points)
Qua khảo sát thực tế tại các cơ sở nhà thuốc tư nhân độc lập quy mô vừa và nhỏ, 6 vấn đề nhức nhối nhất được ghi nhận bao gồm:

| Mã vấn đề | Hiện trạng & Khó khăn thực tế | Tác động Tiêu cực đến Nghiệp vụ & Tài chính | Căn cứ Pháp lý & Thực tiễn |
| :---: | :--- | :--- | :--- |
| **PB-01** | **Thất thoát tài chính do thuốc quá hạn sử dụng (Expired Stock):** Quản lý tồn kho theo phương pháp thủ công hoặc sổ sách không phân lô dẫn đến việc bán hàng không kiểm soát được hạn dùng; các lô nhập trước bị đẩy vào góc khuất dẫn đến hết hạn phải tiêu hủy. | Thiệt hại trung bình từ 3% – 8% tổng giá trị tồn kho hàng năm; nguy cơ bị tước chứng chỉ hành nghề và xử phạt nặng nếu bán phải thuốc quá hạn. | Chuẩn GPP (Thông tư 02/2018/TT-BYT) nghiêm cấm lưu hành và bán thuốc hết hạn sử dụng. |
| **PB-02** | **Ùn tắc bán lẻ tại quầy giờ cao điểm:** Dược sĩ mất nhiều thời gian tra cứu giá bán, tính nhẩm tiền lẻ và tìm vị trí thuốc trong các tủ thuốc; ghi chép sổ bán hàng chậm chạp. | Khách hàng phải chờ đợi lâu (> 3-5 phút/lượt), làm giảm trải nghiệm mua hàng và gây mất khách sang nhà thuốc đối thủ. | Khảo sát thực tế thời gian thanh toán tại quầy bán lẻ dược phẩm độc lập. |
| **PB-03** | **Rủi ro pháp lý khi bán thuốc kê đơn (Rx):** Nhân viên quầy thường xuyên bán thuốc kê đơn mà không lưu vết thông tin Bác sĩ chỉ định hoặc đơn thuốc, dẫn đến rủi ro nghiêm trọng khi đoàn kiểm tra Y tế thanh tra. | Nguy cơ bị phạt hành chính từ 20 đến 40 triệu đồng và đình chỉ hoạt động cơ sở theo Nghị định 117/2020/NĐ-CP. | Thông tư 52/2017/TT-BYT và Thông tư 18/2018/TT-BYT về quy định kê đơn thuốc trong điều trị ngoại trú. |
| **PB-04** | **Bán vượt tồn kho & Lệch số liệu giữa quầy và online:** Khi nhà thuốc mở rộng bán hàng qua kênh trực tuyến, tình trạng cùng một hộp thuốc vừa được khách quầy mua vừa được khách online bấm đặt dẫn đến việc đơn online bị thiếu hàng, phải hủy đơn đột ngột. | Mất uy tín thương hiệu, tỷ lệ giao hàng thất bại cao, nhân viên lúng túng trong điều phối hàng hóa. | Quy trình vận hành đa kênh (Omnichannel Inventory) thực tế. |
| **PB-05** | **Tính toán sai lệch Giá vốn hàng bán (COGS):** Do giá nhập thuốc biến động liên tục theo từng đợt nhập nhưng phần mềm tính giá bình quân gia quyền sơ sài, không phản ánh đúng giá vốn của lô thực tế xuất bán. | Báo cáo tài chính sai lệch, chủ tiệm không nắm bắt được biên lợi nhuận thực tế theo từng nhóm hàng để ra quyết định nhập hàng. | Nguyên tắc kế toán hàng tồn kho thực tế đích danh / FEFO. |
| **PB-06** | **Gian lận giá bán và thất thoát nội bộ:** Nhân viên bán hàng tự ý nâng/hạ giá bán niêm yết tại quầy để trục lợi chênh lệch hoặc bán thuốc không ghi nhận vào hệ thống. | Thất thoát doanh thu, mất cân đối kiểm kê cuối kỳ và xung đột nội bộ. | Rủi ro vận hành trong quản trị cơ sở kinh doanh bán lẻ. |

---

## 4. MỤC TIÊU NGHIỆP VỤ (BUSINESS OBJECTIVES)

PharmaFlow được xây dựng nhằm giải quyết triệt để các vấn đề nêu trên thông qua 6 mục tiêu kinh doanh chiến lược sau:

```mermaid
graph TD
    Vision["Mục tiêu Vận hành PharmaFlow"] --> OBJ01["OBJ-01: Triệt tiêu rủi ro thuốc quá hạn<br>(Giảm tỷ lệ hủy < 1%, chặn 100% thuốc hết hạn)"]
    Vision --> OBJ02["OBJ-02: Tối ưu tốc độ bán lẻ POS<br>(Thời gian giao dịch < 30 giây, chính xác giá 100%)"]
    Vision --> OBJ03["OBJ-03: Tuân thủ pháp lý Dược GPP & Rx<br>(Kiểm soát đơn thuốc Rx 100%, cấm bán Rx online)"]
    Vision --> OBJ04["OBJ-04: Đồng bộ tồn kho đa kênh thời gian thực<br>(Tồn kho 3 tầng, không bán vượt tồn, không tồn âm)"]
    Vision --> OBJ05["OBJ-05: Minh bạch dòng tiền & Lợi nhuận chuẩn<br>(Tính giá vốn theo lô thực tế xuất bán FEFO)"]
    Vision --> OBJ06["OBJ-06: Ngăn chặn gian lận nội bộ & Bảo vệ dữ liệu<br>(Khóa quyền sửa giá quầy, phân quyền RBAC chặt)"]
```

### Bảng Đặc tả Chi tiết Mục tiêu Nghiệp vụ

| Mã Mục tiêu | Tên & Mô tả Mục tiêu | Vấn đề Giải quyết | Kết quả Kỳ vọng (Outcome) | Cách thức Đánh giá & Chỉ số (KPI) | Trạng thái & Căn cứ |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **OBJ-01** | **Triệt tiêu rủi ro tài chính do thuốc quá hạn:** Áp dụng nguyên tắc tự động nhặt lô FEFO (First-Expired, First-Out) và cảnh báo cận hạn thông minh. | Giải quyết `PB-01` (Thất thoát hàng hết hạn) | - Giảm tỷ lệ thuốc phải tiêu hủy do hết hạn xuống dưới **1%** tổng giá trị tồn kho.<br>- Chặn **100%** các giao dịch cố tình xuất bán thuốc đã hết hạn. | Đo lường tỷ lệ giá trị hàng hủy/tổng tồn kho qua Báo cáo kiểm toán kho định kỳ hàng tháng. | `Đề xuất — Cần xác nhận chỉ tiêu 1%` / Căn cứ: `01_Planning/01_Project_Overview.md` |
| **OBJ-02** | **Tăng tốc độ phục vụ và bán lẻ tại quầy POS:** Đơn giản hóa quy trình thanh toán bằng quét mã vạch quang học và tự động tính tiền. | Giải quyết `PB-02` (Ùn tắc tại quầy) | - Rút ngắn thời gian xử lý một đơn hàng bán lẻ tại quầy xuống dưới **30 giây/khách hàng**.<br>- Chính xác tuyệt đối 100% về đơn giá niêm yết. | Bấm giờ thao tác từ khi quét món đầu tiên đến khi in biên lai thành công trên giao diện POS. | `Đề xuất — Cần xác nhận mốc 30s` / Căn cứ: `02_Requirement/7mainflow/Description SWL 3.md` |
| **OBJ-03** | **Đảm bảo 100% tuân thủ pháp lý về Thuốc kê đơn (Rx) & GPP:** Thiết lập rào cản kỹ thuật cấm bán thuốc kê đơn trực tuyến và bắt buộc lưu đơn thuốc khi bán tại quầy. | Giải quyết `PB-03` (Rủi ro pháp lý Rx) | - Cấm tuyệt đối **100%** các hành vi đặt mua thuốc Rx qua kênh Website.<br>- Đảm bảo **100%** hóa đơn bán lẻ có thuốc Rx đều được lưu vết thông tin Bác sĩ và Cơ sở khám chữa bệnh. | Đối soát lịch sử đơn hàng online và bảng kiểm toán đơn thuốc bán tại quầy. | 🟢 `VERIFIED` / Căn cứ: Luật Dược 2016, Thông tư 52/2017/TT-BYT |
| **OBJ-04** | **Đồng bộ tồn kho đa kênh và triệt tiêu tồn kho âm:** Ứng dụng mô hình tồn kho 3 tầng (Vật lý - Giữ chỗ - Khả dụng) để quản lý bán hàng đồng thời tại quầy và online. | Giải quyết `PB-04` (Lệch tồn kho đa kênh) | - Tỷ lệ hủy đơn hàng online do thiếu hàng giảm về mức **0%**.<br>- Triệt tiêu hoàn toàn **100%** tình trạng tồn kho âm trong CSDL. | Kiểm toán CSDL không có bản ghi tồn kho nào có số lượng $< 0$ (`CHECK on_hand >= 0`). | 🟢 `VERIFIED` / Căn cứ: `05_Development/Pharma_Flow-main/docs/inventory-availability-rules.md` |
| **OBJ-05** | **Minh bạch hóa tài chính & Tính đúng giá vốn (COGS):** Hệ thống tự động ghi nhận giá vốn hàng bán dựa trên giá nhập thực tế của từng lô thuốc được xuất bán theo FEFO. | Giải quyết `PB-05` (Sai lệch giá vốn) | - Cung cấp báo cáo Doanh thu, Giá vốn và Lợi nhuận gộp theo từng ngày/tháng với độ chính xác **100%** theo lô xuất kho. | Đối chiếu khớp đúng giữa số tiền giá vốn trên `sale_item_batch_allocations` với báo cáo tài chính. | 🟢 `VERIFIED` / Căn cứ: `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md` (BR21) |
| **OBJ-06** | **Ngăn ngừa gian lận giá bán & Thất thoát nội bộ:** Khóa cứng quyền tự sửa giá bán niêm yết tại quầy và bảo vệ dữ liệu bằng phân quyền RBAC nghiêm ngặt. | Giải quyết `PB-06` (Gian lận giá quầy) | - Triệt tiêu **100%** tình trạng nhân viên quầy tự ý sửa giá bán niêm yết tại màn hình POS.<br>- Lưu vết **100%** mọi thao tác biến động kho và điều chỉnh hệ thống. | Kiểm tra mã nguồn POS không cho phép can thiệp giá và nhật ký kiểm toán `inventory_movements`. | 🟢 `VERIFIED` / Căn cứ: `00_police/03_PROJECT_RULES.md` |

---

## 5. CÁC BÊN LIÊN QUAN (STAKEHOLDERS ANALYSIS)

Hệ thống PharmaFlow phân định rõ ràng giữa **Các bên liên quan về mặt Nghiệp vụ (Business Stakeholders)** và **Tài khoản Người dùng Đăng nhập Hệ thống (System User Roles)**:

```mermaid
classDiagram
    class Stakeholder {
        <<Business Entity>>
        Vai trò nghiệp vụ
        Nhu cầu cốt lõi
        Lợi ích kỳ vọng
    }
    class SystemAccount {
        <<Security Principal>>
        Mã vai trò (Role ID)
        Tài khoản đăng nhập
        Phạm vi màn hình
    }
    Stakeholder <|-- ChuNhaThuoc : Đóng vai
    Stakeholder <|-- DuocSiQuay : Đóng vai
    Stakeholder <|-- Shipper : Đóng vai
    Stakeholder <|-- BenhNhan : Đóng vai
    Stakeholder <|-- CoQuanYTe : Bên ngoài (No login)
    Stakeholder <|-- NhaCungCap : Bên ngoài (No login)

    ChuNhaThuoc --> SystemAccount : CHU_QUAN_QUAN_TRI
    DuocSiQuay --> SystemAccount : NHAN_VIEN
    Shipper --> SystemAccount : NHAN_VIEN_GIAO_HANG
    BenhNhan --> SystemAccount : KHACH_HANG
```

### Bảng Phân tích Ma trận Các Bên Liên quan

| Bên liên quan (Stakeholder) | Phân loại & Quyền Đăng nhập | Trách nhiệm Nghiệp vụ Chính | Nhu cầu Thực tế & Điểm đau | Lợi ích Kỳ vọng từ Hệ thống |
| :--- | :--- | :--- | :--- | :--- |
| **Chủ nhà thuốc / Dược sĩ phụ trách chuyên môn** | Bên liên quan Nội bộ<br>(Tài khoản: `CHU_QUAN_QUAN_TRI`) | Chịu trách nhiệm pháp lý cao nhất trước Sở Y tế; quản lý dòng tiền, phê duyệt đơn mua PO, thiết lập giá niêm yết và giám sát nhân sự. | - Khó kiểm soát tồn kho cận hạn.<br>- Thiếu số liệu lợi nhuận chính xác.<br>- Sợ thất thoát tiền và gian lận giá của nhân viên. | - Bảng điều khiển Dashboard thời gian thực.<br>- Báo cáo giá vốn chuẩn theo lô.<br>- Khóa quyền sửa giá quầy, phân quyền minh bạch. |
| **Dược sĩ bán lẻ / Nhân viên quầy thuốc** | Bên liên quan Nội bộ<br>(Tài khoản: `NHAN_VIEN`) | Trực tiếp tư vấn sử dụng thuốc, kiểm tra đơn thuốc Rx, quét mã bán lẻ POS, thu tiền và tiếp nhận hàng hóa nhập kho. | - Ùn tắc khách giờ cao điểm.<br>- Mất thời gian nhớ giá và hạn dùng.<br>- Phải ghi chép sổ đơn thuốc thủ công. | - Giao diện POS quét mã vạch tốc độ cao.<br>- Hệ thống tự động nhặt lô FEFO còn hạn.<br>- Form nhập đơn thuốc nhanh gọn, tiện lợi. |
| **Nhân viên giao nhận (Shipper)** | Bên liên quan Nội bộ<br>(Tài khoản: `NHAN_VIEN_GIAO_HANG`) | Tiếp nhận gói hàng từ quầy thuốc, vận chuyển đến tay người mua online, thu tiền COD và cập nhật trạng thái đơn. | - Bị giao nhầm đơn hoặc thiếu hàng.<br>- Khó đối soát tiền mặt thu hộ COD.<br>- Lúng túng khi khách từ chối nhận hàng. | - Danh sách đơn hàng đi giao rõ ràng.<br>- Hỗ trợ ghi nhận lý do giao thất bại để tự động hoàn kho. |
| **Khách hàng / Người bệnh** | Bên liên quan Bên ngoài<br>(Tài khoản: `KHACH_HANG` hoặc Khách vãng lai) | Người có nhu cầu tìm kiếm thuốc, tra cứu hướng dẫn sử dụng, đặt mua thuốc không kê đơn online và theo dõi giao hàng. | - Lo ngại mua phải thuốc giả, thuốc cận hạn.<br>- Khó tìm thông tin cách dùng thuốc.<br>- Bị hủy đơn online do hết hàng bất ngờ. | - Tra cứu thông tin thuốc minh bạch.<br>- Mua hàng online tiện lợi, thanh toán VNPAY/SePay.<br>- Cam kết thuốc còn hạn sử dụng rõ ràng. |
| **Cơ quan Quản lý Y tế (Sở Y tế / Quản lý thị trường)** | Bên liên quan Bên ngoài<br>(**Không có tài khoản đăng nhập**) | Thanh tra, kiểm tra định kỳ tính pháp lý của cơ sở, hồ sơ chứng từ nguồn gốc thuốc, việc bán thuốc kê đơn và chuẩn GPP. | - Nhà thuốc bán chui thuốc kê đơn.<br>- Thuốc không rõ nguồn gốc, trôi nổi.<br>- Sổ sách ghi chép sai lệch, không minh bạch. | - Hệ thống sẵn sàng trích xuất biên lai bán lẻ ghi rõ Số Lô, Hạn Dùng và Bác sĩ kê đơn khi thanh tra. |
| **Nhà cung ứng / Hãng dược phẩm** | Bên liên quan Bên ngoài<br>(**Không có tài khoản đăng nhập**) | Cung cấp dược phẩm, hóa đơn VAT, chứng chỉ chất lượng (COA) và giao hàng theo đơn đặt hàng PO của nhà thuốc. | - Đơn đặt hàng từ nhà thuốc không rõ ràng.<br>- Công nợ thanh toán chậm chạp, đối soát phức tạp. | - Nhận Đơn đặt hàng mua (PO) chuẩn hóa, rõ ràng về số lượng và quy cách đóng gói. |

---

## 6. PHẠM VI NGHIỆP VỤ (BUSINESS SCOPE BOUNDARIES)

Căn cứ theo tài liệu [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) và kết quả kiểm chứng mã nguồn thực tế, phạm vi nghiệp vụ của PharmaFlow được phân ranh giới dứt khoát như sau:

```mermaid
pie title Tỷ lệ Phân bổ 33 Use Cases theo Phạm vi Dự án
    "Phạm vi Đã Triển khai (In-Scope)" : 24
    "Triển khai Một phần (Partial)" : 4
    "Ngoài Phạm vi v1.0 (Out-of-Scope)" : 5
```

### 6.1. Trong Phạm vi Phiên bản v1.0 (In-Scope — Đã xác minh thực tế)
Bao gồm **24 Use Cases cốt lõi** phục vụ vận hành hoàn chỉnh một nhà thuốc độc lập:
1. **Quản trị hệ thống & Xác thực (MOD-SYS):** Đăng ký tài khoản online kèm xác thực email token kích hoạt (`UC01`), Đăng nhập phân quyền 4 vai trò (`UC02`), Đổi mật khẩu/Quên mật khẩu OTP (`UC02`), Quản lý danh sách tài khoản nhân viên quầy và shipper (`UC09`).
2. **Quản lý danh mục & Nhà cung cấp (MOD-CAT):** Quản lý nhóm dược lý Category (`UC10`), Danh mục thuốc Master Data (`UC10`), Hồ sơ nhà cung cấp thuốc hợp pháp (`UC11`).
3. **Mua hàng & Nhập kho (MOD-PUR):** Lập và duyệt đơn mua hàng PO (`UC13`, `UC14`), Tiếp nhận hàng hóa và nhập kho bắt buộc theo Số Lô & Hạn sử dụng (`UC12`).
4. **Quản trị kho & Lô hạn dùng (MOD-INV):** Quản lý tồn kho 3 tầng đa kênh (`SWL 2.5`), Theo dõi trạng thái vòng đời lô thuốc (`UC25`, `UC26`), Cảnh báo tồn kho đáy và cận hạn sử dụng (`UC25`, `UC26`), Điều chỉnh tồn kho đơn lẻ có lưu vết (`SWL 2.6`), Kiểm kê đối soát kho toàn diện (`SWL 2.7`), Nhật ký biến động kho bất biến (`UC33`).
5. **Bán lẻ tại quầy POS (MOD-POS):** Bán lẻ quét mã vạch tốc độ cao (`UC21`), Tự động nhặt lô xuất bán theo FEFO (`UC24`), Thanh toán quầy Tiền mặt / Chuyển khoản QR VietQR (`UC22`).
6. **Thương mại điện tử & Giao vận (MOD-ECO & MOD-FUL):** Tra cứu thuốc và chặn tuyệt đối bán online thuốc kê đơn Rx (`UC03`), Quản lý giỏ hàng online (`UC04`), Đặt hàng giữ chỗ tồn kho tự động kèm thanh toán VNPAY Sandbox / SePay QR (`UC05`), Tiếp nhận đóng gói đơn online tại quầy (`UC06`), Điều phối shipper giao hàng và xử lý tái nhập kho khi giao thất bại (`UC07`).
7. **Báo cáo & Phân tích (MOD-REP):** Bảng điều khiển quản trị Dashboard (`UC15`), Báo cáo Doanh thu, Lợi nhuận gộp theo giá vốn lô thực tế và Top sản phẩm bán chạy (`UC16`).

### 6.2. Triển khai Một phần trong v1.0 (Partially Implemented — Cần hoàn thiện)
Bao gồm **4 Use Cases** đã có nền tảng CSDL hoặc xử lý logic cơ bản nhưng giao diện hoặc tính năng phụ trợ chưa hoàn tất:
1. **Quản lý Đơn thuốc Bác sĩ (`UC28` / `FR-POS-03`):** Đã có bảng `prescriptions`, form POS đã bắt buộc nhập Tên bác sĩ và Cơ sở y tế; *Chưa hỗ trợ tính năng chụp ảnh đơn thuốc bằng camera hoặc quét OCR*.
2. **In Hóa đơn Biên lai POS (`UC23` / `FR-POS-05`):** Đã có mẫu in biên lai chuẩn GPP ghi rõ Số lô và HSD qua lệnh Web Print (`window.print()`); *Chưa tích hợp driver điều khiển máy in nhiệt chuyên dụng ESC/POS khổ 80mm qua Web-Serial API*.
3. **Tích điểm Khách hàng Thân thiết (`UC20` / `FR-CRM-02`):** Đã có trường điểm thưởng trong bảng `customer_profiles`; *Chưa hoàn thiện giao diện cho phép áp điểm trừ tiền trực tiếp trên màn hình bán lẻ POS*.
4. **Hồ sơ Dị ứng & Bệnh án Khách hàng (`UC18` / `FR-CRM-03`):** Đã lưu trữ địa chỉ và thông tin cơ bản; *Chưa có form cập nhật tiền sử dị ứng thuốc của người bệnh*.

### 6.3. Ngoài Phạm vi Phiên bản v1.0 (Out-of-Scope — Đề xuất cho Phase 2)
Bao gồm **5 Use Cases nâng cao** không triển khai trong đợt phát hành v1.0 nhằm đảm bảo tiến độ và tính ổn định:
1. **Kiểm tra Tương tác Thuốc bằng AI (`UC31` / `FR-EXT-01`):** Tích hợp Google Gemini AI để cảnh báo chống chỉ định và tương tác thuốc (DDI).
2. **Dự báo Nhu cầu Mua hàng bằng AI (`UC17` / `FR-EXT-02`):** Thuật toán Machine Learning dự báo số lượng thuốc cần nhập dựa trên lịch sử bán hàng.
3. **Liên thông Cơ sở Dữ liệu Dược Quốc gia (`UC32` / `FR-EXT-03`):** Đồng bộ dữ liệu hóa đơn và đơn thuốc trực tiếp qua DAV API của Cục Quản lý Dược (do môi trường học thuật không được cấp tài khoản định danh quốc gia thực tế).
4. **Quản lý Ca Bán hàng & Bàn giao Két tiền mặt (`UC30` / `FR-EXT-04`):** Quản lý lệch tiền đầu ca và cuối ca của thu ngân.
5. **Chính sách Đổi trả Thuốc từ Khách hàng (`UC29` / `FR-EXT-05`):** Nghiệp vụ hoàn trả thuốc đã bán ra khỏi quầy (theo chuẩn GPP, thuốc đã rời quầy khó kiểm soát điều kiện bảo quản nhiệt độ/độ ẩm nên tạm thời từ chối đổi trả).
6. **Mô hình Chuỗi Nhà thuốc Đa chi nhánh (Multi-Store / Multi-Tenant SaaS):** Hệ thống v1.0 được khóa kiến trúc phục vụ cho một nhà thuốc độc lập duy nhất (Single-Tenant).

---

## 7. DANH SÁCH YÊU CẦU NGHIỆP VỤ CHI TIẾT (BUSINESS REQUIREMENTS SPECIFICATION)

Toàn bộ **35 Yêu cầu Nghiệp vụ (`BRQ-001` đến `BRQ-035`)** được phân nhóm theo 10 phân hệ nghiệp vụ chuẩn hóa. Bảng dưới đây cung cấp đầy đủ thông tin về lý do, bên liên quan, mức ưu tiên MoSCoW, tiêu chí thành công và liên kết truy vết:

```mermaid
graph LR
    subgraph "Nhóm Yêu cầu Nghiệp vụ Cốt lõi (Core Business Requirements)"
        SEC["Hệ thống & Phân quyền<br>BRQ-001 → BRQ-003"]
        CAT["Danh mục & Nhà cung cấp<br>BRQ-004 → BRQ-008"]
        PUR["Mua hàng & Nhập kho<br>BRQ-009 → BRQ-013"]
        INV["Quản trị Kho & FEFO<br>BRQ-014 → BRQ-020"]
        POS["Bán lẻ Quầy & Đơn thuốc<br>BRQ-021 → BRQ-025"]
        ECO["Thương mại điện tử & Giữ kho<br>BRQ-026 → BRQ-028"]
        FUL["Đóng gói & Giao vận<br>BRQ-029 → BRQ-030"]
        REP["Báo cáo Quản trị<br>BRQ-031 → BRQ-032"]
        EXT["Đề xuất Mở rộng Phase 2<br>BRQ-033 → BRQ-035"]
    end
```

### Bảng Ánh xạ Mã Yêu cầu (Traceability Code Mapping)
Để bảo toàn tính nhất quán lịch sử giữa bản thảo sơ khai (v1.0 dùng mã `BR-01` $\rightarrow$ `BR-30`) và bản chuẩn hóa (v2.0 dùng mã `BRQ-001` $\rightarrow$ `BRQ-035`), bảng ánh xạ được quy định:
- `BR-01` $\rightarrow$ `BRQ-001` (Strict RBAC) | `BR-02` $\rightarrow$ `BRQ-002` (Xác thực người dùng) | `BR-03` $\rightarrow$ `BRQ-003` (Bảo vệ phiên làm việc)
- `BR-05` $\rightarrow$ `BRQ-004` (Phân loại Rx/OTC) | `BR-06` $\rightarrow$ `BRQ-005` (Cấm bán Rx online) | `BR-07` $\rightarrow$ `BRQ-006` (SKU & Barcode)
- `BR-08` $\rightarrow$ `BRQ-008` (Nhà cung cấp) | `BR-09` $\rightarrow$ `BRQ-007` (Không xóa cứng) | `BR-10` $\rightarrow$ `BRQ-009` (Duyệt đơn PO)
- `BR-11` $\rightarrow$ `BRQ-011` (Nhập kho theo Lô) | `BR-12` $\rightarrow$ `BRQ-012` (Hạn dùng tối thiểu) | `BR-13` $\rightarrow$ `BRQ-013` (Giá vốn lô)
- `BR-14` $\rightarrow$ `BRQ-014` (Nguyên tắc FEFO) | `BR-15` $\rightarrow$ `BRQ-015` (Cấm bán thuốc quá hạn) | `BR-16` $\rightarrow$ `BRQ-016` (Cấm tồn kho âm)
- `BR-17` $\rightarrow$ `BRQ-017` (Tồn kho 3 tầng) | `BR-18` $\rightarrow$ `BRQ-032` (Cảnh báo cận hạn/đáy) | `BR-19` $\rightarrow$ `BRQ-018` (Lưu vết kiểm toán kho)
- `BR-20` $\rightarrow$ `BRQ-019` & `BRQ-020` (Điều chỉnh & Kiểm kê) | `BR-21` $\rightarrow$ `BRQ-021` (Bán lẻ quét mã POS)
- `BR-22` $\rightarrow$ `BRQ-023` (Kiểm tra đơn thuốc Rx) | `BR-23` $\rightarrow$ `BRQ-022` (Khóa quyền sửa giá quầy) | `BR-24` $\rightarrow$ `BRQ-025` (In lô HSD trên biên lai)
- `BR-25` $\rightarrow$ `BRQ-024` (Đa dạng thanh toán) | `BR-26` $\rightarrow$ `BRQ-026` (Động cơ giữ kho online) | `BR-27` $\rightarrow$ `BRQ-027` (Tự hủy đơn online quá hạn)
- `BR-28` $\rightarrow$ `BRQ-028` (Toàn vẹn VNPAY/SePay) | `BR-29` $\rightarrow$ `BRQ-029` (Trừ tồn kho khi giao hàng) | `BR-30` $\rightarrow$ `BRQ-030` (Tái nhập kho khi giao thất bại)
- Yêu cầu bổ sung chuẩn hóa: `BRQ-010` (Gợi ý đặt hàng an toàn), `BRQ-031` (Phân tách báo cáo quản trị), `BRQ-033` (AI DDI), `BRQ-034` (Đồng bộ Cổng Dược), `BRQ-035` (AI Dự báo mua hàng).

---

### Danh mục Chi tiết 35 Yêu cầu Nghiệp vụ

| Mã BRQ | Tên Yêu cầu Nghiệp vụ | Nội dung Năng lực Nghiệp vụ | Lý do Nghiệp vụ (Giải quyết vấn đề) | Bên liên quan | Mức Ưu tiên | Phạm vi | Tiêu chí Thành công Nghiệp vụ | Nguồn Căn cứ | Trạng thái |
| :---: | :--- | :--- | :--- | :--- | :---: | :---: | :--- | :--- | :---: |
| **BRQ-001** | **Phân quyền vai trò nghiêm ngặt (Strict RBAC)** | Hệ thống phải phân định ranh giới chức năng rõ ràng giữa 4 vai trò: Chủ quán, Dược sĩ, Shipper, Khách hàng. | Ngăn chặn nhân viên truy cập báo cáo tài chính hoặc người ngoài can thiệp dữ liệu quản trị. | Chủ nhà thuốc, Dược sĩ, Shipper | `MUST HAVE` | v1.0 In-Scope | 100% các request vi phạm quyền hạn đều bị chặn và trả mã HTTP 403 Forbidden. | `04_ROLES_PERMISSIONS.md`, `AdminServlet.java` | 🟢 `VERIFIED` |
| **BRQ-002** | **Xác thực danh tính & Kích hoạt tài khoản an toàn** | Khách hàng đăng ký online bắt buộc phải xác thực email qua mã token bí mật trong vòng 24h mới được kích hoạt tài khoản. | Ngăn chặn tài khoản ảo, spam đơn hàng và đảm bảo liên lạc được khi giao hàng. | Khách hàng, Chủ nhà thuốc | `SHOULD HAVE` | v1.0 In-Scope | Tài khoản chưa kích hoạt không thể đăng nhập hoặc đặt mua hàng online. | `AuthenController.java`, `verification_tokens` | 🟢 `VERIFIED` |
| **BRQ-003** | **Bảo vệ mật khẩu & Kiểm soát phiên làm việc** | Toàn bộ mật khẩu phải được băm Bcrypt an toàn; tự động ngắt phiên làm việc sau 30 phút không hoạt động. | Chống rò rỉ dữ liệu khi nhân viên rời khỏi quầy bán thuốc mà quên khóa màn hình. | Dược sĩ, Chủ nhà thuốc | `MUST HAVE` | v1.0 In-Scope | Không thể khôi phục mật khẩu gốc từ CSDL; hết hạn phiên tự chuyển về trang đăng nhập. | `00_police/03_PROJECT_RULES.md`, `UserDAO.java` | 🟢 `VERIFIED` |
| **BRQ-004** | **Phân loại dược phẩm bắt buộc (Rx vs OTC)** | Mọi sản phẩm khi tạo mới bắt buộc phải gán phân loại pháp lý: Không kê đơn (OTC), Kê đơn (Rx) hoặc Kiểm soát đặc biệt. | Tuân thủ Luật Dược 2016 và làm cơ sở kích hoạt các điều kiện kiểm soát bán hàng phụ thuộc. | Chủ nhà thuốc, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | 100% thuốc trong danh mục đều có giá trị `product_type` hợp lệ. | `07_MEDICINE_RULES.md`, `ProductType.java` | 🟢 `VERIFIED` |
| **BRQ-005** | **Cấm bán online thuốc kê đơn & Hạn chế** | Nghiêm cấm tuyệt đối việc thêm vào giỏ hàng hoặc thanh toán trực tuyến đối với thuốc kê đơn Rx và thuốc hạn chế. | Tuân thủ quy định Bộ Y tế cấm kinh doanh thuốc kê đơn qua mạng, bảo vệ tính mạng người bệnh. | Khách hàng, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | Nút "Mua hàng" bị ẩn; nếu gửi request API trực tiếp hệ thống lập tức chặn với mã lỗi `err=rx`. | `CartServlet.java:130`, Luật Dược 2016 | 🟢 `VERIFIED` |
| **BRQ-006** | **Mã định danh duy nhất & Quét Barcode POS** | Mỗi thuốc phải có duy nhất một mã SKU nội bộ và mã vạch thương mại Barcode (nếu có) không được trùng lặp. | Đảm bảo tốc độ quét mã nhận diện sản phẩm tại quầy dưới 1 giây, loại trừ nhầm lẫn thuốc. | Dược sĩ quầy, Khách hàng | `MUST HAVE` | v1.0 In-Scope | CSDL chặn đứng mọi thao tác tạo trùng SKU hoặc Barcode qua Unique Constraints. | `07_MEDICINE_RULES.md`, `ProductDAO.java` | 🟢 `VERIFIED` |
| **BRQ-007** | **Bảo toàn lịch sử thuốc (Không xóa cứng)** | Tuyệt đối không xóa vĩnh viễn dữ liệu thuốc đã phát sinh giao dịch; chỉ chuyển trạng thái Ngừng kinh doanh (Soft Delete). | Bảo toàn dữ liệu kế toán, chứng từ hóa đơn cũ và phục vụ công tác thanh tra y tế hồi tố. | Chủ nhà thuốc, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | Khóa ngoại `RESTRICT` chặn toàn bộ lệnh `DELETE FROM products`; DAO chỉ có hàm `deactivate()`. | `00_police/03_PROJECT_RULES.md`, `ProductDAO.java` | 🟢 `VERIFIED` |
| **BRQ-008** | **Quản lý nhà cung cấp thuốc hợp pháp** | Nhà thuốc chỉ được nhập hàng từ các nhà cung ứng đã được khai báo hồ sơ pháp lý, mã số thuế và thông tin liên lạc rõ ràng. | Đảm bảo 100% nguồn thuốc nhập vào có nguồn gốc xuất xứ hợp pháp theo chuẩn GPP. | Chủ nhà thuốc, Nhà cung cấp | `SHOULD HAVE` | v1.0 In-Scope | Không thể tạo đơn mua PO hoặc phiếu nhập hàng nếu chưa chọn nhà cung cấp hợp lệ. | `01_Planning/03_MODULE_LIST.md`, `SupplierDAO.java` | 🟢 `VERIFIED` |
| **BRQ-009** | **Phân quyền phê duyệt đơn đặt hàng PO** | Đơn đặt hàng gửi cho nhà phân phối bắt buộc phải được thẩm định và phê duyệt bởi tài khoản Chủ nhà thuốc. | Kiểm soát ngân sách mua hàng, hạn chế tình trạng nhân viên tự ý đặt hàng vượt khả năng tài chính. | Chủ nhà thuốc, Dược sĩ quầy | `MUST HAVE` | v1.0 In-Scope | Chỉ tài khoản `CHU_QUAN_QUAN_TRI` mới có nút bấm chuyển trạng thái PO sang `DA_DAT_HANG`. | `PurchaseOrderServlet.java`, `purchase_orders` | 🟢 `VERIFIED` |
| **BRQ-010** | **Tự động gợi ý đặt hàng an toàn** | Hệ thống tự động tính toán và cảnh báo danh sách các mặt hàng có tồn kho khả dụng chạm dưới ngưỡng an toàn tối thiểu. | Ngăn ngừa đứt gãy nguồn cung thuốc điều trị, chủ động nhập hàng trước khi hết sạch thuốc. | Chủ nhà thuốc, Dược sĩ quầy | `SHOULD HAVE` | v1.0 In-Scope | Màn hình cảnh báo liệt kê danh sách thuốc chạm đáy kèm số lượng đề xuất đặt hàng. | `InventoryAlertDAO.java`, `InventoryAlertServlet` | 🟢 `VERIFIED` |
| **BRQ-011** | **Bắt buộc nhập kho theo Số Lô & Hạn Dùng** | Mọi lô hàng khi nhập kho bắt buộc phải ghi nhận chính xác Số lô nhà sản xuất (`batch_number`) và Hạn sử dụng (`expiry_date`). | Đáp ứng điều kiện tiên quyết của chuẩn GPP; làm nền tảng cho thuật toán nhặt hàng FEFO. | Dược sĩ quầy, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | Phiếu nhập kho bị từ chối phê duyệt nếu có bất kỳ dòng sản phẩm nào thiếu số lô hoặc hạn dùng. | `GoodsReceiptServlet.java`, `inventory_batches` | 🟢 `VERIFIED` |
| **BRQ-012** | **Kiểm soát hạn dùng tối thiểu khi tiếp nhận hàng** | Từ chối tiếp nhận các lô thuốc có hạn sử dụng còn lại dưới 6 tháng (hoặc ngưỡng do chủ nhà thuốc quy định) tính từ ngày giao. | Tránh nguy cơ nhập phải thuốc cận hạn từ nhà phân phối dẫn đến việc không kịp bán ra trước khi hết hạn. | Dược sĩ quầy, Chủ nhà thuốc | `SHOULD HAVE` | v1.0 In-Scope | Hệ thống cảnh báo màu đỏ hoặc chặn xác nhận phiếu nhập đối với các lô vi phạm ngưỡng ngày. | `GoodsReceiptServlet.java`, `goods_receipt_items` | 🟢 `VERIFIED` |
| **BRQ-013** | **Tính giá vốn (COGS) theo lô thực tế xuất kho** | Giá vốn hàng bán của từng đơn hàng được tính chính xác dựa trên giá nhập thực tế của chính lô thuốc được xuất bán theo FEFO. | Phản ánh trung thực biên lợi nhuận kinh doanh, loại trừ sai lệch của phương pháp tính bình quân thô sơ. | Chủ nhà thuốc | `SHOULD HAVE` | v1.0 In-Scope | Bảng `sale_item_batch_allocations` lưu vết chính xác số lượng và `cost_price` của từng lô xuất. | `PosDAO.java:310`, `sale_item_batch_allocations` | 🟢 `VERIFIED` |
| **BRQ-014** | **Nguyên tắc xuất kho FEFO tự động tuyệt đối** | Khi bán lẻ hoặc đóng gói đơn hàng, hệ thống tự động ưu tiên nhặt các lô có hạn dùng gần nhất trước (`expiry_date ASC, batch_id ASC`). | Giảm thiểu tối đa lượng thuốc cận hạn bị tồn đọng ở đáy kho, giải quyết triệt để vấn đề `PB-01`. | Dược sĩ quầy, Khách hàng | `MUST HAVE` | v1.0 In-Scope | 100% các đơn bán quầy và online đều được phân bổ lô theo đúng thứ tự ưu tiên hạn sử dụng. | `PosDAO.java:260`, `OnlineOrderDAO.java:180` | 🟢 `VERIFIED` |
| **BRQ-015** | **Nghiêm cấm xuất bán thuốc quá hạn sử dụng** | Hệ thống tự động loại trừ các lô thuốc có `expiry_date <= Ngày hiện tại` ra khỏi danh sách tồn khả dụng bán tại mọi kênh. | Đảm bảo tính mạng an toàn người bệnh; tuân thủ tuyệt đối quy định cấm bán thuốc quá hạn của Bộ Y tế. | Khách hàng, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | Không một viên thuốc hết hạn nào có thể được nhặt vào đơn hàng POS hoặc đơn online. | `InventoryDAO.ALLOCATABLE`, `PosDAO.java` | 🟢 `VERIFIED` |
| **BRQ-016** | **Nghiêm cấm tồn kho âm (Non-Negative Stock)** | Số lượng tồn kho vật lý (`on_hand_quantity`) và tồn kho giữ chỗ (`reserved_quantity`) không bao giờ được phép mang giá trị âm ($< 0$). | Loại bỏ tình trạng bán khống, xuất khống hàng hóa dẫn đến sai lệch số liệu kiểm kê và kế toán. | Chủ nhà thuốc, Dược sĩ quầy | `MUST HAVE` | v1.0 In-Scope | Ràng buộc CSDL `CHECK (on_hand_quantity >= 0)` ngăn chặn mọi hành vi xuất kho vượt tồn. | `db_vi_full.sql:349`, `InventoryDAO.java` | 🟢 `VERIFIED` |
| **BRQ-017** | **Mô hình tồn kho 3 tầng đa kênh (Three-Tier)** | Tách bạch 3 chỉ số tồn kho: Tồn vật lý (`On-Hand`), Tồn giữ chỗ online (`Reserved`), Tồn khả dụng bán (`Available = On-Hand - Reserved`). | Giải quyết bài toán xung đột kênh bán `PB-04`, ngăn ngừa việc bán vượt tồn khi vận hành đồng thời quầy và web. | Dược sĩ quầy, Khách hàng online | `MUST HAVE` | v1.0 In-Scope | Khách đặt online giữ chỗ tồn tức thì; nhân viên quầy POS chỉ thấy và được bán phần tồn khả dụng. | `inventory-availability-rules.md`, `ProductDAO` | 🟢 `VERIFIED` |
| **BRQ-018** | **Nhật ký kiểm toán biến động kho bất biến** | Mọi hành vi làm thay đổi số lượng tồn kho (Nhập hàng, Bán quầy, Xuất giao, Điều chỉnh, Cân đối kiểm kê) đều tự động ghi một dòng nhật ký. | Minh bạch hóa 100% dòng di chuyển của thuốc; phục vụ đối soát nguyên nhân khi xảy ra thừa/thiếu thuốc. | Chủ nhà thuốc, Kiểm toán | `MUST HAVE` | v1.0 In-Scope | Bảng `inventory_movements` lưu đầy đủ loại giao dịch, số lượng trước/sau, người thao tác và thời gian. | `inventory_movements`, `PosDAO.java:315` | 🟢 `VERIFIED` |
| **BRQ-019** | **Kiểm soát điều chỉnh kho đơn lẻ bắt buộc lý do** | Khi phát hiện thuốc bị vỡ hỏng, ẩm mốc hoặc hao hụt, nhân viên điều chỉnh giảm kho bắt buộc phải nhập lý do giải trình cụ thể. | Chống thất thoát thuốc không rõ nguyên nhân, làm cơ sở quy trách nhiệm cá nhân trong ca trực. | Chủ nhà thuốc, Dược sĩ quầy | `MUST HAVE` | v1.0 In-Scope | Không thể gửi phiếu điều chỉnh kho nếu ô lý do bị bỏ trống; phiếu được ghi nhận vào nhật ký kiểm toán. | `InventoryAdjustmentServlet.java`, `inventory_adjustments` | 🟢 `VERIFIED` |
| **BRQ-020** | **Thẩm quyền phê duyệt cân đối chênh lệch kiểm kê** | Phiếu kiểm kê kho định kỳ nếu có phát sinh chênh lệch giữa số lượng thực tế và số liệu phần mềm bắt buộc phải do Chủ nhà thuốc duyệt. | Ngăn chặn nhân viên tự ý xóa dấu vết thất thoát hàng hóa thông qua tính năng cân đối kiểm kê. | Chủ nhà thuốc | `SHOULD HAVE` | v1.0 In-Scope | Chỉ tài khoản Admin mới có nút bấm "Hoàn tất & Cân đối kho" (`HOAN_TAT`) trên phiếu kiểm kê. | `StocktakeServlet.java`, `stocktakes` | 🟢 `VERIFIED` |
| **BRQ-021** | **Bán lẻ tốc độ cao qua giao diện quầy POS** | Giao diện POS tối ưu hóa cho thao tác bằng bàn phím và đầu đọc mã vạch, tự động thêm sản phẩm và tính tổng tiền tức thời. | Giải quyết triệt để tình trạng ùn tắc khách tại quầy giờ cao điểm (`PB-02`). | Dược sĩ quầy, Khách hàng | `MUST HAVE` | v1.0 In-Scope | Dược sĩ hoàn tất một đơn bán lẻ dưới 30 giây mà không cần chạm vào chuột máy tính. | `PosServlet.java`, `pos/dashboard.jsp` | 🟢 `VERIFIED` |
| **BRQ-022** | **Khóa quyền tự ý thay đổi đơn giá bán tại quầy** | Đơn giá bán lẻ được đọc trực tiếp từ CSDL theo niêm yết của Chủ quán; nhân viên quầy POS tuyệt đối không thể sửa giá trên giỏ hàng. | Triệt tiêu nguy cơ gian lận nâng giá bán trục lợi hoặc hạ giá bán cho người quen gây thất thoát (`PB-06`). | Chủ nhà thuốc, Khách hàng | `MUST HAVE` | v1.0 In-Scope | Bên trong Transaction thanh toán POS, hệ thống bỏ qua giá client gửi lên và đọc lại từ CSDL. | `PosDAO.java:235`, `products.selling_price` | 🟢 `VERIFIED` |
| **BRQ-023** | **Bắt buộc ghi nhận đơn thuốc khi bán thuốc Rx** | Khi giỏ hàng có chứa thuốc kê đơn (`KE_DON`), hệ thống bắt buộc Dược sĩ phải kiểm tra đơn thuốc, nhập tên Bác sĩ và Cơ sở khám chữa bệnh. | Đảm bảo tuân thủ 100% Thông tư 52/2017/TT-BYT; lưu vết bằng chứng thanh tra y tế (`PB-03`). | Dược sĩ quầy, Cơ quan Y tế | `MUST HAVE` | v1.0 In-Scope | Bảng `prescriptions` tự động lưu một dòng kiểm toán gắn với mã hóa đơn bán lẻ `sale_transactions`. | `PosDAO.java:160, 245-255`, `prescriptions` | 🟢 `VERIFIED` |
| **BRQ-024** | **Đa dạng phương thức thanh toán tại quầy POS** | Hỗ trợ thanh toán linh hoạt: Tiền mặt (`TIEN_MAT`), Chuyển khoản QR động VietQR (`CHUYEN_KHOAN`) và Thẻ ngân hàng (`THE`). | Thuận tiện cho người mua thuốc, giảm phụ thuộc vào tiền mặt và hạn chế sai sót đếm tiền lẻ. | Khách hàng, Dược sĩ quầy | `SHOULD HAVE` | v1.0 In-Scope | Mọi giao dịch POS đều được lưu vết phương thức thanh toán chính xác để đối soát két tiền cuối ngày. | `PosDAO.java:PAYMENT_METHODS`, `sale_transactions` | 🟢 `VERIFIED` |
| **BRQ-025** | **Minh bạch thông tin Lô & HSD trên biên lai** | Hóa đơn biên lai bán lẻ in ra cho người bệnh bắt buộc phải thể hiện rõ: Tên thuốc, Số lượng, Đơn giá, Số Lô sản xuất và Hạn dùng. | Giúp người bệnh yên tâm về chất lượng thuốc và làm bằng chứng pháp lý khi cần truy xuất thông tin y tế. | Khách hàng, Dược sĩ quầy | `SHOULD HAVE` | v1.0 Partial | Biên lai in qua lệnh Web Print thể hiện đầy đủ các trường thông tin quy định của chuẩn GPP. | `pos/pos-detail.jsp`, Thông tư 02/2018/TT-BYT | 🟡 `PARTIAL` |
| **BRQ-026** | **Động cơ giữ hàng tự động khi đặt online** | Khi khách đặt đơn online thành công, hệ thống tự động tăng `reserved_quantity` để giữ thuốc mà không trừ tồn vật lý `on_hand`. | Bảo đảm luôn có hàng để đóng gói cho khách online, không sợ bị khách mua tại quầy tranh chấp mất hàng. | Khách hàng online, Dược sĩ | `MUST HAVE` | v1.0 In-Scope | Thuốc bị giữ chỗ ngay lập tức bị trừ khỏi tồn khả dụng bán tại quầy POS của các khách hàng khác. | `OnlineOrderDAO.java:185`, `inventory_batches` | 🟢 `VERIFIED` |
| **BRQ-027** | **Tự động hủy giữ chỗ khi đơn online quá hạn** | Nếu đơn hàng trực tuyến chọn cổng thanh toán VNPAY nhưng không thanh toán trong vòng 15 phút, hệ thống tự hủy đơn và nhả tồn kho giữ chỗ. | Tránh tình trạng khách giữ ảo làm thuốc bị đóng băng trong kho mà không bán được cho người khác. | Chủ nhà thuốc, Khách hàng khác | `SHOULD HAVE` | v1.0 In-Scope | Lượng tồn `reserved_quantity` được trừ trả lại trạng thái khả dụng cho quầy POS tiếp tục bán. | `OnlineOrderDAO.java:cancelUnpaidOrder()`, `VnpayIpnServlet`| 🟢 `VERIFIED` |
| **BRQ-028** | **Toàn vẹn giao dịch thanh toán trực tuyến** | Tích hợp cổng thanh toán VNPAY Sandbox và webhook SePay QR với cơ chế đối soát chữ ký số bảo mật và IPN tự động. | Đảm bảo tiền vào tài khoản ngân hàng nhà thuốc thì đơn hàng mới tự động chuyển trạng thái "Đã thanh toán". | Chủ nhà thuốc, Khách hàng online | `MUST HAVE` | v1.0 In-Scope | Không xảy ra lỗi lệch tiền hoặc đơn hàng chưa thanh toán mà hệ thống đã báo thành công. | `VnpayPaymentServlet.java`, `SePayWebhookServlet.java` | 🟢 `VERIFIED` |
| **BRQ-029** | **Trừ tồn kho vật lý thực tế khi bàn giao Shipper** | Khi nhân viên quầy đóng gói xong và bàn giao kiện hàng cho Shipper đi giao (`DANG_GIAO`), hệ thống mới đồng thời trừ `on_hand` và nhả `reserved`. | Đảm bảo số liệu tồn kho vật lý trong quầy luôn khớp đúng 100% với số lượng thuốc thực tế còn nằm trên giá kệ. | Dược sĩ quầy, Shipper | `MUST HAVE` | v1.0 In-Scope | Thuốc chính thức rời khỏi nhà thuốc được ghi nhận bằng một movement xuất kho giao hàng. | `DeliveryDAO.java:assignShipper()`, `inventory_movements` | 🟢 `VERIFIED` |
| **BRQ-030** | **Cơ chế tái nhập kho khi giao hàng thất bại** | Nếu Shipper không liên lạc được với khách hoặc khách từ chối nhận, khi bàn giao hàng trả về quầy, hệ thống tự cộng hoàn lại tồn kho. | Không làm thất thoát số lượng thuốc giao không thành công, khôi phục tồn kho chính xác về đúng lô ban đầu. | Shipper, Dược sĩ quầy | `SHOULD HAVE` | v1.0 In-Scope | Số lượng thuốc hoàn trả được cộng lại vào `on_hand_quantity` của chính lô thuốc đã xuất đi. | `DeliveryServlet.java:handleReturn()`, `inventory_batches` | 🟢 `VERIFIED` |
| **BRQ-031** | **Phân tách báo cáo quản trị và bảo mật doanh số** | Nhân viên quầy và Shipper tuyệt đối không được xem báo cáo tổng doanh thu, lợi nhuận thuần hoặc biên lãi của nhà thuốc. | Bảo mật thông tin kinh doanh nhạy cảm của cơ sở kinh doanh, chống rò rỉ dữ liệu tài chính ra bên ngoài. | Chủ nhà thuốc | `MUST HAVE` | v1.0 In-Scope | Endpoint `/admin/reports` chỉ cấp quyền duy nhất cho tài khoản `CHU_QUAN_QUAN_TRI`. | `ReportServlet.java`, `04_ROLES_PERMISSIONS.md` | 🟢 `VERIFIED` |
| **BRQ-032** | **Cảnh báo tức thời thuốc cận hạn và tồn kho đáy** | Bảng điều khiển quản trị hiển thị trực quan các thẻ cảnh báo: Lô sắp hết hạn (dưới ngưỡng cảnh báo N ngày) và Thuốc sắp hết hàng. | Giúp chủ nhà thuốc chủ động lên chương trình bán xả hàng cận hạn và kịp thời đặt hàng bổ sung. | Chủ nhà thuốc, Dược sĩ quầy | `SHOULD HAVE` | v1.0 In-Scope | Dashboard quản trị hiển thị chính xác số lượng lô cận hạn dựa trên tham số cài đặt của nhà thuốc. | `InventoryAlertServlet.java`, `inventory_alert_settings` | 🟢 `VERIFIED` |
| **BRQ-033** | **Kiểm tra xung đột & Tương tác thuốc bằng AI (DDI)** | Hệ thống tự động phân tích đơn thuốc và cảnh báo Dược sĩ các tương tác thuốc nguy hiểm (Drug-Drug Interaction) trước khi bán. | Nâng cao chất lượng tư vấn lâm sàng, bảo vệ an toàn tính mạng người bệnh khỏi sốc thuốc hoặc tương tác có hại. | Dược sĩ quầy, Khách hàng | `WON'T HAVE` | Phase 2 (Roadmap) | Đưa ra cảnh báo mức độ tương tác (Nặng, Vừa, Nhẹ) dựa trên phân tích hoạt chất thuốc. | `01_Planning/02_PROJECT_SCOPE.md` (UC31) | ⚪ `PENDING` |
| **BRQ-034** | **Đồng bộ dữ liệu với Cổng Dược Quốc Gia (DAV API)** | Tự động xuất hoặc đẩy dữ liệu đơn thuốc, hóa đơn bán lẻ và số lô nhập xuất lên Cơ sở dữ liệu Dược Quốc gia của Bộ Y tế. | Tuân thủ quy định pháp luật bắt buộc của Bộ Y tế về kết nối liên thông nhà thuốc toàn quốc theo Quyết định 540/QĐ-BYT. | Cơ quan Y tế, Chủ nhà thuốc | `COULD HAVE` | Phase 2 (Roadmap) | Đồng bộ thành công gói tin XML/JSON chuẩn lên máy chủ Cục Quản lý Dược mà không bị từ chối. | `01_Planning/02_PROJECT_SCOPE.md` (UC32) | ⚪ `PENDING` |
| **BRQ-035** | **Dự báo nhu cầu bán hàng bằng AI (AI Demand Forecasting)** | Áp dụng trí tuệ nhân tạo để phân tích xu hướng dịch bệnh mùa và lịch sử tiêu thụ nhằm tự động đề xuất số lượng đặt mua PO tối ưu. | Tối ưu hóa vốn lưu động, giảm chi phí lưu kho và hạn chế tối đa rủi ro tồn ứ hàng khó bán. | Chủ nhà thuốc | `WON'T HAVE` | Phase 2 (Roadmap) | Dự báo sát thực tế nhu cầu tiêu thụ các nhóm thuốc cảm cúm, sốt xuất huyết theo chu kỳ thời tiết. | `01_Planning/02_PROJECT_SCOPE.md` (UC17) | ⚪ `PENDING` |

---

## 8. TỔNG QUAN QUY TRÌNH NGHIỆP VỤ (BUSINESS PROCESS OVERVIEW)

Hệ thống PharmaFlow số hóa và kết nối xuyên suốt 7 luồng nghiệp vụ cốt lõi (Core Business Workflows) của nhà thuốc tư nhân:

```mermaid
flowchart TD
    subgraph "Luồng Mua & Nhập Kho"
        PO["Lập Đơn Mua PO (SWL 2.4)<br>Chủ tiệm duyệt"] --> GR["Tiếp Nhận & Nhập Kho theo Lô (SWL 2.4)<br>Kiểm tra Số Lô & HSD >= 6 tháng"]
    end

    subgraph "Luồng Quản Trị Kho"
        GR --> Stock["Lưu Trữ Kho & Tính Tồn Kho 3 Tầng<br>Theo dõi trạng thái Lô (SWL 2.5)"]
        Stock --> Adjust["Điều Chỉnh Kho Vỡ Hỏng (SWL 2.6)<br>Bắt buộc ghi rõ lý do"]
        Stock --> Audit["Kiểm Kê Kho Định Kỳ (SWL 2.7)<br>Chủ tiệm duyệt cân đối"]
    end

    subgraph "Luồng Xuất Bán"
        Stock -->|Bán lẻ trực tiếp| POS["Bán Lẻ Quầy POS (SWL 2.3)<br>FEFO tự động + Kiểm soát đơn Rx"]
        Stock -->|Bán trực tuyến| ECom["Đặt Mua Online (SWL 2.1)<br>Cấm Rx + Tự động giữ kho Reserved"]
        ECom --> Fulfill["Đóng Gói & Điều Phối Shipper (SWL 2.2)<br>Trừ On-Hand khi đi giao"]
        Fulfill -->|Giao thất bại| Return["Tái Nhập Kho Hoàn Lô Cũ (SWL 2.2)"]
    end
```

### Tóm tắt 7 Luồng Nghiệp vụ Chính (SWL 2.1 – SWL 2.7)
1. **Quy trình Đặt hàng Trực tuyến & Giữ kho Tự động (SWL 2.1):** Khách hàng duyệt sản phẩm trên Storefront (chỉ thấy thuốc OTC còn tồn khả dụng) $\rightarrow$ Thêm vào giỏ $\rightarrow$ Đặt hàng $\rightarrow$ Hệ thống tăng `reserved_quantity` để giữ thuốc $\rightarrow$ Khách thanh toán VNPAY/SePay trong 15 phút hoặc chọn COD $\rightarrow$ Đơn hàng chuyển sang trạng thái chờ xử lý đóng gói. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 1.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%201.md))*.
2. **Quy trình Đóng gói & Điều phối Giao vận (SWL 2.2):** Nhân viên quầy tiếp nhận đơn online $\rightarrow$ Nhặt thuốc theo đúng số lô hệ thống đã cấp $\rightarrow$ Đóng gói $\rightarrow$ Bàn giao cho Shipper (`DANG_GIAO`) đồng thời trừ `on_hand` và nhả `reserved` $\rightarrow$ Shipper giao thành công thu tiền COD hoặc hoàn hàng về quầy tái nhập kho nếu thất bại. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 2.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%202.md))*.
3. **Quy trình Bán lẻ tại Quầy POS & Kiểm soát Rx (SWL 2.3):** Khách đến quầy $\rightarrow$ Dược sĩ quét mã vạch sản phẩm $\rightarrow$ Hệ thống tự động nhặt lô có hạn dùng gần nhất theo FEFO $\rightarrow$ Nếu có thuốc Rx, bắt buộc xác nhận đơn thuốc và nhập tên Bác sĩ, Viện $\rightarrow$ Đọc giá niêm yết từ CSDL $\rightarrow$ Khách thanh toán (Tiền mặt/QR/Thẻ) $\rightarrow$ In biên lai chuẩn GPP và tự động trừ kho tức thời. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 3.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%203.md))*.
4. **Quy trình Mua hàng & Nhập kho theo Lô (SWL 2.4):** Dược sĩ lập đơn mua PO khi thuốc chạm ngưỡng tồn kho an toàn $\rightarrow$ Chủ tiệm thẩm định và phê duyệt PO $\rightarrow$ Gửi PO cho nhà cung cấp $\rightarrow$ Hàng về đến nhà thuốc $\rightarrow$ Dược sĩ kiểm tra ngoại quan, số lô và HSD $\rightarrow$ Xác nhận phiếu nhập kho (GR) $\rightarrow$ Hệ thống tự động sinh các bản ghi Lô kho mới. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 4.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%204.md))*.
5. **Quy trình Quản trị Lô & Cảnh báo Hạn dùng (SWL 2.5):** Hệ thống định kỳ quét các lô thuốc $\rightarrow$ Cập nhật trạng thái (`CO_SAN`, `SAP_HET_HAN`, `HET_HAN`, `BI_KHOA`, `HET_HANG`) $\rightarrow$ Kích hoạt cảnh báo màu vàng/đỏ trên Dashboard quản trị $\rightarrow$ Tự động loại trừ các lô hết hạn khỏi tồn khả dụng bán hàng. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 5.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%205.md))*.
6. **Quy trình Điều chỉnh Kho Đơn lẻ (SWL 2.6):** Phát hiện thuốc vỡ hỏng, đổ vỡ, ẩm mốc $\rightarrow$ Dược sĩ lập phiếu điều chỉnh kho $\rightarrow$ Nhập số lượng giảm và bắt buộc giải trình lý do $\rightarrow$ Hệ thống trừ kho và ghi nhận vào sổ nhật ký kiểm toán biến động. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 6.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%206.md))*.
7. **Quy trình Kiểm kê Đối soát Định kỳ (SWL 2.7):** Chủ tiệm tạo đợt kiểm kê $\rightarrow$ Dược sĩ đếm số lượng thực tế của từng lô trên giá kệ và nhập vào hệ thống $\rightarrow$ Hệ thống tự so sánh với số liệu phần mềm và tính ra chênh lệch $\rightarrow$ Chủ tiệm xem xét giải trình và duyệt cân đối kho tự động. *(Chi tiết dẫn chiếu: [`02_Requirement/7mainflow/Description SWL 7.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/Description%20SWL%207.md))*.

---

## 9. DỮ LIỆU NGHIỆP VỤ TRỌNG YẾU (CORE BUSINESS DATA CONCEPTS)

PharmaFlow quản lý 8 nhóm thực thể dữ liệu nghiệp vụ cốt lõi sau (trình bày theo giác độ thực thể kinh doanh, không thiết kế bảng CSDL kỹ thuật):

```mermaid
erDiagram
    DANH_MUC_THUOC ||--o{ LO_KHO : "được lưu trữ theo"
    NHA_CUNG_CAP ||--o{ DON_MUA_HANG : "tiếp nhận đơn"
    DON_MUA_HANG ||--o{ PHIEU_NHAP_KHO : "giao hàng thành"
    PHIEU_NHAP_KHO ||--o{ LO_KHO : "sinh ra các"
    LO_KHO ||--o{ HOA_DON_POS : "xuất bán lẻ theo FEFO"
    HOA_DON_POS ||--o| DON_THUOC_BAC_SI : "lưu vết đơn kê"
    LO_KHO ||--o{ DON_HANG_ONLINE : "giữ chỗ và xuất giao"
    KHACH_HANG ||--o{ DON_HANG_ONLINE : "đặt mua trực tuyến"
```

1. **Dữ liệu Danh mục Thuốc (Medicine Catalog Data):**
   - *Mục đích sử dụng:* Lưu trữ thông tin gốc định danh của từng loại thuốc được phép kinh doanh.
   - *Thành phần nghiệp vụ chính:* Tên thương mại, Tên hoạt chất chính, Hàm lượng/Nồng độ, Dạng bào chế, Hãng sản xuất, Số đăng ký lưu hành (SĐK) của Bộ Y tế, Phân loại pháp lý (OTC, Rx, Hạn chế), Đơn vị tính bán lẻ cơ bản (Hộp, Chai, Vỉ, Viên), Đơn giá bán lẻ niêm yết, Cờ cho phép bán trực tuyến, Trạng thái hoạt động (Đang bán / Ngừng bán).
2. **Dữ liệu Lô kho & Hạn dùng (Batch & Expiry Data):**
   - *Mục đích sử dụng:* Theo dõi nguồn gốc xuất xứ, vị trí lưu trữ và tính hợp lệ về thời hạn sử dụng của từng đợt hàng nhập về.
   - *Thành phần nghiệp vụ chính:* Số Lô sản xuất (`batch_number`), Ngày hết hạn (`expiry_date`), Số lượng tồn vật lý trên giá kệ (`on_hand_quantity`), Số lượng tồn đang giữ cho đơn online (`reserved_quantity`), Giá vốn nhập của lô (`cost_price`), Vị trí tủ/kệ trong kho (`storage_location`), Trạng thái lô hàng (`CO_SAN`, `SAP_HET_HAN`, `HET_HAN`, `BI_KHOA`, `HET_HANG`).
3. **Dữ liệu Nhà Cung Cấp (Supplier Data):**
   - *Mục đích sử dụng:* Quản lý mạng lưới đối tác cung ứng dược phẩm hợp pháp của cơ sở.
   - *Thành phần nghiệp vụ chính:* Tên công ty/nhà phân phối, Người liên hệ, Số điện thoại, Email đặt hàng, Địa chỉ kho/trụ sở, Mã số thuế và giấy phép kinh doanh thuốc, Trạng thái hợp tác.
4. **Dữ liệu Mua hàng & Nhập kho (Procurement & Receipt Data):**
   - *Mục đích sử dụng:* Theo dõi vòng đời đơn đặt hàng gửi nhà phân phối và chứng từ nhập kho vật lý.
   - *Thành phần nghiệp vụ chính:* Đơn đặt hàng mua (`PO`) kèm trạng thái phê duyệt (Bản nháp, Đã duyệt, Đã hủy); Phiếu nhập kho (`Goods Receipt`) kèm thông tin hóa đơn VAT người giao, ngày tiếp nhận, kết quả kiểm nghiệm ngoại quan từng lô (Chấp nhận / Từ chối kèm lý do).
5. **Dữ liệu Bán lẻ Quầy POS & Đơn thuốc (POS Sales & Prescription Data):**
   - *Mục đích sử dụng:* Ghi nhận giao dịch bán thuốc trực tiếp, phân bổ lô xuất FEFO và bằng chứng kiểm toán đơn thuốc Rx.
   - *Thành phần nghiệp vụ chính:* Hóa đơn bán lẻ (`Sale Transaction`), Danh sách thuốc xuất bán, Phương thức thanh toán (Tiền mặt, QR, Thẻ), Nhân viên bán hàng; Bản ghi đơn thuốc (`Prescription`) lưu Họ tên Bác sĩ kê đơn, Tên Bệnh viện/Phòng khám cấp đơn và xác nhận kiểm tra đơn hợp lệ.
6. **Dữ liệu Đơn hàng Online & Giao vận (E-Commerce & Delivery Data):**
   - *Mục đích sử dụng:* Quản lý quy trình đặt hàng từ xa, giữ chỗ tồn kho và điều phối giao hàng tận nhà.
   - *Thành phần nghiệp vụ chính:* Đơn hàng online, Giỏ hàng, Thông tin nhận hàng (Địa chỉ, số điện thoại, ghi chú giao), Trạng thái đơn (Chờ xử lý, Đang giao, Hoàn tất, Đã hủy), Thông tin thanh toán online (Mã giao dịch VNPAY, mã tham chiếu ngân hàng SePay, thời gian thanh toán), Nhân viên giao hàng (Shipper) tiếp nhận đơn, Kết quả giao hàng.
7. **Dữ liệu Hồ sơ Khách hàng (Customer Profile Data):**
   - *Mục đích sử dụng:* Nhận diện khách hàng thân thiết, phục vụ giao hàng và chăm sóc sức khỏe.
   - *Thành phần nghiệp vụ chính:* Họ tên, Số điện thoại, Email, Địa chỉ giao hàng mặc định, Điểm thưởng tích lũy, Lịch sử mua hàng.
8. **Dữ liệu Kiểm kê & Biến động Kho (Stocktake & Audit Log Data):**
   - *Mục đích sử dụng:* Phục vụ đối soát kiểm kê định kỳ và kiểm toán toàn vẹn mọi biến động số lượng thuốc.
   - *Thành phần nghiệp vụ chính:* Phiếu kiểm kê đợt, Số lượng hệ thống vs Số lượng đếm thực tế, Chênh lệch thừa/thiếu; Dòng nhật ký biến động kho ghi nhận mã lô, loại biến động (Nhập, Xuất quầy, Xuất online, Điều chỉnh, Cân đối), người thực hiện và mốc thời gian.

---

## 10. RÀNG BUỘC, GIẢ ĐỊNH & PHỤ THUỘC (CONSTRAINTS, ASSUMPTIONS & DEPENDENCIES)

### 10.1. Ràng buộc Nghiệp vụ Đã Xác nhận (Confirmed Constraints)
- **Ràng buộc Pháp lý Dược học:**
  - Bắt buộc tuân thủ 100% Thông tư 52/2017/TT-BYT: Cấm bán thuốc kê đơn Rx nếu không có đơn thuốc hợp lệ; cấm tuyệt đối bán thuốc Rx qua kênh trực tuyến (Luật Dược 2016).
  - Thuốc hết hạn sử dụng (`expiry_date <= Ngày hiện tại`) bị cấm xuất bán dưới mọi hình thức (Chuẩn GPP Thông tư 02/2018/TT-BYT).
  - Nghiêm cấm xóa cứng vĩnh viễn dữ liệu thuốc và giao dịch lịch sử nhằm phục vụ lưu trữ hồ sơ thanh tra y tế tối thiểu 2 năm.
- **Ràng buộc Công nghệ Đã Khóa (Locked Technical Constraints):**
  - Ngôn ngữ & Nền tảng: **Java 17 LTS**, **Jakarta EE 10** chạy trên máy chủ ứng dụng **Apache Tomcat 10.1.x**.
  - Kiến trúc: **Thuần MVC (Model-View-Controller)** sử dụng Servlet + DAO + JDBC + JSP + JSTL. **Nghiêm cấm tuyệt đối việc sử dụng Spring Framework, Spring Boot, Hibernate ORM hoặc Lombok** (theo quy định đồ án `00_police/03_PROJECT_RULES.md`).
  - Hệ quản trị CSDL: **MySQL 8.0**, giao dịch ACID, khóa bi quan `SELECT ... FOR UPDATE` khi trừ tồn kho.
  - Mô hình triển khai: Độc lập cho một cơ sở nhà thuốc tư nhân (**Single-Tenant**).

### 10.2. Giả định Nghiệp vụ Cần Kiểm chứng (Business Assumptions)
- **Giả định 1 (Thiết bị phần cứng quầy thuốc):** Nhà thuốc được trang bị máy tính kết nối Internet ổn định, đầu đọc mã vạch quét cổng USB/quang học và máy in khổ A4/A5 hoặc máy in nhiệt có hỗ trợ trình duyệt web.
- **Giả định 2 (Nguồn cung ứng):** Mọi lô thuốc nhập từ nhà phân phối đều có bao bì in rõ Số lô và Hạn dùng theo đúng quy chế ghi nhãn thuốc của Bộ Y tế.
- **Giả định 3 (Năng lực nhân viên):** Dược sĩ đứng quầy có chứng chỉ hành nghề hoặc bằng cấp chuyên môn dược, đủ năng lực đọc hiểu đơn thuốc của bác sĩ và hướng dẫn liều dùng cho bệnh nhân.

### 10.3. Sự Phụ thuộc Bên ngoài (External Dependencies)
- **Cổng Thanh toán Trực tuyến:** Hoạt động thanh toán trực tuyến phụ thuộc vào tính sẵn sàng của hệ thống Sandbox VNPAY và Webhook của cổng thanh toán SePay QR.
- **Hạ tầng Mạng Viễn thông & Email:** Việc gửi mã OTP kích hoạt tài khoản phụ thuộc vào dịch vụ SMTP chuyển phát email (Google Gmail SMTP).

### 10.4. Các Quyết định Còn Chờ (Pending Decisions)
- *Thời gian hủy giữ chỗ đơn ship COD:* Đơn hàng online thanh toán trực tuyến tự hủy sau 15 phút. Cần quyết định mốc thời gian giữ hàng tối đa cho đơn COD (Đề xuất: 4 giờ làm việc).
- *Cơ chế quy đổi đơn vị cắt liều:* Quyết định thời điểm triển khai bảng quy đổi Hộp $\rightarrow$ Vỉ $\rightarrow$ Viên trên cùng 1 SKU (Đề xuất: Chuyển sang Phase 2).

---

## 11. TIÊU CHÍ THÀNH CÔNG TỔNG THỂ (OVERALL SUCCESS METRICS)

Hiệu quả của việc triển khai PharmaFlow vào vận hành thực tế được đánh giá dựa trên 5 tiêu chí thành công cấp chiến lược:

| STT | Tiêu chí Đánh giá Nghiệp vụ | Phương pháp Đo lường & Nguồn Dữ liệu | Mục tiêu Kỳ vọng (Target Metric) |
| :---: | :--- | :--- | :--- |
| **1** | **Mức độ giảm thiểu thất thoát thuốc quá hạn** | So sánh tổng giá trị thuốc phải tiêu hủy do hết hạn trước và sau khi áp dụng phần mềm (dữ liệu báo cáo kiểm kê). | Giảm tối thiểu **70%** giá trị thuốc hết hạn; tỷ lệ hủy duy trì ở mức $< 1\%$ tổng tồn kho. *(Cần xác nhận)* |
| **2** | **Tốc độ thanh toán phục vụ khách tại quầy POS** | Đo thời gian trung bình hoàn tất giao dịch cho 100 lượt khách hàng trong giờ cao điểm qua nhật ký hệ thống. | Thời gian trung bình $\le 30$ giây/giao dịch; không phát sinh sai sót giá bán niêm yết. *(Cần xác nhận)* |
| **3** | **Độ chính xác và toàn vẹn của Tồn kho Đa kênh** | Kiểm toán đối soát kho đột xuất: So sánh số lượng thuốc thực tế trên giá kệ với số liệu tồn kho khả dụng trên hệ thống. | Tỷ lệ sai lệch tồn kho $< 0.5\%$; hoàn toàn không phát sinh trường hợp tồn kho âm hoặc bán vượt tồn. |
| **4** | **Mức độ tuân thủ quy chuẩn Dược GPP & Đơn thuốc** | Thanh tra ngẫu nhiên 50 hóa đơn bán lẻ thuốc kê đơn tại quầy và 50 đơn hàng online. | **100%** hóa đơn bán lẻ thuốc Rx có lưu vết thông tin Bác sĩ; **0%** đơn hàng online chứa thuốc kê đơn. |
| **5** | **Tính sẵn sàng và hài lòng của người sử dụng** | Khảo sát mức độ hài lòng của Chủ tiệm và Dược sĩ quầy sau 30 ngày vận hành thử nghiệm. | Điểm đánh giá mức độ tiện lợi và dễ sử dụng đạt từ **85/100** điểm trở lên. |

---

## 12. MA TRẬN TRUY VẾT YÊU CẦU NGHIỆP VỤ (BUSINESS TRACEABILITY MATRIX)

Ma trận dưới đây thiết lập chuỗi truy vết logic hoàn chỉnh từ **Mục tiêu Kinh doanh (`OBJ`) $\rightarrow$ Yêu cầu Nghiệp vụ (`BRQ`) $\rightarrow$ Phân hệ Module $\rightarrow$ Yêu cầu Chức năng (`FR`) & User Story (`US`) $\rightarrow$ Nguồn căn cứ**:

| Mã Mục tiêu | Mã BRQ | Phân hệ Module | Mã FR Tương ứng | Mã User Story | Nguồn Căn cứ & File Kiểm chứng |
| :---: | :---: | :--- | :--- | :--- | :--- |
| **OBJ-06** | `BRQ-001` | `MOD-SYS` (Hệ thống & Phân quyền) | `FR-SYS-03`, `FR-SYS-05` | `US-SYS-02`, `US-SYS-03` | `04_ROLES_PERMISSIONS.md`, `AdminServlet.java` |
| **OBJ-06** | `BRQ-002` | `MOD-SYS` (Xác thực người dùng) | `FR-SYS-01`, `FR-SYS-02` | `US-SYS-01` | `AuthenController.java`, `verification_tokens` |
| **OBJ-06** | `BRQ-003` | `MOD-SYS` (Bảo vệ phiên làm việc) | `FR-SYS-03`, `FR-SYS-04` | `US-SYS-02` | `00_police/03_PROJECT_RULES.md`, `UserDAO.java` |
| **OBJ-03** | `BRQ-004` | `MOD-CAT` (Danh mục Dược phẩm) | `FR-CAT-02` | `US-CAT-01` | `07_MEDICINE_RULES.md`, `ProductType.java` |
| **OBJ-03** | `BRQ-005` | `MOD-CAT` (Chặn bán Rx online) | `FR-ECO-01` | `US-ECO-01` | `CartServlet.java:130`, Luật Dược 2016 |
| **OBJ-02** | `BRQ-006` | `MOD-CAT` (Định danh SKU & Barcode) | `FR-CAT-02`, `FR-POS-01` | `US-CAT-01`, `US-POS-01` | `07_MEDICINE_RULES.md`, `ProductDAO.java` |
| **OBJ-06** | `BRQ-007` | `MOD-CAT` (Không xóa cứng thuốc) | `FR-CAT-02` | `US-CAT-02` | `07_MEDICINE_RULES.md`, `ProductDAO.deactivate()` |
| **OBJ-03** | `BRQ-008` | `MOD-CAT` (Hồ sơ Nhà cung cấp) | `FR-CAT-03` | `US-PUR-01` | `01_Planning/03_MODULE_LIST.md`, `SupplierDAO.java` |
| **OBJ-05** | `BRQ-009` | `MOD-PUR` (Phê duyệt đơn mua PO) | `FR-PUR-01` | `US-PUR-01` | `PurchaseOrderServlet.java`, `purchase_orders` |
| **OBJ-01** | `BRQ-010` | `MOD-PUR` (Gợi ý đặt hàng an toàn) | `FR-INV-03` | `US-INV-02` | `InventoryAlertDAO.java`, `InventoryAlertServlet` |
| **OBJ-01** | `BRQ-011` | `MOD-PUR` (Nhập kho theo Lô & HSD) | `FR-PUR-02`, `FR-INV-02` | `US-PUR-02` | `GoodsReceiptServlet.java`, `inventory_batches` |
| **OBJ-01** | `BRQ-012` | `MOD-PUR` (Kiểm soát hạn dùng nhập) | `FR-PUR-02` | `US-PUR-02` | `GoodsReceiptServlet.java`, `goods_receipt_items` |
| **OBJ-05** | `BRQ-013` | `MOD-PUR` (Tính giá vốn lô xuất kho) | `FR-REP-02` | `US-REP-01` | `PosDAO.java:310`, `sale_item_batch_allocations` |
| **OBJ-01** | `BRQ-014` | `MOD-INV` (Nguyên tắc xuất kho FEFO) | `FR-POS-02`, `FR-INV-01` | `US-POS-02` | `PosDAO.java:260`, `OnlineOrderDAO.java:180` |
| **OBJ-01** | `BRQ-015` | `MOD-INV` (Cấm bán thuốc quá hạn) | `FR-POS-02`, `FR-INV-02` | `US-POS-02` | `InventoryDAO.ALLOCATABLE`, `PosDAO.java` |
| **OBJ-04** | `BRQ-016` | `MOD-INV` (Nghiêm cấm tồn kho âm) | `FR-INV-01` | `US-INV-01` | `db_vi_full.sql:349`, `InventoryDAO.java` |
| **OBJ-04** | `BRQ-017` | `MOD-INV` (Mô hình tồn kho 3 tầng) | `FR-INV-01` | `US-INV-01` | `inventory-availability-rules.md`, `ProductDAO` |
| **OBJ-06** | `BRQ-018` | `MOD-INV` (Nhật ký kiểm toán kho) | `FR-INV-06` | `US-INV-03` | `inventory_movements`, `PosDAO.java:315` |
| **OBJ-06** | `BRQ-019` | `MOD-INV` (Điều chỉnh kho bắt buộc lý do)| `FR-INV-04` | `US-INV-04` | `InventoryAdjustmentServlet.java`, `movements` |
| **OBJ-06** | `BRQ-020` | `MOD-INV` (Duyệt cân đối kiểm kê) | `FR-INV-05` | `US-INV-05` | `StocktakeServlet.java`, `stocktakes` |
| **OBJ-02** | `BRQ-021` | `MOD-POS` (Bán lẻ tốc độ cao POS) | `FR-POS-01` | `US-POS-01` | `PosServlet.java`, `pos/dashboard.jsp` |
| **OBJ-06** | `BRQ-022` | `MOD-POS` (Khóa quyền sửa giá quầy) | `FR-POS-01` | `US-POS-01` | `PosDAO.java:235`, `products.selling_price` |
| **OBJ-03** | `BRQ-023` | `MOD-POS` (Ghi nhận đơn thuốc Rx) | `FR-POS-03` | `US-POS-03` | `PosDAO.java:160, 245-255`, `prescriptions` |
| **OBJ-02** | `BRQ-024` | `MOD-POS` (Đa dạng thanh toán quầy) | `FR-POS-04` | `US-POS-04` | `PosDAO.java:PAYMENT_METHODS`, `sale_transactions` |
| **OBJ-03** | `BRQ-025` | `MOD-POS` (Minh bạch Lô & HSD biên lai) | `FR-POS-05` | `US-POS-05` | `pos/pos-detail.jsp`, Thông tư 02/2018/TT-BYT |
| **OBJ-04** | `BRQ-026` | `MOD-ECO` (Động cơ giữ kho online) | `FR-ECO-03` | `US-ECO-03` | `OnlineOrderDAO.java:185`, `inventory_batches` |
| **OBJ-04** | `BRQ-027` | `MOD-ECO` (Tự hủy đơn online quá hạn) | `FR-ECO-03` | `US-ECO-03` | `OnlineOrderDAO.cancelUnpaidOrder()`, `VnpayIPN` |
| **OBJ-05** | `BRQ-028` | `MOD-ECO` (Toàn vẹn thanh toán VNPAY) | `FR-ECO-04` | `US-ECO-04` | `VnpayPaymentServlet.java`, `SePayWebhook` |
| **OBJ-04** | `BRQ-029` | `MOD-FUL` (Trừ tồn kho khi giao hàng) | `FR-FUL-02` | `US-FUL-02` | `DeliveryDAO.assignShipper()`, `movements` |
| **OBJ-04** | `BRQ-030` | `MOD-FUL` (Tái nhập kho khi giao lỗi) | `FR-FUL-03` | `US-FUL-03` | `DeliveryServlet.handleReturn()`, `batches` |
| **OBJ-06** | `BRQ-031` | `MOD-REP` (Bảo mật doanh số quản trị) | `FR-REP-01`, `FR-REP-02` | `US-REP-01` | `ReportServlet.java`, `04_ROLES_PERMISSIONS.md` |
| **OBJ-01** | `BRQ-032` | `MOD-REP` (Cảnh báo cận hạn & đáy) | `FR-INV-03` | `US-INV-02` | `InventoryAlertServlet.java`, `alert_settings` |
| **OBJ-03** | `BRQ-033` | `MOD-EXT` (AI Cảnh báo tương tác DDI) | `FR-EXT-01` | N/A (Phase 2) | `01_Planning/02_PROJECT_SCOPE.md` (UC31) |
| **OBJ-03** | `BRQ-034` | `MOD-EXT` (Đồng bộ Cổng Dược DAV) | `FR-EXT-03` | N/A (Phase 2) | `01_Planning/02_PROJECT_SCOPE.md` (UC32) |
| **OBJ-05** | `BRQ-035` | `MOD-EXT` (AI Dự báo nhu cầu mua hàng) | `FR-EXT-02` | N/A (Phase 2) | `01_Planning/02_PROJECT_SCOPE.md` (UC17) |

---

## 13. MÂU THUẪN & CÂU HỎI CẦN XÁC NHẬN (OPEN QUESTIONS & CONFLICTS)

Bảng ghi nhận các mâu thuẫn tài liệu, khoảng trống thông tin và các câu hỏi nghiệp vụ cần chủ nhà thuốc xác nhận chính thức:

| Mã Vấn đề | Nội dung Vấn đề / Mâu thuẫn | Nguồn Liên quan | Tác động Nghiệp vụ | Bên Cần Xác nhận | Đề xuất Xử lý & Trạng thái |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **OQ-BRD-01** | **Thời hạn tự hủy đơn giữ kho Online chọn COD:** Đơn hàng thanh toán online VNPAY tự hủy sau 15 phút. Nhưng đơn chọn ship COD thì giữ tồn kho tối đa bao lâu nếu Dược sĩ quầy chưa xác nhận đóng gói? | `02_Requirement/05_BUSINESS_REQUIREMENTS.md` vs `OnlineOrderDAO.java` | Nếu giữ kho quá lâu mà khách không lấy hàng, quầy POS sẽ bị đóng băng thuốc không bán được cho khách khác. | Chủ nhà thuốc, Dược sĩ quầy | Đề xuất: Giữ kho tối đa **4 giờ làm việc**. Quá 4 giờ nếu không liên lạc được khách, tự hủy đơn nhả kho.<br>`PENDING CONFIRMATION` |
| **OQ-BRD-02** | **Xác thực hình ảnh đơn thuốc khi bán lẻ POS (`BRQ-023`):** Có bắt buộc người bán phải chụp ảnh đơn thuốc bằng camera máy tính/điện thoại hay chỉ cần nhập text (Tên bác sĩ, viện)? | `02_Requirement/PharmaFlow_SRS_Report.docx` vs `PosDAO.java` | Chụp ảnh làm tăng dung lượng lưu trữ CSDL và tăng thao tác tại quầy; nhập text thì tốc độ nhanh hơn nhưng độ tin cậy thấp hơn. | Chủ nhà thuốc, Dược sĩ chuyên môn | Đề xuất: Trong v1.0 giữ nguyên form nhập text bắt buộc để tối ưu tốc độ bán hàng; bổ sung upload ảnh đơn trong Phase 2.<br>`PENDING CONFIRMATION` |
| **OQ-BRD-03** | **Cơ chế Quy đổi Đơn vị Đa tầng (Hộp $\rightarrow$ Vỉ $\rightarrow$ Viên):** Nhà thuốc có bắt buộc phải cắt liều bán lẻ từ hộp thuốc nguyên trên cùng một mã SKU hay không? | `01_Planning/02_PROJECT_SCOPE.md` (UC27) vs `products.selling_unit` | Nếu cấu hình đa đơn vị, thuật toán trừ kho và chia giá vốn sẽ phức tạp hơn rất nhiều. | Chủ nhà thuốc | Đề xuất: Trong v1.0, các mặt hàng được khai báo bán theo đơn vị đóng gói cố định (tách 2 SKU riêng nếu bán cả Hộp và Vỉ). Chuyển tính năng quy đổi sang Phase 2.<br>`PENDING CONFIRMATION` |
| **OQ-BRD-04** | **Phê duyệt Đơn Mua PO:** Khi đơn mua hàng PO được duyệt, có cần gửi email tự động kèm file PDF hợp đồng tới nhà cung cấp hay không? | `PurchaseOrderServlet.java` vs `01_Planning/03_MODULE_LIST.md` | Phát sinh tích hợp thư viện tạo file PDF (iText / OpenPDF) và máy chủ gửi mail ngoài. | Chủ nhà thuốc | Đề xuất: Trong v1.0 hệ thống đổi trạng thái PO sang `DA_DAT_HANG` để chủ tiệm tự xuất in hoặc liên hệ; gửi mail tự động chuyển sang Phase 2.<br>`PENDING CONFIRMATION` |
| **OQ-BRD-05** | **Liên thông Cổng Dược Quốc Gia (DAV):** Đồ án có bắt buộc kết nối API thực tế với Bộ Y Tế hay chỉ cần thiết kế luồng xuất file dữ liệu mô phỏng chuẩn XML/JSON? | `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md` (FR-EXT-03) | Môi trường học thuật không thể được Cục Quản lý Dược cấp mã định danh cơ sở thực tế để gọi API. | Giảng viên hướng dẫn môn học ISP392 | Đề xuất: Giữ tính năng này ở dạng mô phỏng kỹ thuật xuất file dữ liệu kiểm tra, phục vụ chấm điểm đồ án.<br>`APPROVED BY ARCHITECT` |
| **OQ-BRD-06** | **Xử lý hai file `01_BUSINESS_REQUIREMENTS.md` và `05_BUSINESS_REQUIREMENTS.md`:** Hiện tại trong thư mục `02_Requirement/` đang tồn tại song song cả hai file đều mang nội dung BRD. | Cấu trúc thư mục `02_Requirement/` | Gây nhầm lẫn về tài liệu nguồn chân lý (Source of Truth) cho nhóm phát triển và AI coding. | Technical Lead, Solution Architect | Đề xuất: Dùng `01_BUSINESS_REQUIREMENTS.md` làm tài liệu chính thức chuẩn duy nhất (per `00_police/04_DOCUMENT_RULES.md`). Đánh dấu `05_BUSINESS_REQUIREMENTS.md` là bản dự thảo tham chiếu và đề xuất lưu trữ/ngừng sử dụng.<br>`APPROVED BY ARCHITECT` |

---

## 14. TÀI LIỆU THAM CHIẾU & LỊCH SỬ THAY ĐỔI (REFERENCES & REVISION HISTORY)

### 14.1. Tài liệu Tham chiếu Thực tế
1. **Luật Dược số 105/2016/QH13** do Quốc hội nước Cộng hòa Xã hội Chủ nghĩa Việt Nam ban hành ngày 06/04/2016.
2. **Thông tư số 07/2017/TT-BYT** của Bộ Y tế ban hành Danh mục thuốc không kê đơn.
3. **Thông tư số 52/2017/TT-BYT** và **Thông tư số 18/2018/TT-BYT** của Bộ Y tế quy định về đơn thuốc và việc kê đơn thuốc hóa dược, sinh phẩm trong điều trị ngoại trú.
4. **Thông tư số 02/2018/TT-BYT** của Bộ Y tế quy định về Thực hành tốt cơ sở bán lẻ thuốc (GPP).
5. **Nghị định số 54/2017/NĐ-CP** và **Nghị định số 155/2018/NĐ-CP** của Chính phủ quy định chi tiết một số điều và biện pháp thi hành Luật Dược.
6. **Bộ Quy tắc Quản trị Dự án:** [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md), [`00_police/02_AI_INSTRUCTIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/02_AI_INSTRUCTIONS.md), [`00_police/03_PROJECT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/03_PROJECT_RULES.md), [`00_police/04_DOCUMENT_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/04_DOCUMENT_RULES.md), [`00_police/05_CHANGE_MANAGEMENT.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/05_CHANGE_MANAGEMENT.md).
7. **Tài liệu Kế hoạch & Yêu cầu:** [`01_Planning/01_Project_Overview.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_Project_Overview.md), [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md), [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md), [`02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md), [`02_Requirement/04_ROLES_PERMISSIONS.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/04_ROLES_PERMISSIONS.md), [`02_Requirement/06_USER_STORIES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/06_USER_STORIES.md), [`02_Requirement/07_MEDICINE_RULES.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/07_MEDICINE_RULES.md).
8. **Mã nguồn & CSDL Thực tế:** `05_Development/Pharma_Flow-main/` (Mã nguồn Java 17 MVC: `ProductDAO`, `PosDAO`, `InventoryDAO`, `OnlineOrderDAO`, `DeliveryDAO`, `ReportDAO` và CSDL `db_vi_full.sql`).

### 14.2. Lịch sử Cập nhật Tài liệu (Document Revision History)

| Phiên bản | Ngày cập nhật | Người thực hiện | Tóm tắt Nội dung Thay đổi Chi tiết | Trạng thái Phê duyệt |
| :---: | :---: | :--- | :--- | :---: |
| **v1.0** | 26/10/2026 | Nhóm BA G3 | Ban hành bản thảo cơ sở ban đầu của Business Requirements Document (BRD) với 30 quy tắc nghiệp vụ sơ khai `BR-01` $\rightarrow$ `BR-30`. | `Bản nháp cơ sở` |
| **v1.5** | 28/10/2026 | Senior Business Analyst | Mở rộng và phân tích chi tiết hệ thống yêu cầu nghiệp vụ thành mã `BRQ-001` $\rightarrow$ `BRQ-035` trong tài liệu dự thảo `05_BUSINESS_REQUIREMENTS.md`. | `Bản thảo phân tích` |
| **v2.0** | 31/10/2026 | Senior Business Analyst & Pharmacy Domain Analyst | **Tái cấu trúc và hoàn thiện toàn diện `01_BUSINESS_REQUIREMENTS.md` thành Nguồn Chân lý Duy nhất (Single Source of Truth) cho Yêu cầu Nghiệp vụ:**<br>- Tuân thủ nghiêm ngặt 14 mục tiêu chuẩn theo `00_police/04_DOCUMENT_RULES.md`.<br>- Chuẩn hóa toàn bộ 35 yêu cầu nghiệp vụ `BRQ-001` $\rightarrow$ `BRQ-035` với đầy đủ bảng 10 trường đặc tả.<br>- Lập bảng ánh xạ tường minh từ mã cũ `BR-01` $\rightarrow$ `BR-30` sang `BRQ-001` $\rightarrow$ `BRQ-035` để bảo toàn liên kết truy vết.<br>- Thiết lập ma trận truy vết RTM đối chiếu `OBJ` $\rightarrow$ `BRQ` $\rightarrow$ `MOD` $\rightarrow$ `FR/US` $\rightarrow$ Nguồn mã nguồn.<br>- Làm rõ phân định phạm vi In-Scope (24 UCs), Partial (4 UCs), Out-of-Scope (5 UCs) theo `01_Planning/02_PROJECT_SCOPE.md`.<br>- Đề xuất giải pháp xử lý và lưu trữ tài liệu dự thảo `05_BUSINESS_REQUIREMENTS.md`. | `Trình duyệt Hội đồng` |
