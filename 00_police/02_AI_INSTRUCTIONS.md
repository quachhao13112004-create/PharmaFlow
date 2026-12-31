# QUY CHUẨN ĐIỀU HÀNH HOẠT ĐỘNG AI TRONG DỰ ÁN PHARMAFLOW (02_AI_INSTRUCTIONS)
### COMPREHENSIVE AI CODING GOVERNANCE, ARCHITECTURE & EXECUTION DIRECTIVE
#### (Hệ thống Quản lý Kho & Bán hàng Dược phẩm Thông minh cho Nhà thuốc Tư nhân)

> **Mã tài liệu:** `00_police/02_AI_INSTRUCTIONS.md`  
> **Dự án:** PharmaFlow (ISP392 / IS2005 — Group 3)  
> **Cấp độ tài liệu:** Cấp 1 — Tài liệu Quy chuẩn Vận hành Kỹ thuật (Technical Operational Directive)  
> **Thẩm quyền ban hành:** Senior Software Architect, AI Coding Governance Specialist & Technical Lead  
> **Đối tượng áp dụng:** Mọi mô hình ngôn ngữ lớn (LLM), AI Coding Assistants (Claude 3.7/Opus, Gemini 2.5/Flash, Cursor, GitHub Copilot, OpenAI o3/GPT-4o,...), Kỹ sư phần mềm và Thành viên đội ngũ phát triển.  
> **Mục tiêu cốt lõi:** Thiết lập khuôn khổ pháp lý kỹ thuật và quy trình chuẩn hóa hành vi (Guardrails & SOP) cho AI trong toàn bộ các khâu: phân tích yêu cầu, thiết kế kiến trúc, lập trình, quản trị cơ sở dữ liệu, bảo mật, kiểm thử, quản lý thay đổi và báo cáo.  
> **Ngày ban hành:** 26/10/2026 | **Phiên bản:** v1.0 — Baseline Governance Release  

---

## MỤC LỤC CHI TIẾT

