# HƯỚNG DẪN ĐIỀU HÀNH CHÍNH SÁCH DỰ ÁN PHARMAFLOW (01_README.md / README.md)
### MASTER POLICY ENTRY POINT & AI ONBOARDING DIRECTIVE
#### (Hệ thống Quản lý Kho & Bán hàng Dược phẩm Thông minh cho Nhà thuốc Tư nhân)

> **Mã tài liệu:** `00_police/01_README.md` *(Bản tổng hợp tích hợp toàn diện từ `README.md` và `01_README.md`)*  
> **Dự án:** PharmaFlow (ISP392 / IS2005 — Group 3)  
> **Cấp độ tài liệu:** Cấp 1 — Tài liệu Điều hành Tối cao (Master Policy Document)  
> **Đối tượng áp dụng:** Toàn bộ AI Coding Assistants (Claude, Gemini, Cursor, Copilot, ChatGPT,...), Software Architects, Developers, Testers và Quản trị viên dự án.  
> **Mục tiêu cốt lõi:** Thiết lập điểm bắt đầu duy nhất (Single Source of Onboarding), quy định thứ tự đọc tài liệu, xác lập thứ bậc ưu tiên xử lý xung đột và định hình trách nhiệm của 8 file chính sách trong thư mục `00_police/`.  
> **Ngày ban hành:** 26/10/2026 | **Phiên bản:** v1.0 — Consolidated Baseline Release  

---

## BẢN TÓM TẮT ĐIỀU HÀNH NHANH (EXECUTIVE SUMMARY & FAST INDEX)

Tài liệu này hợp nhất toàn bộ nội dung từ `00_police/README.md` và `00_police/01_README.md`, đóng vai trò là **Điểm tiếp cận trung tâm (Master Entry Point)** cho toàn bộ dự án PharmaFlow:

