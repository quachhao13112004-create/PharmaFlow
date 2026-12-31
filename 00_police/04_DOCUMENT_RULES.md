# QUY CHUẨN QUẢN TRỊ TÀI LIỆU DỰ ÁN PHARMAFLOW (04_DOCUMENT_RULES)
### TECHNICAL DOCUMENTATION GOVERNANCE & LIFECYCLE MANAGEMENT DIRECTIVE
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-POL-DOC-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Thẩm quyền biên soạn** | Senior Software Architect, Technical Documentation Specialist & AI Governance Specialist |
| **Ngày ban hành** | 26/10/2026 |
| **Tài liệu tham chiếu căn cứ** | - `01_Planning/01_Project_Overview.md`<br>- `01_Planning/02_PROJECT_SCOPE.md`<br>- `01_Planning/03_MODULE_LIST.md`<br>- `00_police/01_README.md`<br>- `00_police/02_AI_INSTRUCTIONS.md`<br>- `00_police/03_PROJECT_RULES.md`<br>- `02_Requirement/01_BUSINESS_REQUIREMENTS.md`<br>- `02_Requirement/02_FUNCTIONAL_REQUIREMENTS.md`<br>- `02_Requirement/03_NON_FUNCTIONAL_REQUIREMENTS.md`<br>- `02_Requirement/04_ROLES_PERMISSIONS.md`<br>- `05_Development/Pharma_Flow-main/` (Mã nguồn thực tế) |

---

## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | 30/09/2026 | Nhóm Documentation G3 | Dự thảo quy chuẩn đặt tên file và cấu trúc metadata ban đầu | Bản nháp nội bộ |
| **v0.5** | 19/10/2026 | Nhóm Documentation G3 | Bổ sung quy tắc đánh mã định danh yêu cầu (BR, FR, NFR) và ma trận truy xuất | Bản xem xét kỹ thuật |
| **v1.0** | 26/10/2026 | Senior Architect & Doc Specialist | Chuẩn hóa toàn bộ 12 phần quy chuẩn quản trị tài liệu dự án; chuẩn hóa vòng đời tài liệu, quy tắc đánh version SemVer, biểu mẫu metadata và hướng dẫn cho AI Coding Agents | Trình duyệt Hội đồng |

---

## MỤC LỤC CHI TIẾT