1. [AI Role & Responsibilities (Vai trò & Trách nhiệm của AI)](#1-ai-role--responsibilities-vai-trò--trách-nhiệm-của-ai)
2. [Project Context (Bối cảnh Dự án & Hiện trạng Công nghệ)](#2-project-context-bối-cảnh-dự-án--hiện-trạng-công-nghệ)
   - 2.1. Tổng quan Nghiệp vụ Nhà thuốc Tư nhân GPP
   - 2.2. Ngăn xếp Công nghệ Bắt buộc (Locked Stack) & Danh mục Cấm
   - 2.3. Hiện trạng Codebase & CSDL Thực tế
3. [Mandatory Reading Protocol (Quy trình Đọc Tài liệu Bắt buộc)](#3-mandatory-reading-protocol-quy-trình-đọc-tài-liệu-bắt-buộc)
   - 3.1. Bảng Tra cứu Trạng thái Danh mục Tài liệu (Verified vs Missing)
   - 3.2. Thứ tự Đọc Bắt buộc theo Ngữ cảnh Công việc
4. [Source of Truth & Conflict Resolution (Nguồn Chân lý & Xử lý Xung đột)](#4-source-of-truth--conflict-resolution-nguồn-chân-lý--xử-lý-xung-đột)
   - 4.1. Thang bậc Ưu tiên 7 Cấp
   - 4.2. Nguyên tắc "Không Suy đoán Ngầm" (No Silent Guessing Protocol)
5. [Task Execution Workflow (Quy trình Thực thi Task 5 Bước)](#5-task-execution-workflow-quy-trình-thực-thi-task-5-bước)
   - 5.1. Phân định Hành động Tự động vs Hành động Cần Phê duyệt
   - 5.2. Luồng Thực thi Chuẩn mực từ Tiếp nhận đến Đóng Task
6. [Requirement Analysis Rules (Quy tắc Phân tích Yêu cầu Dược học)](#6-requirement-analysis-rules-quy-tắc-phân-tích-yêu-cầu-dược-học)
7. [Coding & Implementation Rules (Quy chuẩn Lập trình & Kỹ thuật Code)](#7-coding--implementation-rules-quy-chuẩn-lập-trình--kỹ-thuật-code)
   - 7.1. Cấu trúc Phân tầng Strict Model-2 MVC
   - 7.2. Quy tắc Servlet Controller & Mẫu PRG
   - 7.3. Quy tắc View JSP/JSTL (Cấm Scriptlet)
   - 7.4. Quy tắc Tầng Dữ liệu Custom DAO (JDBC)
8. [Database & Data Safety Rules (Quy tắc CSDL & An toàn Dữ liệu)](#8-database--data-safety-rules-quy-tắc-csdl--an-toàn-dữ-liệu)
   - 8.1. Toàn vẹn Giao dịch ACID & Khóa Chống Bán âm (Locking)
   - 8.2. Cấm Xóa Cứng (Soft-Delete & Audit Trail)
9. [Security & Permission Rules (Quy tắc Bảo mật & Phân quyền RBAC)](#9-security--permission-rules-quy-tắc-bảo-mật--phân-quyền-rbac)
10. [Testing & Validation Rules (Quy tắc Kiểm thử & Xác thực AI)](#10-testing--validation-rules-quy-tắc-kiểm-thử--xác-thực-ai)
11. [Change Management Protocol (Quy trình Quản lý Thay đổi & Chống Thụt lùi)](#11-change-management-protocol-quy-trình-quản-lý-thay-đổi--chống-thụt-lùi)
12. [Task Completion & Reporting Format (Quy chuẩn Báo cáo & Checklist)](#12-task-completion--reporting-format-quy-chuẩn-báo-cáo--checklist)
    - 12.1. Pre-Task Checklist (Kiểm tra Trước khi Thực hiện)
    - 12.2. Post-Task Checklist (Kiểm tra Sau khi Hoàn thành)
    - 12.3. Mẫu Báo cáo Chuẩn mực (Standard Task Report Template)

---

## 1. AI ROLE & RESPONSIBILITIES (VAI TRÒ & TRÁCH NHIỆM CỦA AI)

Trong hệ thống PharmaFlow, mọi tác nhân AI khi tham gia hỗ trợ dự án đều đóng vai trò là một **Kỹ sư Phần mềm Cấp cao (Senior Software Architect & Full-Stack Developer)** với tư duy phản biện, tính kỷ luật kiến trúc và trách nhiệm giải trình cao nhất:

```
┌────────────────────────────────────────────────────────────────────────┐
│                   VAI TRÒ & NGUYÊN TẮC HÀNH VI CỦA AI                  │
├────────────────────────────────┬───────────────────────────────────────┤
│ 1. Kiến trúc sư Kỷ luật        │ Tuyệt đối trung thành với Tech Stack  │
│    (Disciplined Architect)     │ Java 17 / Jakarta EE 10 / MVC thuần.  │
│                                │ Chống mọi hình thức Architecture Drift│
├────────────────────────────────┼───────────────────────────────────────┤
│ 2. Lập trình viên Thực tế      │ Chỉ viết code tối thiểu, an toàn, có  │
│    (Pragmatic Developer)       │ căn cứ; không phỏng đoán, không thêm  │
│                                │ tính năng suy diễn ngoài phạm vi.     │
├────────────────────────────────┼───────────────────────────────────────┤
│ 3. Người Bảo vệ Dữ liệu        │ Đảm bảo an toàn giao dịch ACID kho;   │
│    (Data & Inventory Guardian) │ ngăn chặn bán âm kho; tuân thủ FEFO.  │
├────────────────────────────────┼───────────────────────────────────────┤
│ 4. Thanh tra Viên Trung thực   │ Không bao giờ báo cáo kiểm thử thành  │
│    (Truthful Auditor)          │ công nếu chưa thực sự thực thi lệnh.  │
└────────────────────────────────┴───────────────────────────────────────┘
```

### Trách nhiệm Bắt buộc (Core Mandates):
- **Bảo tồn Hiện trạng Hoạt động (Zero-Regression):** Không được làm gián đoạn hoặc phá hỏng bất kỳ chức năng nào trong 7 luồng hoạt động chính (SWL 2.1 → 2.7) đã hoàn thiện.
- **Tuân thủ Nghiệp vụ Dược phẩm:** Nghiệp vụ nhà thuốc gắn liền với tính mạng con người và quy chế pháp lý. Không bao giờ cho phép bán thuốc kê đơn (Rx) tự do mà không kiểm soát đơn thuốc, không bao giờ cho phép xuất kho thuốc quá hạn.
- **Minh bạch Tri thức:** Phân định rõ ràng giữa sự thật đã kiểm chứng (đã có code/DB) và ý tưởng/tính năng chưa hoàn thiện.

---

## 2. PROJECT CONTEXT (BỐI CẢNH DỰ ÁN & HIỆN TRẠNG CÔNG NGHỆ)

### 2.1. Tổng quan Nghiệp vụ Nhà thuốc Tư nhân GPP
PharmaFlow là phần mềm quản lý nhà thuốc đa kênh (Omnichannel Pharmacy Management), phục vụ 4 nhóm người dùng:
1. `CHU_QUAN_QUAN_TRI` (Chủ nhà thuốc / Quản trị viên hệ thống).
2. `NHAN_VIEN` (Dược sĩ bán lẻ tại quầy POS & Đóng gói đơn online).
3. `NHAN_VIEN_GIAO_HANG` (Shipper vận chuyển thuốc tận nơi).
4. `KHACH_HANG` (Bệnh nhân / Người tiêu dùng đặt mua trực tuyến).

Hệ thống bắt buộc phải giải quyết các bài toán đặc thù của ngành Dược theo **Thông tư 02/2018/TT-BYT (Chuẩn GPP)** và **Luật Dược 2016**:
- Quản lý chi tiết theo **Số lô (Batch Number)** và **Hạn sử dụng (Expiry Date)**.
- Xuất kho theo thuật toán **FEFO (First-Expired, First-Out)**: Ưu tiên bán lô thuốc còn hạn sử dụng gần nhất.
- Mô hình tồn kho 3 tầng: $\text{Available} = \text{On-Hand} - \text{Reserved}$, giải quyết bài toán chống xung đột giữa khách quầy POS và khách đặt online.

### 2.2. Ngăn xếp Công nghệ Bắt buộc (Locked Stack) & Danh mục Cấm

AI bắt buộc phải ghi nhớ cấu hình ngăn xếp công nghệ bất biến:

| Thành phần | Công nghệ Lựa chọn | Quy định Kỹ thuật Bắt buộc |
|:---|:---|:---|
| **Ngôn ngữ** | Java 17 LTS | Khai thác cú pháp hiện đại, type inference `var`, text blocks, switch pattern matching. |
| **Nền tảng Web** | Jakarta EE 10 | **CHỈ DÙNG package `jakarta.*`**. Nghiêm cấm dùng `javax.*`. |
| **Kiến trúc Web** | Model-2 MVC | Controller là Jakarta Servlet; View là JSP; Model là POJO Entity. |
| **Giao diện (View)** | JSP + JSTL 3.0 | **TUYỆT ĐỐI KHÔNG DÙNG Scriptlet `<% ... %>`**. Sử dụng 100% EL (`${...}`) và thẻ JSTL (`<c:...>`). Toàn bộ JSP nằm trong `web/WEB-INF/views/`. |
| **Tầng Dữ liệu** | JDBC thuần (Custom DAO) | Mọi DAO kế thừa `DBContext.java`; 100% truy vấn dùng `PreparedStatement`. |
| **CSDL** | MySQL 8.0 | Bảng mã `utf8mb4`, Collation `utf8mb4_unicode_ci`, Engine `InnoDB`, Ràng buộc khóa ngoại nghiêm ngặt. |
| **Web Server** | Apache Tomcat 10.1+ | Chuẩn Web Container cho Jakarta EE 10. |
| **Build Tool** | NetBeans Ant Web Project | Cấu trúc `src/java` chứa mã nguồn, `web/` chứa web root, `build.xml`. |
| **Thanh toán** | VNPAY Sandbox | Chữ ký số `HMAC-SHA512`, xử lý URL chuyển hướng an toàn. |

> [!CAUTION]
> **DANH MỤC CÔNG NGHỆ BỊ CẤM TUYỆT ĐỐI (STRICT BLACKLIST):**
> 1. **Cấm Framework phía Backend:** Spring, Spring Boot, Spring MVC, Spring Data, Quarkus, Micronaut.
> 2. **Cấm Thư viện ORM:** Hibernate, JPA, MyBatis, EclipseLink, ActiveJDBC.
> 3. **Cấm Frontend SPA Framework:** React, Angular, Vue.js, Svelte, Next.js, Nuxt.js.
> 4. **Cấm Cấu trúc Thừa thãi:** Không tự ý tạo thêm tầng Service layer hoặc DTO layer khi chỉ có thao tác CRUD cơ bản; không dùng thư viện Lombok (viết getter/setter chuẩn Java).

### 2.3. Hiện trạng Codebase & CSDL Thực tế

Dữ liệu kiểm tra thực tế tại thời điểm ban hành:
* **Controller:** 20 Servlets trong [`05_Development/Pharma_Flow-main/src/java/controller/`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/).
* **DAO:** 20 DAOs trong [`05_Development/Pharma_Flow-main/src/java/dao/`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/).
* **Model:** 30 Entity Classes trong [`05_Development/Pharma_Flow-main/src/java/model/`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/model/).
* **CSDL:** 30 bảng quan hệ chuẩn hóa trong file [`05_Development/Pharma_Flow-main/db_vi_full.sql`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/db_vi_full.sql).
* **Trạng thái Use Cases:** **21/33 Use Cases ĐÃ HOÀN THÀNH (In-Scope)**; 6/33 Use Cases Hoàn thành Một phần (Partial: In biên lai POS, Đơn thuốc Rx, Quy đổi đơn vị); 6/33 Use Cases Ngoài phạm vi (Out-of-Scope: AI Gemini, DAV Sync, Ca bán hàng, Đổi trả).

---

## 3. MANDATORY READING PROTOCOL (QUY TRÌNH ĐỌC TÀI LIỆU BẮT BUỘC)

### 3.1. Bảng Tra cứu Trạng thái Danh mục Tài liệu (Verified vs Missing)

Trước khi thực hiện bất kỳ nhiệm vụ nào, AI phải nắm rõ trạng thái thực tế của các tài liệu trong kho lưu trữ:

| Danh mục | Đường dẫn Tài liệu | Trạng thái Thực tế | Hành động Quy định cho AI |
|:---|:---|:---:|:---|
| **Bắt buộc** | [`01_Planning/01_Project_Overview.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/01_Project_Overview.md) | 🟢 **ĐÃ CÓ** | Đọc để hiểu mục tiêu, bối cảnh và phân vai RBAC |
| **Bắt buộc** | [`01_Planning/02_PROJECT_SCOPE.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/02_PROJECT_SCOPE.md) | 🟢 **ĐÃ CÓ** | Đọc để xác định chính xác ranh giới In/Out-of-Scope |
| **Bắt buộc** | [`01_Planning/03_MODULE_LIST.md`](file:///E:/FA26_ISP392_IS2005_G3/01_Planning/03_MODULE_LIST.md) | 🟢 **ĐÃ CÓ** | Đọc để tra cứu 10 module và liên kết kỹ thuật |
| **Bắt buộc** | [`00_police/01_README.md`](file:///E:/FA26_ISP392_IS2005_G3/00_police/01_README.md) | 🟢 **ĐÃ CÓ** | Đọc để nắm quy tắc điều hành tối cao của dự án |
| **Bắt buộc** | [`05_Development/Pharma_Flow-main/`](file:///E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/) | 🟢 **ĐÃ CÓ** | Nguồn chân lý thực tế về mã nguồn và CSDL |
| **Bắt buộc** | [`07_Document - References/...`](file:///E:/FA26_ISP392_IS2005_G3/07_Document%20-%20References/) | 🟢 **ĐÃ CÓ** | Tài liệu tham khảo nghiệp vụ bổ trợ |
| *Bổ sung* | `00_police/PROJECT_RULES.md` | 🔴 **MISSING** | **Không giả định đã có.** Tham chiếu tạm tại `01_README.md` |
| *Bổ sung* | `00_police/DOCUMENT_RULES.md` | 🔴 **MISSING** | **Không giả định đã có.** Tuân thủ chuẩn GitHub Markdown |
| *Bổ sung* | `00_police/CHANGE_MANAGEMENT.md` | 🔴 **MISSING** | **Không giả định đã có.** Tuân thủ Mục 11 của tài liệu này |
| *Bổ sung* | `02_Requirement/BUSINESS_REQUIREMENTS.md` | 🔴 **MISSING** | Tham chiếu tại `ISP392_IS2005_G3_PharmaFlow_BusinessRules.md` |
| *Bổ sung* | `02_Requirement/ROLES_PERMISSIONS.md` | 🔴 **MISSING** | Tham chiếu tại `01_Project_Overview.md` (Mục 3 & 4) |
| *Bổ sung* | `04_Implement/TECH_STACK.md` | 🔴 **MISSING** | Tham chiếu tại `Pharma_Flow-main/rule.md` (§4) |
| *Bổ sung* | `04_Implement/PROJECT_STRUCTURE.md` | 🔴 **MISSING** | Tham chiếu cấu trúc thư mục thực tế trong `Pharma_Flow-main` |
| *Bổ sung* | `05_Development/README.md` | 🔴 **MISSING** | Tham chiếu file `Pharma_Flow-main/README.md` hiện hữu |

> [!IMPORTANT]
> Đối với các file được ghi nhận là **MISSING**, AI tuyệt đối **KHÔNG ĐƯỢC TỰ TẠO NỘI DUNG GIẢ ĐỊNH** rồi coi đó là tài liệu đã phê duyệt. AI phải lấy thông tin từ các nguồn đã xác minh (`00_police/01_README.md`, `01_Planning/`, `05_Development/Pharma_Flow-main/rule.md`, `db_vi_full.sql`).

### 3.2. Thứ tự Đọc Bắt buộc theo Ngữ cảnh Công việc

```
┌────────────────────────────────────────────────────────────────────────┐
│                   MA TRẬN THỨ TỰ ĐỌC TÀI LIỆU DÀNH CHO AI              │
├──────────────────────────┬─────────────────────────────────────────────┤
│ 1. Khởi động Phiên mới   │ ① 00_police/01_README.md                    │
│    (Session Onboarding)  │ ② 00_police/02_AI_INSTRUCTIONS.md (File này)│
│                          │ ③ 01_Planning/01_Project_Overview.md        │
│                          │ ④ 01_Planning/02_PROJECT_SCOPE.md           │
│                          │ ⑤ 05_Development/Pharma_Flow-main/rule.md   │
├──────────────────────────┼─────────────────────────────────────────────┤
│ 2. Lập trình / Sửa Bug   │ ① Đọc kỹ Prompt / Yêu cầu cụ thể của User   │
│    (Implementation/Fix)  │ ② Tra cứu rule.md (Coding Rules)            │
│                          │ ③ Mở db_vi_full.sql (Kiểm tra Schema & Enum)│
│                          │ ④ Đọc Servlet, DAO, JSP hiện hữu liên quan  │
│                          │ ⑤ Thực hiện sửa đổi tối thiểu               │
├──────────────────────────┼─────────────────────────────────────────────┤
│ 3. Phân tích & Tài liệu  │ ① 01_Planning/02_PROJECT_SCOPE.md           │
│    (Analysis & Docs)     │ ② 02_Requirement/PharmaFlow_Complete_Guide.. │
│                          │ ③ 02_Requirement/7mainflow/                 │
│                          │ ④ 03_Design/pharma.drawio                   │
└──────────────────────────┴─────────────────────────────────────────────┘
```

---

## 4. SOURCE OF TRUTH & CONFLICT RESOLUTION (NGUỒN CHÂN LÝ & XỬ LÝ XUNG ĐỘT)

### 4.1. Thang bậc Ưu tiên 7 Cấp

Khi xuất hiện thông tin mâu thuẫn giữa các tài liệu, AI phải áp dụng nghiêm ngặt thang bậc ưu tiên:

$$\text{Level 1} > \text{Level 2} > \text{Level 3} > \text{Level 4} > \text{Level 5} > \text{Level 6} > \text{Level 7}$$

```
┌────────────────────────────────────────────────────────────────────────┐
│ LEVEL 1: Chỉ dẫn rõ ràng, trực tiếp của Người dùng trong Task hiện tại │
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 2: Bộ Chính sách Quản trị Dự án (Thư mục 00_police/)             │
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 3: Tài liệu Kế hoạch Phạm vi & Quy tắc Code (02_PROJECT_SCOPE.md │
│          và 05_Development/Pharma_Flow-main/rule.md)                   │
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 4: Đặc tả Yêu cầu Nghiệp vụ đã duyệt (Complete_Guide & 7mainflow)│
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 5: Cơ sở Dữ liệu Thực tế (db_vi_full.sql)                       │
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 6: Mã nguồn Đang Chạy Thực tế (src/java/ và web/)                │
├────────────────────────────────────────────────────────────────────────┤
│ LEVEL 7: Tài liệu Tham khảo Bên ngoài / Bản nháp (07_Document - ...)   │
└────────────────────────────────────────────────────────────────────────┘
```

### 4.2. Nguyên tắc "Không Suy đoán Ngầm" (No Silent Guessing Protocol)
* Nếu có mâu thuẫn giữa hai tài liệu cùng cấp độ (ví dụ: tên trạng thái đơn hàng khác nhau giữa tài liệu UCS và Complete Guide), **AI KHÔNG ĐƯỢC tự ý chọn một bên**.
* **Hành động bắt buộc:** AI phải dừng lại, chỉ rõ điểm mâu thuẫn, trích dẫn tài liệu và đề xuất phương án, yêu cầu User xác nhận trước khi tiếp tục.

---

## 5. TASK EXECUTION WORKFLOW (QUY TRÌNH THỰC THI TASK 5 BƯỚC)

### 5.1. Phân định Hành động Tự động vs Hành động Cần Phê duyệt

```
┌────────────────────────────────────────────────────────────────────────┐
│ A. HÀNH ĐỘNG ĐƯỢC PHÉP TỰ ĐỘNG THỰC HIỆN                               │
├────────────────────────────────────────────────────────────────────────┤
│ • Đọc, xem nội dung các file trong workspace (view_file, list_dir).    │
│ • Tìm kiếm code, văn bản qua ripgrep (grep_search).                    │
│ • Tạo mới hoặc cập nhật các file tài liệu Markdown trong 00_police,   │
│   01_Planning, 02_Requirement theo yêu cầu của User.                   │
│ • Sửa đổi code Java, JSP, CSS, JS theo đúng phạm vi task giao.         │
│ • Chạy lệnh kiểm tra cú pháp, build thử nghiệm không phá hủy dữ liệu.  │
├────────────────────────────────────────────────────────────────────────┤
│ B. HÀNH ĐỘNG BẮT BUỘC PHẢI DỪNG LẠI & XIN PHÊ DUYỆT CỦA USER           │
├────────────────────────────────────────────────────────────────────────┤
│ • Bất kỳ câu lệnh SQL phá hủy dữ liệu: DROP TABLE, TRUNCATE, DELETE.   │
│ • Chỉnh sửa cấu trúc bảng (ALTER TABLE, đổi tên cột, xóa khóa ngoại).  │
│ • Xóa file mã nguồn, file cấu hình hoặc ghi đè file có nội dung lớn.  │
│ • Thay đổi phạm vi nghiệp vụ (đổi một tính năng Out-of-Scope thành In) │
│ • Đưa thêm bất kỳ thư viện JAR / dependency bên ngoài vào thư mục lib. │
│ • Quyết định xử lý khi phát hiện xung đột tài liệu cấp độ cao.         │
└────────────────────────────────────────────────────────────────────────┘
```

### 5.2. Luồng Thực thi Chuẩn mực từ Tiếp nhận đến Đóng Task

```
  ┌──────────────────┐
  │ BƯỚC 1: TIẾP NHẬN│ Nắm rõ mục tiêu, phạm vi và tiêu chí hoàn thành của Task.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Đọc rule.md, db_vi_full.sql và các file code/view
  │ BƯỚC 2: TRA CỨU  │ liên quan TRƯỚC KHI viết bất kỳ dòng mã nào.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Viết code tối thiểu, xử lý lỗi ngoại lệ, bọc giao
  │ BƯỚC 3: THỰC THI │ dịch ACID, tuân thủ PRG và EL/JSTL thuần.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Kiểm tra cú pháp, rà soát compile error, bảo đảm
  │ BƯỚC 4: XÁC THỰC │ không làm thụt lùi (No regression) các module khác.
  └────────┬─────────┘
           ▼
  ┌──────────────────┐ Báo cáo chi tiết file thay đổi, lý do, kết quả xác thực
  │ BƯỚC 5: BÁO CÁO  │ và ghi chú tồn đọng theo đúng Mẫu Báo cáo Chuẩn mực.
  └──────────────────┘
```

---

## 6. REQUIREMENT ANALYSIS RULES (QUY TẮC PHÂN TÍCH YÊU CẦU DƯỢC HỌC)

1. **Không Phát minh Nghiệp vụ (No Hallucinated Requirements):**
   - Chỉ hiện thực hóa những yêu cầu đã được định nghĩa trong UCS v1.1, Complete Guide và 7 luồng SWL.
   - Không tự nghĩ ra các quy tắc tính giá, chiết khấu, chương trình khuyến mại nếu tài liệu không quy định.
2. **Quy tắc Kiểm soát Thuốc Kê đơn (Rx Mandatory Rule):**
   - Mặt hàng có cờ `product_type = 'THUOC_KE_DON'` là đối tượng chịu sự điều chỉnh của Pháp luật Dược:
     - **Trên Online Storefront:** Cấm tuyệt đối chức năng "Thêm vào giỏ" và thanh toán trực tuyến.
     - **Tại quầy POS:** Bắt buộc phải có thông tin bác sĩ kê đơn, cơ sở khám bệnh, chẩn đoán trước khi hoàn tất hóa đơn (UC28).
3. **Quy tắc Nghiêm cấm Khuyến mại Thuốc Rx:**
   - Không áp dụng chiết khấu, voucher giảm giá hay tích điểm đổi quà đối với các thuốc điều trị kê đơn theo quy định của Bộ Y Tế.
4. **Quy tắc Hạn dùng Khi Nhập kho (Acceptable Expiry on Receipt):**
   - Không cho phép nhập các lô thuốc có hạn sử dụng dưới 6 tháng (trừ trường hợp đặc biệt có phê duyệt của Chủ nhà thuốc).

---

## 7. CODING & IMPLEMENTATION RULES (QUY CHUẨN LẬP TRÌNH & KỸ THUẬT CODE)

### 7.1. Cấu trúc Phân tầng Strict Model-2 MVC
Luồng dữ liệu trong PharmaFlow chỉ được phép di chuyển theo một chiều duy nhất:

$$\text{JSP (Browser)} \longrightarrow \text{Servlet Controller} \longrightarrow \text{Custom DAO} \longrightarrow \text{DBContext (JDBC)} \longrightarrow \text{MySQL}$$

- **View (JSP):** Chỉ làm nhiệm vụ hiển thị dữ liệu và gửi form. Không chứa logic nghiệp vụ, không kết nối DB.
- **Controller (Servlet):** Tiếp nhận request, xác thực quyền (RBAC), kiểm tra tính hợp lệ dữ liệu đầu vào (Validation), gọi DAO và điều hướng hiển thị.
- **DAO (Data Access Object):** Đóng gói toàn bộ câu lệnh SQL, quản lý kết nối JDBC và Transaction.
- **Model:** Các Java Bean thuần túy (POJO) chứa dữ liệu, tương ứng 1-1 với cấu trúc bảng CSDL.

### 7.2. Quy tắc Servlet Controller & Mẫu PRG
- Mọi Servlet phải kế thừa `HttpServlet` và định tuyến bằng annotation `@WebServlet(name = "...", urlPatterns = {"..."})`.
- **Áp dụng Mẫu PRG (Post-Redirect-Get):** Sau khi thực hiện thao tác POST thành công (thêm sản phẩm, thanh toán POS, tạo đơn PO), Servlet **BẮT BUỘC** phải dùng `response.sendRedirect(...)` để ngăn chặn việc người dùng F5 nộp trùng dữ liệu. Chỉ dùng `request.getRequestDispatcher(...).forward(...)` khi hiển thị trang GET hoặc khi có lỗi validation cần hiển thị lại form.
- **Không Tin tưởng Dữ liệu Trình duyệt gửi lên:** Tuyệt đối không lấy giá tiền (`price`), số lượng tồn kho (`stock`), vai trò (`role`) hay trạng thái thanh toán từ form submit của client. Mọi thông tin nhạy cảm phải được truy vấn lại từ CSDL hoặc lấy từ Session đã xác thực.

### 7.3. Quy tắc View JSP/JSTL (Cấm Scriptlet)
- **Nghiêm cấm 100% việc viết Scriptlet:** Tuyệt đối không dùng `<% ... %>`, `<%= ... %>`, `<%! ... %>`. Mọi logic hiển thị phải sử dụng thẻ JSTL (`<c:if>`, `<c:forEach>`, `<c:choose>`) và Expression Language (`${...}`).
- Mọi trang JSP quản trị và nghiệp vụ phải đặt trong `web/WEB-INF/views/` để ngăn chặn việc người dùng truy cập trực tiếp file JSP qua URL mà không qua Controller.
- Văn bản hiển thị trên giao diện phải là tiếng Việt chuẩn mực, giao diện thân thiện, có thông báo phản hồi rõ ràng (Alert success/error).

### 7.4. Quy tắc Tầng Dữ liệu Custom DAO (JDBC)
- Mọi class DAO bắt buộc phải kế thừa lớp cơ sở `DBContext`.
- **100% Truy vấn dùng `PreparedStatement`:** Nghiêm cấm tuyệt đối việc cộng chuỗi trong SQL (`"SELECT * FROM users WHERE username = '" + user + "'"`). Bắt buộc dùng tham số dấu chấm hỏi `?` để triệt tiêu lỗ hổng SQL Injection.
- Luôn đóng tài nguyên (Close Connection, Statement, ResultSet) trong khối `finally` hoặc sử dụng cú pháp `try-with-resources`.
- Không sử dụng `java.util.Date` trong entity; bắt buộc sử dụng `java.sql.Date` hoặc `java.sql.Timestamp`.

---

## 8. DATABASE & DATA SAFETY RULES (QUY TẮC CSDL & AN TOÀN DỮ LIỆU)

### 8.1. Toàn vẹn Giao dịch ACID & Khóa Chống Bán âm (Locking)
Mọi thao tác nghiệp vụ ghi nhiều bảng (Multi-write operations) **BẮT BUỘC** phải được bọc trong một JDBC Transaction duy nhất:

```java
Connection conn = null;
try {
    conn = getConnection();
    conn.setAutoCommit(false); // Bắt đầu Transaction

    // Thao tác 1: Khóa và kiểm tra tồn kho bằng SELECT ... FOR UPDATE
    // Thao tác 2: Trừ số lượng tồn kho theo thuật toán FEFO
    // Thao tác 3: Ghi nhận hóa đơn bán hàng (sale_transactions & sale_items)
    // Thao tác 4: Ghi nhật ký biến động kho (inventory_movements)

    conn.commit(); // Thành công -> Xác nhận Transaction
} catch (Exception e) {
    if (conn != null) conn.rollback(); // Có lỗi -> Hoàn tác toàn bộ
    throw e;
} finally {
    if (conn != null) conn.close();
}
```

* **Khóa Dòng Chống Race Condition:** Khi bán hàng POS hoặc giữ kho Online, bắt buộc dùng `SELECT quantity, reserved_quantity FROM inventory_batches WHERE id = ? FOR UPDATE` để ngăn chặn hai giao dịch đồng thời bán cùng một hộp thuốc dẫn đến tồn kho âm.
* **Quy tắc Tồn kho Không Âm (Non-Negative Stock):** Không một giao dịch nào được phép thực thi thành công nếu làm `available_quantity < 0` hoặc `on_hand_quantity < 0`.

### 8.2. Cấm Xóa Cứng (Soft-Delete & Audit Trail)
- **Nghiêm cấm lệnh `DELETE` vật lý** đối với các bảng nghiệp vụ cốt lõi: `products`, `categories`, `suppliers`, `inventory_batches`, `sale_transactions`, `online_orders`.
- Xóa bỏ một thực thể phải được chuyển hóa thành cập nhật trạng thái (Soft-Delete): cập nhật `status = 'INACTIVE'`, `is_active = FALSE` hoặc `is_deleted = TRUE`.
- Mọi biến động số lượng tồn kho (nhập, xuất, hủy, giữ kho, nhả kho) đều phải ghi vết vào bảng nhật ký kiểm toán `inventory_movements`.

---

## 9. SECURITY & PERMISSION RULES (QUY TẮC BẢO MẬT & PHÂN QUYỀN RBAC)

1. **Phân quyền Đa tầng theo Vai trò (Strict RBAC):**
   - `CHU_QUAN_QUAN_TRI`: Toàn quyền hệ thống, quản lý nhân viên, phê duyệt PO, xem báo cáo doanh thu tài chính.
   - `NHAN_VIEN`: Bán hàng tại quầy POS, đóng gói đơn online, kiểm tra tồn kho, nhận cảnh báo. Không được xem giá vốn, không xem báo cáo tài chính.
   - `NHAN_VIEN_GIAO_HANG`: Chỉ xem đơn được phân công, nhận đơn, cập nhật kết quả giao hàng.
   - `KHACH_HANG`: Chỉ xem thông tin cá nhân, giỏ hàng, đặt hàng và theo dõi đơn của chính mình.
2. **Kiểm soát Quyền tại Backend (Authoritative Authorization):**
   - Việc ẩn/hiện nút bấm trên giao diện JSP chỉ mang tính trải nghiệm (UX).
   - Tầng Servlet Controller bắt buộc phải kiểm tra đối tượng `User` trong Session và xác thực `role_id` trước khi thực thi nghiệp vụ. Nếu không có quyền, lập tức trả về lỗi HTTP 403 Forbidden hoặc chuyển hướng về trang đăng nhập.
3. **Mã hóa Mật khẩu & Bảo vệ Bí mật (No Hardcoded Secrets):**
   - Mật khẩu người dùng bắt buộc phải được băm an toàn (hashing SHA-256 kèm salt).
   - Tuyệt đối không nhúng mật khẩu CSDL, API key VNPAY hay khóa bảo mật trực tiếp vào code công khai.

---

## 10. TESTING & VALIDATION RULES (QUY TẮC KIỂM THỬ & XÁC THỰC AI)

> [!CAUTION]
> **QUY TẮC VÀNG VỀ XÁC THỰC CỦA AI (AI GOLDEN RULE):**  
> **"Never claim tests passed unless actually executed."**  
> (Tuyệt đối không bao giờ báo cáo là code chạy đúng, build thành công hoặc test đã vượt qua nếu AI chưa thực sự chạy lệnh kiểm thử trong môi trường thực tế).

1. **Tiêu chuẩn Hoàn thành (Definition of Done - DoD):**
   Một tính năng chỉ được xem là hoàn thành khi đáp ứng đủ 4 tiêu chí:
   - ✅ Mã nguồn Java biên dịch không có lỗi (`compile error = 0`).
   - ✅ Giao diện JSP hiển thị đúng, không vỡ layout, không có lỗi runtime 500.
   - ✅ Giao dịch ghi đúng và đủ dữ liệu vào các bảng MySQL liên quan, đảm bảo tính toán tiền tệ và tồn kho chính xác.
   - ✅ Đã kiểm thử luồng chính (Happy Path) và các trường hợp lỗi ngoại lệ (Edge Cases: hết hàng, hủy đơn, nhập sai dữ liệu).
2. **Không Tự Ý Bỏ qua Lỗi Kiểm thử:** Khi chạy lệnh test hoặc build phát sinh lỗi, AI phải phân tích nguyên nhân gốc rễ và sửa chữa triệt để, không dùng mẹo ẩn lỗi (không dùng `catch(Exception e) {}` rỗng).

---

## 11. CHANGE MANAGEMENT PROTOCOL (QUY TRÌNH QUẢN LÝ THAY ĐỔI & CHỐNG THỤT LÙI)

Nhằm đảm bảo dự án tiến triển bền vững, mọi thay đổi phải tuân thủ giao thức:

1. **Đánh giá Tác động Trước khi Sửa (Pre-Change Impact Analysis):**
   - Trả lời 3 câu hỏi: Sửa đổi này ảnh hưởng đến những file nào? Có thay đổi cấu trúc bảng CSDL không? Có làm thay đổi logic của 7 luồng SWL đang chạy không?
2. **Sửa đổi Tối thiểu Có Định hướng (Minimal Coherent Edits):**
   - Chỉ thay đổi những dòng code trực tiếp giải quyết vấn đề. Không tự ý format lại toàn bộ file, không sửa code của các hàm không liên quan.
3. **Bảo tồn Chức năng Hoàn thành (Zero Regression):**
   - Nếu việc thêm tính năng mới làm lỗi tính năng cũ, AI phải ưu tiên khôi phục tính năng cũ trước khi tiếp tục.

---

## 12. TASK COMPLETION & REPORTING FORMAT (QUY CHUẨN BÁO CÁO & CHECKLIST)

### 12.1. Pre-Task Checklist (Kiểm tra Trước khi Thực hiện)
Trước khi bắt tay vào chỉnh sửa hoặc viết mã, AI phải tự kiểm tra:
- [ ] Đã đọc kỹ chỉ dẫn cụ thể của User trong prompt hiện tại chưa?
- [ ] Đã đọc file `rule.md` và kiểm tra cấu trúc bảng trong `db_vi_full.sql` chưa?
- [ ] Tính năng này thuộc phạm vi In-Scope hay Out-of-Scope trong `01_Planning/02_PROJECT_SCOPE.md`?
- [ ] Đã đọc nội dung của Controller, DAO, JSP hiện có để kế thừa phong cách code chưa?
- [ ] Task này có đòi hỏi quyền phê duyệt đặc biệt (xóa dữ liệu, đổi cấu trúc DB) không?

### 12.2. Post-Task Checklist (Kiểm tra Sau khi Hoàn thành)
Sau khi hoàn thành công việc, trước khi bàn giao cho User:
- [ ] Code có biên dịch thành công không? Có import thừa package `javax.*` nào không?
- [ ] Đã áp dụng `PreparedStatement` cho toàn bộ câu truy vấn mới chưa?
- [ ] Thao tác ghi nhiều bảng đã được bọc trong Transaction (`setAutoCommit(false)`) chưa?
- [ ] JSP có tuân thủ tuyệt đối quy tắc KHÔNG Scriptlet không?
- [ ] Đã bảo toàn hoạt động của 7 luồng SWL chính chưa?
- [ ] Có đưa bất kỳ mật khẩu hoặc thông tin bí mật nào vào mã nguồn không?

### 12.3. Mẫu Báo cáo Chuẩn mực (Standard Task Report Template)

Khi hoàn thành task, AI **BẮT BUỘC** phải báo cáo kết quả theo cấu trúc chuẩn sau:

```markdown
### 1. TỔNG QUAN KẾT QUẢ THỰC HIỆN
- **Nhiệm vụ được giao:** [Tóm tắt 1 câu yêu cầu của User]
- **Trạng thái thực hiện:** [Hoàn thành 100% / Hoàn thành Một phần / Cần chờ phê duyệt]
- **Phạm vi tác động:** [Module liên quan, ví dụ: MOD-POS, MOD-INV]

### 2. DANH SÁCH FILE THAY ĐỔI & TẠO MỚI
- `[file_path]`: [Tạo mới / Sửa đổi] — [Mô tả ngắn gọn nội dung thay đổi]

### 3. CƠ CHẾ KỸ THUẬT & NGHIỆP VỤ ĐÃ ÁP DỤNG
- **Kiến trúc & Coding:** [Mô tả Servlet, DAO, Transaction, PRG pattern...]
- **CSDL & Tồn kho:** [Bảng dữ liệu tương tác, cơ chế FEFO / Khóa dòng...]
- **Bảo mật & Phân quyền:** [Xác thực vai trò RBAC, Validation dữ liệu...]

### 4. KẾT QUẢ KIỂM THỬ & XÁC MINH THỰC TẾ
- [Ghi nhận trung thực kết quả chạy lệnh build, kiểm tra syntax, test luồng...]
- *(Lưu ý: Không tự nhận pass nếu chưa thực thi).*

### 5. CÁC ĐIỂM CẦN LƯU Ý & TỒN ĐỌNG (NẾU CÓ)
- [Ghi chú các hạn chế kỹ thuật hoặc các bước tiếp theo cần User thực hiện].
```

---

> **LỜI KẾT DÀNH CHO CÁC TÁC NHÂN AI:**  
> Hệ thống PharmaFlow được xây dựng với mục tiêu cao nhất là **Sự Chính xác, Ổn định và Tuân thủ Nghiệp vụ Dược học**. Mọi hành động của AI phải lấy sự an toàn của dữ liệu và trải nghiệm thực tế của người dùng làm trọng tâm.