| STT | Trụ cột Nội dung (Core Pillar) | Tóm tắt Nguyên tắc Bắt buộc | Phần Chi tiết |
|:---:|:---|:---|:---:|
| **1** | **Overview & Purpose** | Điểm bắt đầu duy nhất; chống lệch lạc kiến trúc; bảo vệ tính toàn vẹn GPP. | [Mục 1 & 2](#1-tổng-quan-dự-án--vai-trò-tài-liệu-overview) |
| **2** | **Project Context** | Chuẩn GPP (TT 02/2018/TT-BYT); Tech stack khóa chặt (**Java 17, Jakarta EE 10, Tomcat 10, MySQL 8, Cấm Spring/Hibernate**); phân định thông tin đã xác minh (20 Servlets, 20 DAOs, 30 bảng DB) vs chưa triển khai (AI Gemini, DAV Sync, ca bán hàng). | [Mục 3](#3-bối-cảnh-dự-án--hiện-trạng-kỹ-thuật-project-context) |
| **3** | **Policy Structure & Roles** | Quy hoạch 8 file chính sách chuyên biệt (`01_README.md` đến `08_TESTING_QA_...`); đánh dấu rõ các file chưa tạo `[⏳ CHƯA TẠO]`. | [Mục 4 & 5](#4-cấu-trúc-thư-mục-chính-sách-policy-directory-structure) |
| **4** | **AI Reading Order** | Bắt buộc đọc theo 3 ngữ cảnh: Onboarding đầu phiên, Lập trình/Sửa lỗi (đối chiếu `rule.md` & `db_vi_full.sql`), Phân tích/Viết tài liệu. | [Mục 6](#6-thứ-tự-đọc-tài-liệu-bắt-buộc-cho-ai-ai-reading-order) |
| **5** | **Conflict Resolution** | Thang bậc 7 cấp ưu tiên: User Instruction > `00_police/` > `02_PROJECT_SCOPE.md` & `rule.md` > Requirements chốt > `db_vi_full.sql` > Codebase > Tài liệu tham khảo. **Tuyệt đối cấm đoán mò (No silent guessing).** | [Mục 7](#7-thứ-bậc-ưu-tiên--giải-quyết-xung-đột-policy-priority--conflict-resolution) |
| **6** | **Change Control & Protocol** | Nguyên tắc Zero-Regression (bảo vệ 7 luồng SWL 2.1 → 2.7); chỉnh sửa tối thiểu; báo cáo minh bạch. | [Mục 8](#8-quy-trình-kiểm-soát-thay-đổi-change-control-protocol) |
| **7** | **Version & Maintenance** | Chu kỳ rà soát cuối Sprint; lộ trình hiện thực hóa các chính sách chuyên biệt. | [Mục 9](#9-quản-lý-phiên-bản--bảo-trì-version--maintenance) |

---

## MỤC LỤC TỔNG QUAN

1. [Tổng quan Dự án & Vai trò Tài liệu (Overview)](#1-tổng-quan-dự-án--vai-trò-tài-liệu-overview)
2. [Mục đích của Bộ Chính sách (Purpose)](#2-mục-đích-của-bộ-chính-sách-purpose)
3. [Bối cảnh Dự án & Hiện trạng Kỹ thuật (Project Context)](#3-bối-cảnh-dự-án--hiện-trạng-kỹ-thuật-project-context)
   - 3.1. Bối cảnh Nghiệp vụ Nhà thuốc GPP
   - 3.2. Ngăn xếp Công nghệ đã Khóa (Locked Tech Stack)
   - 3.3. Phân biệt Thông tin Đã xác minh & Chưa xác định
4. [Cấu trúc Thư mục Chính sách (Policy Directory Structure)](#4-cấu-trúc-thư-mục-chính-sách-policy-directory-structure)
5. [Trách nhiệm của 8 File Chính sách (Policy File Responsibilities)](#5-trách-nhiệm-của-8-file-chính-sách-policy-file-responsibilities)
6. [Thứ tự Đọc Tài liệu Bắt buộc cho AI (AI Reading Order)](#6-thứ-tự-đọc-tài-liệu-bắt-buộc-cho-ai-ai-reading-order)
7. [Thứ bậc Ưu tiên & Giải quyết Xung đột (Policy Priority & Conflict Resolution)](#7-thứ-bậc-ưu-tiên--giải-quyết-xung-đột-policy-priority--conflict-resolution)
8. [Quy trình Kiểm soát Thay đổi (Change Control Protocol)](#8-quy-trình-kiểm-soát-thay-đổi-change-control-protocol)
9. [Quản lý Phiên bản & Bảo trì (Version & Maintenance)](#9-quản-lý-phiên-bản--bảo-trì-version--maintenance)

---

## 1. TỔNG QUAN DỰ ÁN & VAI TRÒ TÀI LIỆU (OVERVIEW)

### 1.1. Giới thiệu Dự án PharmaFlow
**PharmaFlow** là hệ thống phần mềm web chuyên biệt phục vụ công tác quản lý vận hành toàn diện cho các nhà thuốc tư nhân và chuỗi bán lẻ dược phẩm quy mô vừa và nhỏ tại Việt Nam. Hệ thống số hóa đồng bộ chuỗi giá trị dược phẩm:
- Tiếp nhận đơn đặt mua hàng và nhập kho theo từng **Số lô (Batch Number)** và **Hạn dùng (Expiry Date)**.
- Quản lý kho thông minh theo nguyên tắc **FEFO (First-Expired, First-Out)** và cơ chế **Tồn kho 3 tầng (Three-Tier Inventory)**.
- Bán lẻ tại quầy qua giao diện **POS tốc độ cao**, tích hợp kiểm soát đơn thuốc kê đơn (Rx) theo quy định Bộ Y Tế.
- Mở rộng kênh thương mại điện tử (**Online Storefront**) với cơ chế **Giữ tồn kho thời gian thực (Reservation)** và tích hợp thanh toán trực tuyến **VNPAY Sandbox**.
- Điều phối đóng gói đơn hàng và bàn giao cho nhân viên giao hàng (**Shipper**) với luồng xử lý hoàn kho khép kín.

### 1.2. Vai trò của File `01_README.md`
Tài liệu này đóng vai trò là **Điểm khởi đầu bắt buộc (Master Entry Point)** cho mọi tác nhân trí tuệ nhân tạo (AI Coding Agent) và thành viên phát triển khi tiếp cận repository `FA26_ISP392_IS2005_G3`. Mọi hành vi phân tích, thiết kế, sinh mã nguồn hoặc chỉnh sửa cấu trúc đều phải căn cứ trên các chỉ dẫn điều hành tại đây.

---

## 2. MỤC ĐÍCH CỦA BỘ CHÍNH SÁCH (PURPOSE)

Bộ chính sách trong thư mục `00_police/` được thiết lập nhằm đạt các mục tiêu chiến lược:

1. **Ngăn chặn Lệch lạc Kiến trúc (Zero Architecture Drift):** Khóa chặt kiến trúc chuẩn mực Java EE / Jakarta EE MVC, loại trừ nguy cơ AI tự ý đưa vào các thư viện/framework trái phép (như Spring Boot, Hibernate, JPA, React,...).
2. **Bảo đảm Tính Nhất quán Đa tài liệu (Cross-Document Consistency):** Cầu nối liên kết chặt chẽ giữa Kế hoạch (`01_Planning`), Yêu cầu nghiệp vụ (`02_Requirement`), Thiết kế hệ thống (`03_Design`) và Mã nguồn thực tế (`05_Development`).
3. **Bảo vệ Tính Toàn vẹn Dữ liệu & Quy chế Dược (Pharma & Data Safety):** Đảm bảo các giao dịch kho và tài chính luôn tuân thủ tính nguyên tử ACID, chống tình trạng bán đè tồn kho (Race Conditions) và tuân thủ quy chuẩn Thực hành tốt nhà thuốc (GPP).
4. **Chuẩn hóa Hành vi Tương tác của AI (AI Guardrails):** Thiết lập quy tắc làm việc cho AI: không bịa đặt yêu cầu (no hallucinations), không đoán mò khi xung đột thông tin, luôn đọc file hiện có trước khi viết code và không bao giờ khẳng định kiểm thử thành công nếu chưa thực sự chạy lệnh.

---

## 3. BỐI CẢNH DỰ ÁN & HIỆN TRẠNG KỸ THUẬT (PROJECT CONTEXT)

### 3.1. Bối cảnh Nghiệp vụ Nhà thuốc GPP
Vận hành nhà thuốc tư nhân tại Việt Nam đòi hỏi sự tuân thủ nghiêm ngặt theo các văn bản quy phạm pháp luật:
- **Luật Dược số 105/2016/QH13:** Quy định về điều kiện bán buôn, bán lẻ thuốc và quản lý chất lượng thuốc.
- **Thông tư 02/2018/TT-BYT:** Quy định về Thực hành tốt cơ sở bán lẻ thuốc (GPP) — bắt buộc quản lý xuất nhập tồn theo lô, hạn dùng và kiểm soát thuốc kê đơn.
- **Nghị định 13/2023/NĐ-CP:** Quy định về bảo vệ dữ liệu cá nhân (áp dụng đối với hồ sơ bệnh án, thông tin khách hàng và lịch sử dùng thuốc).

### 3.2. Ngăn xếp Công nghệ đã Khóa (Locked Tech Stack)
Mọi tác nhân kỹ thuật và AI bắt buộc phải tuân thủ ngăn xếp công nghệ sau, **tuyệt đối không được thay đổi hoặc bổ sung framework bên ngoài**:

```
┌────────────────────────────────────────────────────────────────────────┐
│                      LOCKED TECHNOLOGY STACK                           │
├─────────────────────────┬──────────────────────────────────────────────┤
│ Ngôn ngữ nền tảng       │ Java 17 LTS                                  │
│ Nền tảng Web Core       │ Jakarta EE 10 (chỉ dùng jakarta.*, cấm javax)│
│ Kiến trúc Ứng dụng      │ Model-2 MVC (Servlet Controller - Custom DAO)│
│ Giao diện Hiển thị      │ JSP + JSTL 3.0 (Không Scriptlet, EL thuần)    │
│ Tầng Truy cập Dữ liệu   │ JDBC thuần (Custom DAO extends DBContext)    │
│ Trình điều khiển CSDL   │ MySQL Connector/J 8.0+                       │
│ Hệ quản trị CSDL        │ MySQL 8.0 (InnoDB, utf8mb4, Strict FKs)      │
│ Máy chủ Web/Servlet     │ Apache Tomcat 10.1+                          │
│ Công cụ Build & Dự án   │ NetBeans Ant Web Project                     │
│ Cổng thanh toán         │ VNPAY Sandbox (HTTP Redirect, HMAC-SHA512)   │
└─────────────────────────┴──────────────────────────────────────────────┘
```

> [!CAUTION]
> **DANH SÁCH CẤM KỸ THUẬT (STRICT BLACKLIST):**  
> Tuyệt đối **KHÔNG** đưa vào dự án: Spring Framework, Spring Boot, Spring Data, Hibernate, JPA, MyBatis, Lombok, React, Angular, Vue, Next.js, kiến trúc DTO trung gian thừa thãi, các Service Layer không cần thiết hoặc các ORM tự động.

### 3.3. Phân biệt Thông tin Đã xác minh & Chưa xác định

Để đảm bảo tính trung thực kỹ thuật, AI phải luôn phân biệt rõ ràng giữa các thành phần thực tế và các ý tưởng nghiên cứu/chưa hoàn thành:

```
┌────────────────────────────────────────────────────────────────────────┐
│ 1. THÔNG TIN ĐÃ XÁC MINH (VERIFIED - IN CODEBASE & DB)                 │
├────────────────────────────────────────────────────────────────────────┤
│ • 20 Servlet Controllers đang hoạt động trong src/java/controller/     │
│ • 20 DAOs kế thừa DBContext trong src/java/dao/                        │
│ • 30 Entity Models chuẩn trong src/java/model/                         │
│ • 30 Bảng CSDL quan hệ chuẩn hóa trong db_vi_full.sql                 │
│ • 21 Use Cases hoàn thành 100% (Phạm vi IN-SCOPE v1.0)                 │
│ • 7 Luồng hoạt động cốt lõi SWL 2.1 → SWL 2.7                          │
│ • Phân quyền RBAC 4 vai trò: CHU_QUAN_QUAN_TRI, NHAN_VIEN,             │
│   NHAN_VIEN_GIAO_HANG, KHACH_HANG                                      │
├────────────────────────────────────────────────────────────────────────┤
│ 2. THÔNG TIN CHƯA TRIỂN KHAI / CHƯA XÁC MINH (UNVERIFIED / ROADMAP)    │
├────────────────────────────────────────────────────────────────────────┤
│ • AI Gemini phân tích xung đột thuốc DDI (UC31) & Dự báo PO (UC17)     │
│   (Chưa có mã nguồn xử lý API, chưa có API key - Thuộc Roadmap Phase 2)│
│ • Liên thông Cổng Dược Quốc gia DAV (UC32) (Chưa có API endpoint thật) │
│ • Quản lý ca bán hàng & Bàn giao két tiền (UC30) (Chưa có Servlet)     │
│ • Đổi trả hàng cho khách & Nhà cung cấp (UC19, UC29) (Chưa có code)    │
│ • Tích hợp máy in nhiệt hóa đơn POS ESC/POS phần cứng (Chỉ web print)  │
│ • Tích hợp đầu đọc thẻ chip ngân hàng POS EMV (Chỉ hỗ trợ VNPAY online)│
└────────────────────────────────────────────────────────────────────────┘
```

---

## 4. CẤU TRÚC THƯ MỤC CHÍNH SÁCH (POLICY DIRECTORY STRUCTURE)

Thư mục `00_police/` được quy hoạch gồm **8 file chính sách chuyên biệt** bao quát toàn bộ vòng đời phát triển và vận hành hệ thống. Bảng dưới đây thể hiện cấu trúc quy hoạch và trạng thái thực tế của từng file:

```
E:\FA26_ISP392_IS2005_G3\00_police\
├── 01_README.md                            [🟢 ĐÃ TẠO - Master Policy Entry Point]
├── 02_PROJECT_GOVERNANCE_POLICY.md         [⏳ CHƯA TẠO - Project Governance & Workflow]
├── 03_TECH_STACK_ARCHITECTURE_POLICY.md    [⏳ CHƯA TẠO - Architecture & Locked Stack]
├── 04_CODING_CONVENTION_POLICY.md          [⏳ CHƯA TẠO - Coding Standards & Clean Code]
├── 05_DATABASE_TRANSACTION_POLICY.md       [⏳ CHƯA TẠO - ACID & Data Integrity]
├── 06_SECURITY_AUTHENTICATION_POLICY.md    [⏳ CHƯA TẠO - RBAC & Data Protection]
├── 07_PHARMACY_BUSINESS_COMPLIANCE_POLICY.md [⏳ CHƯA TẠO - GPP, FEFO & Rx Rules]
└── 08_TESTING_QA_VERIFICATION_POLICY.md    [⏳ CHƯA TẠO - QA & AI Verification Protocol]
```

> [!NOTE]
> Các file được đánh dấu **[⏳ CHƯA TẠO]** là các tài liệu thành phần trong quy hoạch hệ thống quản trị. AI và nhà phát triển không được xem các file chưa tạo là lỗi thiếu file, mà cần tham chiếu nội dung nguyên tắc cốt lõi đã được định nghĩa tại Mục 5 của tài liệu này cho đến khi các file chuyên biệt được chính thức ban hành.

---

## 5. TRÁCH NHIỆM CỦA 8 FILE CHÍNH SÁCH (POLICY FILE RESPONSIBILITIES)

| Mã Tài liệu | Tên Chính sách | Mục đích & Trách nhiệm Chuyên biệt | Trạng thái Hiện tại |
|:---|:---|:---|:---:|
| **POL-01** | `01_README.md` | **Master Policy Entry Point & AI Onboarding:** Điều hướng toàn bộ hệ thống chính sách, xác lập bối cảnh dự án, thứ tự đọc của AI và nguyên tắc phân xử xung đột tài liệu. | 🟢 **Đã Tạo & Hợp Nhất** |
| **POL-02** | `02_PROJECT_GOVERNANCE_POLICY.md` | **Quản trị Dự án & Kiểm soát Thay đổi:** Quy định thẩm quyền phê duyệt, quy trình phát triển tính năng mới, quy tắc quản lý phiên bản mã nguồn Git (branching, commit message) và quản lý phạm vi In-Scope / Out-of-Scope. | ⏳ *Chưa Tạo* |
| **POL-03** | `03_TECH_STACK_ARCHITECTURE_POLICY.md` | **Kiến trúc Hệ thống & Ngăn xếp Công nghệ:** Quy định chi tiết kiến trúc phân tầng Strict MVC (JSP → Servlet → DAO → DBContext), danh mục công nghệ bị cấm, cấu trúc thư mục `src/java/` và `web/WEB-INF/`. | ⏳ *Chưa Tạo* |
| **POL-04** | `04_CODING_CONVENTION_POLICY.md` | **Quy chuẩn Lập trình & Clean Code:** Quy định chuẩn đặt tên Java (PascalCase, camelCase, UPPER_SNAKE_CASE), quy tắc viết JSP không Scriptlet, JSTL/EL chuẩn, mẫu thiết kế PRG (Post-Redirect-Get) và xử lý ngoại lệ an toàn. | ⏳ *Chưa Tạo* |
| **POL-05** | `05_DATABASE_TRANSACTION_POLICY.md` | **Quản trị Cơ sở Dữ liệu & Giao dịch ACID:** Quy chuẩn thiết kế bảng MySQL InnoDB utf8mb4, nguyên tắc giao dịch JDBC đa bảng (`setAutoCommit(false)`), cơ chế khóa chống bán âm kho (`SELECT ... FOR UPDATE`), và cấm xóa cứng (áp dụng cờ trạng thái). | ⏳ *Chưa Tạo* |
| **POL-06** | `06_SECURITY_AUTHENTICATION_POLICY.md` | **Bảo mật, Xác thực & Phân quyền RBAC:** Quy định mã hóa mật khẩu, kiểm soát phiên Session an toàn, kiểm tra phân quyền 4 vai trò tại Servlet Filter, phòng chống tấn công OWASP (SQLi, XSS, CSRF) và bảo vệ dữ liệu y tế theo Nghị định 13/2023/NĐ-CP. | ⏳ *Chưa Tạo* |
| **POL-07** | `07_PHARMACY_BUSINESS_COMPLIANCE_POLICY.md` | **Tuân thủ Nghiệp vụ Dược & Chuẩn mực GPP:** Quy định bắt buộc về quản lý Số lô & Hạn dùng, thuật toán xuất kho FEFO, mô hình tồn kho 3 tầng (On-hand, Reserved, Available), cấm bán online thuốc kê đơn (Rx) và lưu vết thông tin bác sĩ. | ⏳ *Chưa Tạo* |
| **POL-08** | `08_TESTING_QA_VERIFICATION_POLICY.md` | **Đảm bảo Chất lượng, Kiểm thử & Xác thực AI:** Quy định tiêu chí hoàn thành (Definition of Done), ma trận kiểm thử RTM, hướng dẫn kiểm thử luồng POS/FEFO/VNPAY, và quy tắc tối thượng: *"Không bao giờ khẳng định kiểm thử đạt nếu chưa chạy thực tế"*. | ⏳ *Chưa Tạo* |

---

## 6. THỨ TỰ ĐỌC TÀI LIỆU BẮT BUỘC CHO AI (AI READING ORDER)

Mọi tác nhân AI khi được triệu hồi để thực hiện nhiệm vụ trong dự án PharmaFlow **BẮT BUỘC** phải tuân thủ thứ tự đọc tài liệu tương ứng với từng ngữ cảnh công việc cụ thể:

```
┌────────────────────────────────────────────────────────────────────────┐
│            LƯỢC ĐỒ ĐIỀU HƯỚNG TÀI LIỆU DÀNH CHO AI CODING              │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
    ┌───────────────────────────────┼───────────────────────────────┐
    ▼                               ▼                               ▼
[NGỮ CẢNH A: BẮT ĐẦU PHIÊN]    [NGỮ CẢNH B: LẬP TRÌNH / FIX BUG] [NGỮ CẢNH C: PHÂN TÍCH / DOCS]
 1. 00_police/01_README.md      1. Đọc kỹ Task User yêu cầu     1. 01_Planning/02_PROJECT_SCOPE
 2. 01_Planning/01_Project...   2. 05_Development/.../rule.md   2. 02_Requirement/Complete_Guide
 3. 01_Planning/02_PROJECT...   3. db_vi_full.sql (schema)      3. 02_Requirement/7mainflow/
 4. 01_Planning/MODULE_LIST.md  4. Đọc code hiện có liên quan   4. 03_Design/pharma.drawio
 5. 05_Development/.../rule.md  5. Thực hiện chỉnh sửa mã        5. 07_Document - References/
```

### 6.1. Ngữ cảnh A: Khởi động Phiên làm việc mới (AI Session Initialization)
Khi bắt đầu một phiên hội thoại mới hoặc chưa có ngữ cảnh dự án, AI phải đọc theo trình tự:
1. [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) — Nắm quy tắc gốc, tech stack bị khóa và danh mục cấm.
2. [`01_Planning/01_Project_Overview.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_Project_Overview.md) — Nắm mục tiêu kinh doanh, đối tượng sử dụng và mô hình vận hành đa kênh.
3. [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) — Nắm chính xác 21 use cases In-Scope, 6 use cases Partial, và 6 use cases Out-of-Scope để tránh code lạc phạm vi.
4. [`01_Planning/MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/MODULE_LIST.md) — Nắm sơ đồ 10 phân hệ chức năng và bảng ma trận phân quyền.
5. [`05_Development/Pharma_Flow-main/rule.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/rule.md) — Nắm các quy chuẩn coding chi tiết của đội ngũ kỹ thuật.

### 6.2. Ngữ cảnh B: Thực thi Lập trình Tính năng / Sửa lỗi (Coding & Bug-Fixing)
Khi được giao task code cụ thể, AI phải tuân thủ nghiêm ngặt 5 bước:
1. **Bước 1 — Phân tích Task:** Đọc kỹ chỉ dẫn của User, xác định module và luồng SWL bị ảnh hưởng.
2. **Bước 2 — Tra cứu Quy chuẩn Kỹ thuật:** Đọc file [`05_Development/Pharma_Flow-main/rule.md`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/rule.md) phần liên quan (Servlet, DAO, Transaction, JSP).
3. **Bước 3 — Đối chiếu Schema CSDL:** Mở file [`05_Development/Pharma_Flow-main/db_vi_full.sql`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/db_vi_full.sql) để kiểm tra đúng tên bảng, kiểu dữ liệu cột, ràng buộc khóa ngoại và giá trị enum/status. **Tuyệt đối không suy đoán tên cột.**
4. **Bước 4 — Kiểm tra Mã nguồn Hiện hữu:** Đọc code của Controller, DAO, Model và JSP liên quan TRƯỚC KHI chỉnh sửa để kế thừa phong cách lập trình sẵn có.
5. **Bước 5 — Viết mã Tối thiểu & An toàn:** Chỉ sửa đúng phạm vi task yêu cầu; không tái cấu trúc (refactor) tràn lan làm ảnh hưởng các luồng đã hoàn thành.

### 6.3. Ngữ cảnh C: Soạn thảo Tài liệu & Phân tích Nghiệp vụ (Analysis & Documentation)
1. Đọc [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) để đảm bảo không mô tả tính năng chưa làm thành tính năng đã hoàn thành.
2. Đọc [`02_Requirement/PharmaFlow_Complete_Guide_FINAL.md`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/PharmaFlow_Complete_Guide_FINAL.md) và thư mục [`02_Requirement/7mainflow/`](file:///E:/FA26_ISP392_IS2005_G3/02_Requirement/7mainflow/) để lấy đặc tả use case chính thống.
3. Đọc bản vẽ giao diện [`03_Design/pharma.drawio`](file:///E:/FA26_ISP392_IS2005_G3/03_Design/pharma.drawio) để đối chiếu luồng màn hình.
4. Tham khảo tài liệu gốc [`07_Document - References/`](file:///E:/FA26_ISP392_IS2005_G3/07_Document%20-%20References/) để nắm bắt bối cảnh nghiệp vụ rộng hơn nếu cần.

---

## 7. THỨ BẬC ƯU TIÊN & GIẢI QUYẾT XUNG ĐỘT (POLICY PRIORITY & CONFLICT RESOLUTION)

Trong quá trình phát triển, nếu xuất hiện sự không đồng nhất giữa các tài liệu hoặc giữa tài liệu và mã nguồn, AI và kỹ sư **BẮT BUỘC** phải giải quyết xung đột dựa trên **Thang bậc Ưu tiên 7 cấp** sau:

```
┌────────────────────────────────────────────────────────────────────────┐
│                 THANG BẬC ƯU TIÊN XỬ LÝ XUNG ĐỘT                       │
├─────────┬──────────────────────────────────────────────────────────────┤
│ LEVEL 1 │ Chỉ dẫn Rõ ràng & Trực tiếp của Người dùng trong Task        │
│         │ (Explicit User Instruction in Current Prompt)                │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 2 │ Bộ Chính sách Dự án (00_police/ - Kiến trúc, Bảo mật, GPP)   │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 3 │ Tài liệu Kế hoạch & Quy chuẩn Lập trình Phê duyệt            │
│         │ (01_Planning/02_PROJECT_SCOPE.md & rule.md)                  │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 4 │ Đặc tả Yêu cầu Nghiệp vụ đã Chốt                             │
│         │ (PharmaFlow_Complete_Guide_FINAL.md & 7mainflow)             │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 5 │ Cấu trúc Cơ sở Dữ liệu Thực tế                               │
│         │ (05_Development/Pharma_Flow-main/db_vi_full.sql)             │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 6 │ Mã nguồn Đã Triển khai Đang Hoạt động                        │
│         │ (05_Development/Pharma_Flow-main/src/ & web/)                │
├─────────┼──────────────────────────────────────────────────────────────┤
│ LEVEL 7 │ Tài liệu Tham khảo Bên ngoài / Tài liệu Nháp Ban đầu         │
│         │ (07_Document - References/ & Các bản ghi chú cũ)             │
└─────────┴──────────────────────────────────────────────────────────────┘
```

### Nguyên tắc Phân xử Cụ thể:
1. **Quy tắc "Không Đoán Mò" (No Silent Guessing):** Khi hai tài liệu cùng cấp (ví dụ giữa Complete Guide và 7mainflow) có sự mâu thuẫn về trạng thái hoặc logic nghiệp vụ, AI **không được tự ý chọn một bên**, mà phải chỉ ra sự mâu thuẫn và yêu cầu người dùng xác nhận.
2. **Ưu tiên Mã nguồn Thực tế khi Đánh giá Hoàn thành:** Không được căn cứ vào tài liệu ý tưởng hay slide thuyết trình để khẳng định một chức năng đã hoàn thành. Nếu trong thư mục `src/java/` và `web/` không tồn tại Controller, DAO và JSP tương ứng thì chức năng đó bắt buộc phải phân loại là `PARTIAL` hoặc `OUT-OF-SCOPE`.
3. **Ưu tiên Schema CSDL Chuẩn:** Mọi câu lệnh SQL do AI sinh ra phải tuyệt đối tuân theo tên bảng và tên cột trong `db_vi_full.sql`. Nghiêm cấm tự tạo bảng hoặc thêm cột giả định nếu chưa có file migration/SQL update được duyệt.

---

## 8. QUY TRÌNH KIỂM SOÁT THAY ĐỔI (CHANGE CONTROL PROTOCOL)

Nhằm giữ vững tính ổn định của hệ thống đã hoàn thiện 72.7% (24/33 Use Cases), mọi sửa đổi phải tuân thủ quy trình kiểm soát thay đổi sau:

```
  ┌──────────────────┐      ┌──────────────────┐      ┌──────────────────┐
  │  1. TIẾP NHẬN    │ ───▶ │  2. ĐÁNH GIÁ     │ ───▶ │  3. THỰC THI     │
  │     YÊU CẦU      │      │     TÁC ĐỘNG     │      │     TỐI THIỂU    │
  └──────────────────┘      └──────────────────┘      └──────────────────┘
                                                               │
                                                               ▼
  ┌──────────────────┐      ┌──────────────────┐      ┌──────────────────┐
  │  6. CẬP NHẬT     │ ◀─── │  5. BÁO CÁO      │ ◀─── │  4. KIỂM THỬ     │
  │     TÀI LIỆU     │      │     MINH BẠCH    │      │     XÁC THỰC     │
  └──────────────────┘      └──────────────────┘      └──────────────────┘
```

1. **Bước 1 — Đánh giá Tác động (Impact Analysis):** Xác định rõ phạm vi ảnh hưởng của thay đổi tới:
   - Cơ sở dữ liệu: Có làm thay đổi bảng, cột, khóa ngoại hoặc dữ liệu sẵn có không?
   - Các module khác: Có ảnh hưởng tới cơ chế FEFO, tính năng giữ kho Online hay luồng thanh toán POS không?
2. **Bước 2 — Quy tắc Không Làm Thụt lùi (Zero-Regression Rule):** Việc sửa đổi hoặc thêm tính năng mới tuyệt đối không được làm gián đoạn hay phá hỏng các luồng nghiệp vụ đã chạy ổn định (đặc biệt là 7 luồng SWL 2.1 → SWL 2.7).
3. **Bước 3 — Thực thi Tối thiểu (Minimal Viable Modification):** Chỉ chỉnh sửa đúng những dòng code cần thiết để đáp ứng yêu cầu. Tránh việc sửa đổi định dạng code toàn file gây khó khăn cho việc review code qua Git diff.
4. **Bước 4 — Báo cáo Minh bạch:** Sau khi hoàn thành, AI phải liệt kê chính xác các file đã thay đổi, lý do thay đổi và chỉ ra các hạn chế kỹ thuật còn tồn đọng (nếu có).

---

## 9. QUẢN LÝ PHIÊN BẢN & BẢO TRÌ (VERSION & MAINTENANCE)

### 9.1. Lịch sử Phiên bản Tài liệu
| Phiên bản | Ngày Ban hành | Tác giả / Người duyệt | Mô tả Chi tiết Thay đổi |
|:---:|:---:|:---|:---|
| **v1.0** | 26/10/2026 | Senior Software Architect / Documentation Specialist | Ban hành bản chính sách Master Policy tổng hợp. Hợp nhất nội dung từ `README.md` và `01_README.md`, bổ sung bảng tóm tắt chỉ mục nhanh (Executive Fast Index), quy chuẩn hóa thứ bậc 7 cấp ưu tiên và quy tắc AI Onboarding. |

### 9.2. Chu kỳ Rà soát & Bảo trì Chính sách
* **Rà soát Định kỳ:** Bộ chính sách `00_police/` được rà soát định kỳ vào cuối mỗi đợt Sprint hoặc trước các mốc bàn giao Milestone lớn của dự án.
* **Kế hoạch Ban hành các File Chuyên biệt (Roadmap):**
  - Giai đoạn tiếp theo: Lần lượt khởi tạo và chi tiết hóa nội dung của các file `02_PROJECT_GOVERNANCE_POLICY.md` đến `08_TESTING_QA_VERIFICATION_POLICY.md` dựa trên các nguyên tắc cốt lõi đã được định hình tại tài liệu này.

---

> **KẾT LUẬN & CHỈ THỊ DÀNH CHO AI:**  
> Mọi AI Coding Assistant khi đọc tài liệu này phải ngay lập tức ghi nhận:  
> 1. **Dự án là:** Web quản lý nhà thuốc tư nhân PharmaFlow.  
> 2. **Tech stack là:** Java 17, Jakarta EE 10, JSP/Servlet/JDBC, MySQL 8, Tomcat 10. **Cấm Spring/Hibernate.**  
> 3. **Nghiệp vụ cốt lõi là:** Quản lý kho theo Lô (Batch), Hạn dùng (Expiry), FEFO và Giữ kho Online (Reservation).  
> 4. **Hành vi bắt buộc:** Luôn đối chiếu `01_Planning/02_PROJECT_SCOPE.md` và `rule.md` trước khi code.