1. [Purpose & Scope (Mục đích & Phạm vi)](#1-purpose--scope-mục-đích--phạm-vi)
2. [Document Classification (Phân loại Tài liệu & Cấu trúc Thư mục)](#2-document-classification-phân-loại-tài-liệu--cấu-trúc-thư-mục)
3. [Naming Conventions (Quy ước Đặt tên File & Thư mục)](#3-naming-conventions-quy-ước-đặt-tên-file--thư-mục)
4. [Document ID Standards (Chuẩn mực Mã Định danh Tài liệu & Yêu cầu)](#4-document-id-standards-chuẩn-mực-mã-định-danh-tài-liệu--yêu-cầu)
5. [Document Template (Cấu trúc Khung Tài liệu Mẫu & Metadata)](#5-document-template-cấu-trúc-khung-tài-liệu-mẫu--metadata)
6. [Versioning Rules (Quy tắc Quản lý Phiên bản SemVer)](#6-versioning-rules-quy-tắc-quản-lý-phiên-bản-semver)
7. [Document Status Lifecycle (Vòng đời & Trạng thái Tài liệu)](#7-document-status-lifecycle-vòng-đời--trạng-thái-tài-liệu)
8. [Traceability Rules (Quy tắc Liên kết & Ma trận Truy xuất RTM)](#8-traceability-rules-quy-tắc-liên-kết--ma-trận-truy-xuất-rtm)
9. [Source of Truth (Nguồn Chân lý & Xử lý Xung đột Tài liệu)](#9-source-of-truth-nguồn-chân-lý--xử-lý-xung-đột-tài-liệu)
10. [Review & Approval (Quy trình Rà soát & Phê duyệt Tài liệu)](#10-review--approval-quy-trình-rà-soát--phê-duyệt-tài-liệu)
11. [AI Documentation Rules (Quy chuẩn Soạn thảo Tài liệu cho AI Coding Agents)](#11-ai-documentation-rules-quy-chuẩn-soạn-thảo-tài-liệu-cho-ai-coding-agents)
12. [Maintenance & Change History (Bảo trì & Quản lý Thay đổi)](#12-maintenance--change-history-bảo-trì--quản-lý-thay-đổi)
13. [Phụ lục & Biểu mẫu Mẫu (Appendices & Checklists)](#13-phụ-lục--biểu-mẫu-mẫu-appendices--checklists)

---

## 1. PURPOSE & SCOPE (MỤC ĐÍCH & PHẠM VI)

### 1.1. Mục đích Tài liệu
Tài liệu **Quy chuẩn Quản trị Tài liệu Dự án (Document Rules — DOC)** này thiết lập hệ thống nguyên tắc, tiêu chuẩn định dạng, quy ước đặt tên, vòng đời tài liệu và quy trình kiểm soát phiên bản **ÁP DỤNG THỐNG NHẤT** cho toàn bộ hệ thống tài liệu trong dự án **PharmaFlow**.

Tài liệu hướng tới 4 mục tiêu chiến lược:
1. **Chuẩn hóa Tri thức Kỹ thuật:** Tạo ra hệ thống tài liệu mạch lạc, chuyên nghiệp, dễ đọc, dễ bảo trì, đáp ứng đầy đủ yêu cầu học phần ISP392 và tiêu chuẩn công nghiệp phần mềm.
2. **Loại trừ Lạc hậu Tài liệu (Zero Documentation Drift):** Đảm bảo mọi thay đổi trong mã nguồn hoặc cơ sở dữ liệu đều được cập nhật đồng bộ vào tài liệu yêu cầu tương ứng.
3. **Truy vết Toàn vẹn (End-to-End Traceability):** Mọi chức năng trong mã nguồn đều có thể truy ngược về Yêu cầu Chức năng (`FR`), Yêu cầu Nghiệp vụ (`BR`), Use Case (`UC`) và Luồng hoạt động (`SWL`).
4. **Định hướng Tác nhân AI:** Hướng dẫn các mô hình AI Coding Assistants cách cấu trúc, định dạng và duy trì tính nhất quán khi sinh mới hoặc chỉnh sửa tài liệu.

### 1.2. Phạm vi Áp dụng
Áp dụng trên toàn bộ 8 thư mục tài liệu và mã nguồn thuộc cấu trúc thư mục gốc của repository `FA26_ISP392_IS2005_G3`:
- `00_police/`: Hệ thống các văn bản chính sách và quy chuẩn điều hành tối cao.
- `01_Planning/`: Tài liệu kế hoạch, tổng quan dự án, phạm vi và danh mục phân hệ.
- `02_Requirement/`: Tài liệu đặc tả yêu cầu nghiệp vụ, chức năng, phi chức năng, phân quyền, use cases và workflows.
- `03_Design/`: Tài liệu thiết kế kiến trúc, bản vẽ cơ sở dữ liệu, sơ đồ màn hình Draw.io và UML.
- `04_Implement/`: Hướng dẫn môi trường, cấu hình kỹ thuật và triển khai.
- `05_Development/`: Toàn bộ mã nguồn thực tế (Java, JSP, CSS, JS, SQL, Ant build).
- `06_Reports/`: Báo cáo tiến độ tuần, báo cáo Sprint và tài liệu thuyết trình đồ án.
- `07_Document - References/`: Tài liệu tham khảo, văn bản pháp lý y tế và đề tài gốc.

---

## 2. DOCUMENT CLASSIFICATION (PHÂN LOẠI TÀI LIỆU & CẤU TRÚC THƯ MỤC)

Toàn bộ tài liệu của dự án PharmaFlow được phân cấp thành **4 Cấp độ Quản trị (Hierarchy Levels)**:

```
┌────────────────────────────────────────────────────────────────────────┐
│                   HỆ THỐNG PHÂN CẤP TÀI LIỆU PHARMAFLOW                │
├─────────┬──────────────────────┬───────────────────────────────────────┤
│ Cấp độ  │ Nhóm Tài liệu        │ Vị trí Thư mục & Tài liệu Đại diện    │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ CẤP 1   │ Chính sách Quản trị  │ 00_police/                            │
│         │ (Governance Policies)│ - 01_README.md (Master Entry Point)   │
│         │                      │ - 02_AI_INSTRUCTIONS.md (AI Directive)│
│         │                      │ - 03_PROJECT_RULES.md (Project Rules) │
│         │                      │ - 04_DOCUMENT_RULES.md (Tài liệu này) │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ CẤP 2   │ Kế hoạch & Phạm vi   │ 01_Planning/                          │
│         │ (Planning & Scope)   │ - 01_Project_Overview.md              │
│         │                      │ - 02_PROJECT_SCOPE.md                 │
│         │                      │ - 03_MODULE_LIST.md                   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ CẤP 3   │ Đặc tả Yêu cầu       │ 02_Requirement/                       │
│         │ (Requirements Specs) │ - 01_BUSINESS_REQUIREMENTS.md (BRD)   │
│         │                      │ - 02_FUNCTIONAL_REQUIREMENTS.md (FRS) │
│         │                      │ - 03_NON_FUNCTIONAL_REQUIREMENTS.md   │
│         │                      │ - 04_ROLES_PERMISSIONS.md (RPM)       │
│         │                      │ - 7mainflow/ (SWL 1 -> SWL 7)         │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ CẤP 4   │ Thiết kế & Báo cáo   │ 03_Design/, 05_Development/, 06_Rep.. │
│         │ (Design, Code, Reps) │ - pharma.drawio, db_vi_full.sql       │
│         │                      │ - rule.md, README.md, Báo cáo tuần    │
└─────────┴──────────────────────┴───────────────────────────────────────┘
```

---

## 3. NAMING CONVENTIONS (QUY ƯỚC ĐẶT TÊN FILE & THƯ MỤC)

Nhằm đảm bảo tính trực quan, dễ sắp xếp theo thứ tự ưu tiên và thân thiện với hệ thống quản lý mã nguồn Git, toàn bộ file và thư mục phải tuân thủ nghiêm ngặt các quy ước sau:

### 3.1. Quy ước Đặt tên Thư mục
- Tên thư mục cấp 1 bắt buộc có tiền tố số thứ tự gồm 2 chữ số kèm dấu gạch dưới:  
  `00_police`, `01_Planning`, `02_Requirement`, `03_Design`, `04_Implement`, `05_Development`, `06_Reports`, `07_Document - References`.
- **Tuyệt đối không tự ý đổi tên thư mục** gốc của dự án.
- Thư mục con cấp 2 trở đi sử dụng chữ thường, phân cách bằng dấu gạch ngang (kebab-case) hoặc viết hoa dạng PascalCase theo quy ước đã định hình: `7mainflow`, `Description-ScreenFL`, `plantuml`.

### 3.2. Quy ước Đặt tên File Tài liệu Markdown
- Mọi tài liệu kỹ thuật chính thức phải sử dụng định dạng Markdown (`.md`).
- Tên file tài liệu kỹ thuật cấp cao bắt buộc có tiền tố số thứ tự 2 chữ số để định hình thứ tự đọc tự nhiên:  
  - Trong `00_police/`: `01_README.md`, `02_AI_INSTRUCTIONS.md`, `03_PROJECT_RULES.md`, `04_DOCUMENT_RULES.md`.
  - Trong `01_Planning/`: `01_Project_Overview.md`, `02_PROJECT_SCOPE.md`, `03_MODULE_LIST.md`.
  - Trong `02_Requirement/`: `01_BUSINESS_REQUIREMENTS.md`, `02_FUNCTIONAL_REQUIREMENTS.md`, `03_NON_FUNCTIONAL_REQUIREMENTS.md`, `04_ROLES_PERMISSIONS.md`.
- Phần tên văn bản sử dụng chữ hoa toàn bộ (`UPPER_SNAKE_CASE`) đối với các tài liệu quy chuẩn quan trọng, hoặc `PascalCase` đối với các tài liệu tổng quan.
- Không sử dụng ký tự có dấu, khoảng trắng (space) hoặc các ký tự đặc biệt (`!@#$%^&*`) trong tên file tài liệu mới.

---

## 4. DOCUMENT ID STANDARDS (CHUẨN MỰC MÃ ĐỊNH DANH TÀI LIỆU & YÊU CẦU)

### 4.1. Cấu trúc Mã Định danh Tài liệu (Document ID)
Mỗi tài liệu kỹ thuật trong dự án PharmaFlow bắt buộc phải có một mã định danh duy nhất (Document Code) theo cấu trúc chuẩn:

$$\textbf{[DỰ ÁN]-[HỌC KỲ]-[NHÓM]-[GIAI ĐOẠN]-[LOẠI TÀI LIỆU]-v[PHIÊN BẢN]}$$

*Ví dụ chuẩn mực đã ban hành:*
- `ISP392-IS2005-G3-POL-README-v1.0`: Master Policy README Document.
- `ISP392-IS2005-G3-POL-AI-v1.0`: AI Coding Governance Directive.
- `ISP392-IS2005-G3-POL-PR-v1.0`: Project Rules Master Document.
- `ISP392-IS2005-G3-POL-DOC-v1.0`: Document Rules Directive (Tài liệu này).
- `ISP392-IS2005-G3-REQ-BRD-v1.0`: Business Requirements Document.
- `ISP392-IS2005-G3-REQ-FRS-v1.0`: Functional Requirements Specification.
- `ISP392-IS2005-G3-REQ-NFRS-v1.0`: Non-Functional Requirements Specification.
- `ISP392-IS2005-G3-REQ-RPM-v1.0`: Roles & Permissions Matrix.

### 4.2. Cấu trúc Mã Định danh Yêu cầu & Quy tắc (Item ID Taxonomy)
Để phục vụ việc lập Ma trận Truy xuất RTM, mọi điều khoản, quy tắc và yêu cầu trong dự án phải được gán mã định danh phân cấp:

| Loại Yêu cầu / Quy tắc | Tiền tố Mã (Prefix) | Cấu trúc Mã Chuẩn | Ví dụ Minh họa Cụ thể |
|:---|:---:|:---|:---|
| **Mục tiêu Kinh doanh** | `BO` | `BO-[STT]` | `BO-01` (Giảm thất thoát hạn dùng $\ge 85\%$) |
| **Quy tắc Nghiệp vụ** | `BR` | `BR-[STT]` | `BR-06` (Cấm bán online thuốc kê đơn Rx) |
| **Yêu cầu Chức năng** | `FR` | `FR-[MODULE]-[STT]` | `FR-POS-01` (Quét mã vạch bán hàng POS) |
| **Yêu cầu Phi Chức năng**| `NFR` | `NFR-[CATEGORY]-[STT]` | `NFR-PERF-01` (Tốc độ quét POS $\le 500\text{ms}$) |
| **Nguyên tắc Quản trị** | `PR` | `PR-[STT]` | `PR-014` (Giao dịch nguyên tử ACID bắt buộc) |
| **Vai trò Người dùng** | `ROLE` | `ROLE-[STT]` | `ROLE-01` (`CHU_QUAN_QUAN_TRI`) |
| **Quyền Tác nghiệp** | `PERM` | `PERM-[MODULE]-[STT]` | `PERM-REP-02` (Xem báo cáo doanh thu tài chính) |
| **Use Case Hệ thống** | `UC` | `UC[STT]` | `UC12` (Nhập kho theo Lô và Hạn dùng) |
| **Luồng Hoạt động Core** | `SWL` | `SWL 2.[STT]` | `SWL 2.3` (POS Selling & Payment Flow) |
| **Vấn đề Cần Xác nhận** | `OQ` | `OQ-[LOẠI]-[STT]` | `OQ-FR-01` (Cơ chế nhập đơn thuốc tại quầy) |

---

## 5. DOCUMENT TEMPLATE (CẤU TRÚC KHUNG TÀI LIỆU MẪU & METADATA)

Mọi tài liệu kỹ thuật khi được tạo mới **BẮT BUỘC** phải tuân thủ cấu trúc 5 khối chuẩn mực:

### 5.1. Khối 1: Header & Bảng Metadata
Đặt ngay đầu file Markdown, chứa thông tin nhận diện tài liệu:
```markdown
# [TÊN TÀI LIỆU VIẾT HOA TOÀN BỘ] (MÃ SỐ FILE)
### [TIÊU ĐỀ PHỤ TIẾNG ANH - SUBTITLE]
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-[PHASE]-[TYPE]-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Thẩm quyền biên soạn** | [Chức danh tác giả, ví dụ: Senior System Analyst] |
| **Ngày ban hành** | DD/MM/YYYY |
| **Tài liệu tham chiếu căn cứ** | - [Đường dẫn link tài liệu liên quan 1]<br>- [Đường dẫn link tài liệu liên quan 2] |
```

### 5.2. Khối 2: Bảng Lịch sử Thay đổi (Revision History)
Nằm ngay dưới bảng Metadata:
```markdown
## BẢNG THEO DÕI THAY ĐỔI TÀI LIỆU (DOCUMENT REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Tóm tắt nội dung thay đổi | Trạng thái |
| :---: | :---: | :--- | :--- | :---: |
| **v0.1** | DD/MM/YYYY | [Tên/Nhóm] | Dự thảo nội dung ban đầu | Bản nháp nội bộ |
| **v1.0** | DD/MM/YYYY | [Tên/Nhóm] | Ban hành bản chính thức Baseline | Chờ duyệt |
```

### 5.3. Khối 3: Mục lục Điều hướng (Table of Contents)
Liệt kê danh sách các đề mục cấp 1 và cấp 2 kèm liên kết neo (Anchor links) chuẩn Markdown.

### 5.4. Khối 4: Nội dung Chi tiết (Core Content Body)
Nội dung phân chia rành mạch từ Mục 1 đến Mục N. Các nguyên tắc, yêu cầu phải sử dụng cấu trúc bảng, danh sách gạch đầu dòng, code blocks hoặc callouts (`> [!NOTE]`, `> [!WARNING]`, `> [!CAUTION]`).

### 5.5. Khối 5: Phần Kết thúc (Related Docs, Open Questions & Governance Note)
- Danh mục tài liệu liên quan (Clickable links `file:///`).
- Bảng câu hỏi mở / Quyết định cần phê duyệt (`Open Questions & Decision Points`).
- Hộp ghi chú điều hành (*Governance Closing Note*).

---

## 6. VERSIONING RULES (QUY TẮC QUẢN LÝ PHIÊN BẢN SEMVER)

Dự án áp dụng quy tắc quản lý phiên bản tài liệu tương thích với chuẩn **Semantic Versioning (SemVer) dành cho Tài liệu**:

$$\textbf{v[MAJOR].[MINOR]}$$

```
┌────────────────────────────────────────────────────────────────────────┐
│                   QUY CHUẨN ĐÁNH SỐ PHIÊN BẢN TÀI LIỆU                 │
├─────────┬──────────────────────┬───────────────────────────────────────┤
│ v0.x    │ Bản nháp Ban đầu     │ Giai đoạn soạn thảo, thảo luận nhóm;  │
│ (Draft) │ (v0.1, v0.2, v0.5...)│ chưa đủ điều kiện chuyển giao tiếp.   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ v1.0    │ Bản Cơ sở Nghiệm thu │ Bản hoàn chỉnh đầy đủ cấu trúc, đã đối│
│(Baseline│ (Baseline Release)   │ chiếu mã nguồn và CSDL; trình duyệt   │
│ Release)│                      │ Giảng viên / Hội đồng đồ án ISP392.   │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ v1.x    │ Thay đổi Nhỏ         │ Bổ sung ghi chú, sửa lỗi chính tả,    │
│ (Minor) │ (v1.1, v1.2...)      │ làm rõ luồng xử lý mà KHÔNG làm thay  │
│         │                      │ đổi ranh giới phạm vi hoặc schema DB. │
├─────────┼──────────────────────┼───────────────────────────────────────┤
│ v2.0    │ Thay đổi Trọng yếu   │ Thay đổi ranh giới phạm vi (thêm/bớt  │
│ (Major) │ (Major Architecture) │ Use Case), đổi cấu trúc bảng CSDL     │
│         │                      │ hoặc nâng cấp công nghệ nền tảng.     │
└─────────┴──────────────────────┴───────────────────────────────────────┘
```

---

## 7. DOCUMENT STATUS LIFECYCLE (VÒNG ĐỜI & TRẠNG THÁI TÀI LIỆU)

Mỗi tài liệu kỹ thuật trong hệ thống luôn ở một trong 4 trạng thái vòng đời sau:

```
  ┌──────────────────┐
  │ 1. DRAFT         │ Tài liệu đang trong quá trình soạn thảo bởi BA/Architect.
  └────────┬─────────┘
           │ (Hoàn tất soạn thảo & Kiểm tra chéo)
           ▼
  ┌──────────────────┐
  │ 2. REVIEW        │ Đang được thẩm tra kỹ thuật bởi Technical Lead / Peer Reviewers.
  └────────┬─────────┘
           │ (Đạt chuẩn kỹ thuật & Trình Giảng viên / Hội đồng)
           ▼
  ┌──────────────────┐
  │ 3. APPROVED      │ Đã được phê duyệt chính thức bởi Giảng viên / Project Sponsor.
  └────────┬─────────┘
           │ (Khi có phiên bản Major mới thay thế)
           ▼
  ┌──────────────────┐
  │ 4. DEPRECATED    │ Hết hiệu lực; được lưu trữ phục vụ đối soát lịch sử.
  └──────────────────┘
```

### Quy định Bắt buộc về Gán Trạng thái Hiện tại:
- **Tuyệt đối không tự ý gán nhãn `APPROVED`:** Cho đến khi có văn bản hoặc chỉ thị xác nhận trực tiếp của Giảng viên hướng dẫn / Chủ nhiệm đề tài, mọi tài liệu kỹ thuật mới tạo **BẮT BUỘC** phải ghi trạng thái:  
  `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION`.
- **Gán nhãn xác minh đối với từng yêu cầu con:**
  - 🟢 **`[VERIFIED]`**: Tính năng/quy tắc đã có code và CSDL thực tế chứng minh trong `Pharma_Flow-main`.
  - 🟡 **`[PARTIALLY IMPLEMENTED]`**: Tính năng đã có một phần giao diện hoặc CSDL, chưa thông suốt end-to-end.
  - 🔴 **`[PROPOSED / OUT-OF-SCOPE]`**: Tính năng đề xuất mới hoặc thuộc lộ trình tương lai.

---

## 8. TRACEABILITY RULES (QUY TẮC LIÊN KẾT & TRUY VẾT RTM)

Mọi yêu cầu kỹ thuật trong dự án PharmaFlow phải đảm bảo **Khả năng Truy vết Hai chiều (Bi-directional Traceability)** theo chuỗi mắt xích khép kín:

$$\text{Mục tiêu Kinh doanh (BO)} \longleftrightarrow \text{Quy tắc Nghiệp vụ (BR)} \longleftrightarrow \text{Yêu cầu Chức năng (FR)} \longleftrightarrow \text{Use Case (UC)} \longleftrightarrow \text{Servlet / DAO / JSP}$$

```
┌────────────────────────────────────────────────────────────────────────┐
│                   MÔ HÌNH TRUY VẾT TOÀN VẸN PHARMAFLOW                 │
├────────────────────────────────────────────────────────────────────────┤
│ BO-01: Giảm tổn thất do thuốc quá hạn                                  │
│   ▲                                                                    │
│   └── BR-14: Xuất kho theo thuật toán FEFO tuyệt đối                   │
│         ▲                                                              │
│         └── FR-POS-02: Tự động phân bổ lô xuất bán theo FEFO           │
│               ▲                                                        │
│               ├── UC24: Deduct stock using FEFO                        │
│               │     ▲                                                  │
│               │     └── SWL 2.3: Bán hàng tại quầy POS & Thanh toán    │
│               └── Triển khai thực tế trong Codebase:                   │
│                     ├── Controller: PosServlet.java                    │
│                     ├── Data Access: PosDAO.java (SELECT ... FOR UPDATE│
│                     │                             ORDER BY expiry_date)│
│                     └── View: web/WEB-INF/views/pos/dashboard.jsp      │
└────────────────────────────────────────────────────────────────────────┘
```

- Mọi file `02_FUNCTIONAL_REQUIREMENTS.md` phải duy trì Ma trận Truy xuất RTM cập nhật.
- Khi một Use Case bị thay đổi, lập trình viên phải tra cứu bảng RTM để xác định toàn bộ các Controller và DAO chịu ảnh hưởng.

---

## 9. SOURCE OF TRUTH (NGUỒN CHÂN LÝ & XỬ LÝ XUNG ĐỘT TÀI LIỆU)

Khi phát hiện mâu thuẫn giữa các tài liệu kỹ thuật, mọi thành viên và tác nhân AI phải tuân thủ nghiêm ngặt **Thang bậc Ưu tiên 7 Cấp** (đã được phê chuẩn tại `00_police/01_README.md` và `03_PROJECT_RULES.md`):

1. **Level 1 (Tối cao):** Chỉ dẫn bằng văn bản rõ ràng của Người dùng / Giảng viên trong phiên làm việc hiện tại.
2. **Level 2:** Hệ thống Chính sách Quản trị Dự án (`00_police/01_README.md`, `03_PROJECT_RULES.md`).
3. **Level 3:** Tài liệu Kế hoạch Phạm vi (`01_Planning/02_PROJECT_SCOPE.md`) & Quy chuẩn Code (`rule.md`).
4. **Level 4:** Đặc tả Yêu cầu Nghiệp vụ đã Chốt (`02_Requirement/01_BUSINESS_REQUIREMENTS.md`, `02_FUNCTIONAL_...`).
5. **Level 5:** Cấu trúc Cơ sở Dữ liệu Thực tế (`05_Development/Pharma_Flow-main/db_vi_full.sql`).
6. **Level 6:** Mã nguồn Đang Chạy Thực tế trong `src/java/` và `web/`.
7. **Level 7 (Thấp nhất):** Tài liệu Tham khảo Bên ngoài / Bản nháp cũ trong `07_Document - References/`.

> [!CAUTION]
> **NGUYÊN TẮC CẤM ĐOÁN MÒ (NO SILENT GUESSING):**  
> Tuyệt đối không được tự ý giải quyết xung đột bằng cách "chọn bừa" một tài liệu. Bắt buộc phải trích dẫn điểm mâu thuẫn vào mục `Open Questions` và yêu cầu Quản lý Dự án xác nhận.

---

## 10. REVIEW & APPROVAL (QUY TRÌNH RÀ SOÁT & PHÊ DUYỆT TÀI LIỆU)

Quy trình thẩm tra và phê duyệt tài liệu kỹ thuật được tiến hành qua 4 bước:

```
  ┌──────────────────┐
  │ BƯỚC 1: TỰ KIỂM  │ Tác giả rà soát Checklist tại Mục 13.3 (Định dạng, ID, Links).
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Thẩm tra chéo giữa BA, Lead Architect và Developer.
  │ BƯỚC 2: PEER REV │ Kiểm tra tính khả thi kỹ thuật và không có xung đột.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Trình nộp tài liệu lên Giảng viên hướng dẫn / Chủ nhiệm đề tài.
  │ BƯỚC 3: TRÌNH DUYỆT Chuyển trạng thái sang PENDING CONFIRMATION.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Nhận ý kiến phê chuẩn chính thức; cập nhật trạng thái
  │ BƯỚC 4: BAN HÀNH │ sang APPROVED; lưu trữ bản Baseline vào Git main branch.
  └──────────────────┘
```

---

## 11. AI DOCUMENTATION RULES (QUY CHUẨN SOẠN THẢO TÀI LIỆU CHO AI)

Dành riêng cho các tác nhân AI (Claude, Gemini, Cursor, Copilot, ChatGPT,...):

1. **Ngôn ngữ Soạn thảo:** Bắt buộc viết bằng Tiếng Việt chuẩn mực, giữ nguyên các thuật ngữ kỹ thuật tiếng Anh phổ biến khi dịch sang tiếng Việt làm giảm tính chính xác (ví dụ: *ACID Transactions, FEFO, Soft-Delete, Race Condition, PreparedStatement, Session Timeout, Role-Based Access Control*).
2. **Quy chuẩn Liên kết File:** Bắt buộc tạo liên kết có thể nhấp được (Clickable markdown links) dạng `[tên_file](file:///E:/FA26_ISP392_IS2005_G3/...)` cho mọi đường dẫn tệp tin trong workspace.
3. **Không Bịa đặt Nghiệp vụ (Zero Hallucination):** Không được tự tạo thêm các thực thể CSDL hay luồng màn hình không có trong tài liệu quy hoạch.
4. **Không Ghi đè Tùy tiện:** Luôn đọc nội dung file hiện có bằng `view_file` trước khi dùng lệnh ghi đè (`write_to_file` với `Overwrite: true`).
5. **Cấm Đưa Bí mật vào Tài liệu:** Không bao giờ ghi mật khẩu tài khoản thật, API keys vào tài liệu kỹ thuật.

---

## 12. MAINTENANCE & CHANGE HISTORY (BẢO TRÌ & QUẢN LÝ THAY ĐỔI)

- **Chu kỳ Rà soát Tài liệu:** Rà soát và đồng bộ hóa tài liệu vào mỗi thứ Bảy hàng tuần hoặc trước mỗi đợt nộp báo cáo Sprint của học phần ISP392.
- **Quy tắc Lưu trữ Bản cũ:** Khi ban hành phiên bản Major mới (ví dụ từ v1.0 lên v2.0), phiên bản cũ phải được lưu trữ trong thư mục lưu trữ lịch sử hoặc được đánh dấu rõ ràng trong bảng Revision History.
- **Xử lý Khi Mã nguồn Thay đổi:** Lập trình viên sửa Controller hoặc CSDL có nghĩa vụ mở Issue cập nhật tài liệu hoặc trực tiếp cập nhật vào `02_FUNCTIONAL_REQUIREMENTS.md` trong cùng một Pull Request.

---

## 13. PHỤ LỤC & BIỂU MẪU MẪU (APPENDICES & CHECKLISTS)

### 13.1. Document Metadata Template (Biểu mẫu Khung Header)
```markdown
# [TÊN TÀI LIỆU VIẾT HOA] ([MÃ FILE].md)
### [ENGLISH SUBTITLE]
#### HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG DƯỢC PHẨM THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN

---

| **THÔNG TIN TÀI LIỆU (METADATA)** | **CHI TIẾT** |
| :--- | :--- |
| **Mã tài liệu (Document ID)** | `ISP392-IS2005-G3-[PHASE]-[CODE]-v1.0` |
| **Dự án (Project)** | PharmaFlow — Smart Pharmacy Inventory & POS |
| **Khóa học / Học phần** | ISP392 (IS Project) — Lớp IS2005 — Học kỳ Fall 2026 |
| **Phiên bản (Version)** | v1.0 — Baseline Draft for Review |
| **Trạng thái (Status)** | `DRAFT — PENDING PROJECT SPONSOR / INSTRUCTOR CONFIRMATION` |
| **Thẩm quyền biên soạn** | [Chức danh chuyên môn] |
| **Ngày ban hành** | DD/MM/YYYY |
| **Tài liệu tham chiếu căn cứ** | - [Đường dẫn file tham chiếu 1]<br>- [Đường dẫn file tham chiếu 2] |
```

### 13.2. Bảng Ví dụ Mẫu về Đánh Mã Định danh (ID Examples Catalog)
```
- Mục tiêu Kinh doanh:    BO-01, BO-02, BO-03
- Quy tắc Nghiệp vụ:     BR-01, BR-06, BR-14
- Yêu cầu Chức năng:     FR-SYS-01, FR-CAT-02, FR-PUR-02, FR-INV-01, FR-POS-01, FR-ECO-03, FR-FUL-02, FR-REP-02
- Yêu cầu Phi Chức năng: NFR-PERF-01, NFR-SEC-01, NFR-REL-01, NFR-USA-01, NFR-CMP-01, NFR-MAI-01
- Nguyên tắc Quản trị:   PR-001, PR-007, PR-014, PR-025, PR-030
- Vai trò Người dùng:    ROLE-01 (CHU_QUAN_QUAN_TRI), ROLE-02 (NHAN_VIEN), ROLE-03 (NHAN_VIEN_GIAO_HANG), ROLE-04 (KHACH_HANG)
- Quyền Tác nghiệp:      PERM-SYS-01, PERM-POS-01, PERM-REP-02
- Câu hỏi Cần Quyết định:OQ-DOC-01, OQ-FR-01, OQ-PR-01
```

### 13.3. Document Review Checklist (Bảng Kiểm Tra Rà Soát Tài Liệu)
Trước khi bàn giao một file tài liệu Markdown, tác giả và AI phải rà soát 8 điểm:
- [ ] 1. Tên file có tuân thủ đúng quy ước (Số thứ tự + Tên viết hoa / PascalCase) không?
- [ ] 2. Bảng Metadata ở đầu file có đầy đủ Document ID, Phiên bản, Trạng thái không?
- [ ] 3. Bảng Lịch sử Thay đổi (Revision History) có ghi nhận ngày và tóm tắt nội dung không?
- [ ] 4. Mọi yêu cầu con có được đánh mã định danh chuẩn (`BR`, `FR`, `NFR`, `PR`) không?
- [ ] 5. Trạng thái yêu cầu có được phân định minh bạch (`VERIFIED`, `PARTIAL`, `OUT-OF-SCOPE`) không?
- [ ] 6. Các đường dẫn tệp tin nội bộ có sử dụng clickable markdown link (`file:///...`) không?
- [ ] 7. Đã kiểm tra không có xung đột với các tài liệu Cấp 1 (`00_police/`) và CSDL thực tế chưa?
- [ ] 8. Tài liệu có ghi nhận các điểm mở (`Open Questions`) cần xin ý kiến giảng viên không?

---

## 14. CÁC VẤN ĐỀ CẦN XÁC NHẬN (OPEN QUESTIONS & DECISION POINTS)

| Mã Điểm | Vấn đề Quản trị Tài liệu Cần Quyết định | Hiện trạng Triển khai | Đề xuất của Nhóm Quản trị Kỹ thuật | Trạng thái |
| :---: | :--- | :--- | :--- | :---: |
| **OQ-DOC-01** | **Ngôn ngữ trong Tài liệu Thiết kế Kỹ thuật:** Các tài liệu mô tả chi tiết API hoặc Prompt triển khai trong `PharmaFlow_Complete_Guide_FINAL.md` đang viết bằng tiếng Anh. Có cần dịch sang tiếng Việt toàn bộ không? | Hiện tại Complete Guide viết tiếng Anh để thuận tiện cho coding agent; các tài liệu Requirement và Policy viết tiếng Việt. | Đề xuất: Giữ nguyên tiếng Anh cho các prompt kỹ thuật; toàn bộ tài liệu đặc tả, chính sách và báo cáo giữ tiếng Việt chuẩn mực. | `PENDING CONFIRMATION` |
| **OQ-DOC-02** | **Công cụ Vẽ Sơ đồ Chuẩn:** Bản vẽ thiết kế hiện tại dùng Draw.io (`pharma.drawio`) và PlantUML. Có cần xuất toàn bộ sang ảnh PNG đính kèm vào Markdown không? | Đã có một số thư mục chứa ảnh và file `.drawio` gốc. | Đề xuất: Duy trì song song file nguồn `.drawio` / `.puml` và xuất ảnh PNG nhúng vào file `.md` để tiện xem trực tiếp trên GitHub/IDE. | `PENDING CONFIRMATION` |
| **OQ-DOC-03** | **Tần suất Đánh số Phiên bản Tài liệu:** Khi có thay đổi nhỏ về câu chữ trong tài liệu, có cần tăng số phiên bản từ `v1.0` lên `v1.1` ngay lập tức không? | Nhóm hiện cập nhật trực tiếp vào file. | Đề xuất: Thay đổi lỗi chính tả/format không tăng version; chỉ tăng `v1.1` khi có thêm quy tắc hoặc làm rõ logic xử lý. | `PENDING CONFIRMATION` |

---

> **LƯU Ý QUẢN TRỊ:** Tài liệu `04_DOCUMENT_RULES.md` là chuẩn mực bắt buộc cho toàn bộ tài liệu kỹ thuật của dự án PharmaFlow. Mọi tài liệu mới được tạo ra nếu không tuân thủ cấu trúc Metadata, chuẩn mã định danh và quy tắc truy vết tại đây sẽ bị từ chối nghiệm thu kỹ thuật.
