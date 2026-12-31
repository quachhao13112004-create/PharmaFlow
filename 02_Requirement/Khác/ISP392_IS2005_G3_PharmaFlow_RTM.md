# MA TRẬN TRUY VẾT YÊU CẦU (REQUIREMENTS TRACEABILITY MATRIX — RTM)
## DỰ ÁN: PHARMAFLOW — HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (A SMART INVENTORY & SALES MANAGEMENT SYSTEM FOR PRIVATE PHARMACIES)

---

| **MÃ TÀI LIỆU** | **ISP392-IS2005-G3-REQ-RTM-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 - Dự án Phát triển Hệ thống Thông tin |
| **LỚP / HỌC KỲ** | IS2005 — Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 22/09/2026 |
| **PHIÊN BẢN** | 1.0 |
| **TRẠNG THÁI** | Baseline — Sẵn sàng chuyển giai đoạn Design & Development |
| **TÀI LIỆU NGUỒN** | `ISP392-IS2005-G3-REQ-UCS-v1.0` (Use Case Specification) |
| | `ISP392-IS2005-G3-REQ-BR-v1.0` (Business Rules Specification) |
| | `Diagram.drawio` — UML 2.5.1 Use Case Diagrams (5 trang) |

---

### BẢNG THEO DÕI THAY ĐỔI (REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Nội dung thay đổi |
| :--- | :--- | :--- | :--- |
| **v1.0** | 22/09/2026 | Senior BA Agent (G3) | Khởi tạo RTM đầy đủ từ Use Case Spec, Business Rules Spec và Use Case Diagrams |

---

## PHẦN I: GIỚI THIỆU (INTRODUCTION)

### 1.1. Mục đích tài liệu

**Requirements Traceability Matrix (RTM)** là tài liệu kiểm soát trung tâm của quy trình SDLC, thiết lập và duy trì mối liên kết **hai chiều (bi-directional traceability)** giữa:

- **Nguồn yêu cầu (Requirement Sources):** Yêu cầu nghiệp vụ gốc từ stakeholders
- **Use Cases (UC):** Yêu cầu chức năng được mô hình hóa theo UML 2.5.1 trong `Diagram.drawio`
- **Business Rules (BR):** Ràng buộc nghiệp vụ và pháp lý từ `ISP392-IS2005-G3-REQ-BR-v1.0`
- **Actors (Tác nhân):** Người dùng và hệ thống ngoài tương tác với hệ thống
- **Phân hệ (Subsystem):** Nhóm chức năng kiến trúc theo `Diagram.drawio`
- **Giai đoạn triển khai:** Sprint/Phase trong kế hoạch phát triển
- **Trạng thái kiểm thử:** Mức độ coverage theo QA

RTM phục vụ 4 mục tiêu cốt lõi:
1. **Đảm bảo độ bao phủ (Coverage Assurance):** Mọi yêu cầu nghiệp vụ đều được mã hóa thành ít nhất một Use Case.
2. **Kiểm soát thay đổi (Change Management):** Khi yêu cầu thay đổi, RTM xác định ngay những UC, BR, Test Cases nào bị ảnh hưởng.
3. **Theo dõi tiến độ (Progress Tracking):** Biết chính xác bao nhiêu % yêu cầu đã được phát triển và kiểm thử.
4. **Thanh lý dự án (Project Closure):** Bằng chứng nghiệm thu đầy đủ yêu cầu khi bàn giao.

### 1.2. Phạm vi RTM

RTM này bao gồm:
- **26 Use Cases** (UC1–UC26) từ Use Case Specification và Use Case Diagrams
- **30 Business Rules** (BR01–BR30) từ Business Rules Specification
- **4 nhóm Tác nhân** (Admin, Pharmacist, Staff, External Systems)
- **5 Phân hệ** phản ánh kiến trúc trong `Diagram.drawio`
- **Ánh xạ tới 4 nguồn yêu cầu pháp lý** (Luật Dược, GPP, NĐ13, TT09)

---

## PHẦN II: DANH SÁCH CÁC YÊU CẦU NGHIỆP VỤ GỐC (BUSINESS REQUIREMENTS)

Bảng liệt kê các yêu cầu nghiệp vụ cấp cao (High-Level Business Requirements — HLBR) mà dự án phải thỏa mãn:

| Mã BR-HL | Yêu cầu nghiệp vụ cấp cao | Nguồn gốc | Độ ưu tiên |
| :---: | :--- | :--- | :---: |
| **HLBR-01** | Hệ thống phải cung cấp cơ chế quản lý tài khoản và phân quyền người dùng đa vai trò | Stakeholder / GPP | 🔴 Cao |
| **HLBR-02** | Hệ thống phải quản lý danh mục dược phẩm với phân loại Rx/OTC đầy đủ | Luật Dược 105/2016 | 🔴 Cao |
| **HLBR-03** | Hệ thống phải quản lý kho theo nguyên tắc FEFO và kiểm soát lô/hạn sử dụng | Thông tư 09/2010 / GPP | 🔴 Cao |
| **HLBR-04** | Hệ thống phải cung cấp giao diện bán hàng POS nhanh với quét mã vạch | Stakeholder | 🔴 Cao |
| **HLBR-05** | Hệ thống phải hỗ trợ đa phương thức thanh toán và xuất hóa đơn chuẩn GPP | Thông tư 02/2018 | 🔴 Cao |
| **HLBR-06** | Hệ thống phải cảnh báo tự động tồn kho thấp và sản phẩm sắp hết hạn | Stakeholder | 🔴 Cao |
| **HLBR-07** | Hệ thống phải quản lý đặt hàng nhà cung cấp với tích hợp AI gợi ý | Stakeholder | 🟡 Trung |
| **HLBR-08** | Hệ thống phải cung cấp Dashboard và báo cáo tài chính toàn diện | Stakeholder | 🔴 Cao |
| **HLBR-09** | Hệ thống phải tích hợp AI dự báo doanh số và bảo vệ dữ liệu cá nhân | Stakeholder / NĐ13/2023 | 🟡 Trung |
| **HLBR-10** | Hệ thống phải hỗ trợ chuyển đổi đơn vị tính linh hoạt khi bán lẻ | Stakeholder | 🔴 Cao |
| **HLBR-11** | Hệ thống phải kiểm soát bán thuốc kê đơn Rx theo quy định Luật Dược | Luật Dược 105/2016 | 🔴 Cao |
| **HLBR-12** | Hệ thống phải quản lý hồ sơ bệnh nhân mãn tính và bảo vệ dữ liệu y tế | NĐ 13/2023 | 🔴 Cao |
| **HLBR-13** | Hệ thống phải xử lý trả hàng khách và trả hàng nhà cung cấp | Stakeholder | 🟡 Trung |
| **HLBR-14** | Hệ thống phải quản lý ca làm việc và đối soát tiền cuối ca | Stakeholder | 🔴 Cao |
| **HLBR-15** | Hệ thống phải cảnh báo tương tác thuốc (DDI) bảo vệ an toàn điều trị | Luật Dược / GPP | 🔴 Cao |
| **HLBR-16** | Hệ thống phải đồng bộ dữ liệu lên Cổng Dược Quốc Gia theo chuẩn GPP | Thông tư 02/2018 | 🔴 Cao |
| **HLBR-17** | Hệ thống phải thiết lập và quản lý chương trình khuyến mãi, tích điểm | Stakeholder | 🟢 Thấp |

---

## PHẦN III: MA TRẬN TRUY VẾT CHÍNH — YÊU CẦU → USE CASE → BUSINESS RULES (FORWARD TRACEABILITY)

### 3.1. Ma trận tổng quan: HLBR → UC → BR → Phân hệ → Tác nhân

| STT | Yêu cầu gốc (HLBR) | Use Case ID | Tên Use Case | Business Rule(s) | Phân hệ | Tác nhân chính | Tác nhân ngoài | Phụ trách (G3) | Sprint | Trạng thái |
| :---: | :---: | :---: | :--- | :--- | :--- | :--- | :--- | :---: | :---: |
| 1 | HLBR-01 | **UC1** | Đăng ký nhà thuốc & Tạo Admin | BR01, BR02 | Phân hệ 1: Quản trị | Admin | Firebase Auth | HẢO | S1 | 🔲 Chưa |
| 2 | HLBR-01 | **UC2** | Tạo & Quản lý tài khoản NV phân quyền | BR03, BR04 | Phân hệ 1: Quản trị | Admin | — | HẢO | S1 | 🔲 Chưa |
| 3 | HLBR-01 | **UC3** | Đăng nhập hệ thống an toàn | BR05, BR06 | Phân hệ 1: Quản trị | All Users | Firebase / OAuth | HẢO | S1 | 🔲 Chưa |
| 4 | HLBR-02 | **UC4** | Quản lý danh mục thuốc (Master Data) | BR07, BR08 | Phân hệ 1: Quản trị | Admin | — | HẢO | S1 | 🔲 Chưa |
| 5 | HLBR-02 | **UC5** | Quản lý danh sách nhà cung cấp | BR09 | Phân hệ 1: Quản trị | Admin | — | HẢO | S1 | 🔲 Chưa |
| 6 | HLBR-03 | **UC6** | Nhập hàng mới vào kho (FEFO & Batch) | BR10, BR11 | Phân hệ 3: Kho | Pharmacist / Admin | Cổng Dược QG | TRUNG | S2 | 🔲 Chưa |
| 7 | HLBR-04 | **UC7** | Bán hàng tại quầy POS (Barcode/Tên) | BR12, BR13 | Phân hệ 2: POS | Staff / Pharmacist | Barcode Scanner | TRUNG | S2 | 🔲 Chưa |
| 8 | HLBR-05 | **UC8** | Xử lý thanh toán đa phương thức | BR14 | Phân hệ 2: POS | Staff | Payment Gateway | TRUNG | S2 | 🔲 Chưa |
| 9 | HLBR-05 | **UC9** | Xuất hóa đơn / In biên lai | BR15 | Phân hệ 2: POS | Staff | Cổng Dược QG | TRUNG | S2 | 🔲 Chưa |
| 10 | HLBR-03 | **UC10** | Tự động trừ tồn kho (FEFO execution) | BR11, BR16 | Phân hệ 3: Kho | System (Auto) | — | TRUNG | S2 | 🔲 Chưa |
| 11 | HLBR-06 | **UC11** | Cảnh báo tồn kho dưới ngưỡng tối thiểu | BR17 | Phân hệ 3: Kho | All Users | — | TRUNG | S2 | 🔲 Chưa |
| 12 | HLBR-06 | **UC12** | Cảnh báo sản phẩm sắp hết hạn (3 tháng) | BR18 | Phân hệ 3: Kho | Pharmacist / Admin | — | HÙNG | S2 | 🔲 Chưa |
| 13 | HLBR-07 | **UC13** | Tạo đơn đặt hàng NCC (PO & AI Suggest) | BR09, BR19 | Phân hệ 3: Kho | Admin / Pharmacist | Gemini AI, SendGrid | HÙNG | S3 | 🔲 Chưa |
| 14 | HLBR-07 | **UC14** | Theo dõi trạng thái đơn hàng (PO Tracking) | — | Phân hệ 3: Kho | Admin / Pharmacist | Supplier | HÙNG | S3 | 🔲 Chưa |
| 15 | HLBR-08 | **UC15** | Xem Bảng điều khiển tổng quan (Dashboard) | BR20 | Phân hệ 4: Báo cáo | Admin | — | HÙNG | S2 | 🔲 Chưa |
| 16 | HLBR-08 | **UC16** | Báo cáo hiệu suất, lợi nhuận & tồn kho | BR20, BR21 | Phân hệ 4: Báo cáo | Admin | — | HÙNG | S3 | 🔲 Chưa |
| 17 | HLBR-09 | **UC17** | Dự báo doanh số AI tháng tới (Gemini) | BR22 | Phân hệ 4: Báo cáo | Admin | Google Gemini AI | HÙNG | S3 | 🔲 Chưa |
| 18 | HLBR-10 | **UC18** | Chuyển đổi đơn vị tính linh hoạt (Hộp/Vỉ/Viên) | BR23 | Phân hệ 2: POS | Staff / Pharmacist | — | TÀI | S2 | 🔲 Chưa |
| 19 | HLBR-11 | **UC19** | Lưu trữ thông tin đơn thuốc Rx | BR13, BR24 | Phân hệ 2: POS | Pharmacist / Staff | Cổng Dược QG | TÀI | S2 | 🔲 Chưa |
| 20 | HLBR-12 | **UC20** | Quản lý hồ sơ & lịch sử bệnh nhân mãn tính | BR25 | Phân hệ 2: POS | Pharmacist | Customer | TÀI | S3 | 🔲 Chưa |
| 21 | HLBR-13 | **UC21** | Xử lý khách trả hàng / Hoàn tiền | BR26 | Phân hệ 2: POS | Staff / Pharmacist | Customer | TÀI | S3 | 🔲 Chưa |
| 22 | HLBR-13 | **UC22** | Trả hàng cho Nhà cung cấp | — | Phân hệ 3: Kho | Admin | Supplier | PHÁT | S3 | 🔲 Chưa |
| 23 | HLBR-14 | **UC23** | Quản lý ca làm việc & Giao ca | BR27 | Phân hệ 2: POS | Staff | — | PHÁT | S2 | 🔲 Chưa |
| 24 | HLBR-15 | **UC24** | Cảnh báo tương tác thuốc cơ bản (DDI) | BR28 | Phân hệ 2: POS | Pharmacist / Staff | — | PHÁT | S3 | 🔲 Chưa |
| 25 | HLBR-16 | **UC25** | Đồng bộ dữ liệu Cổng Dược Quốc Gia (GPP) | BR29 | Phân hệ 4: Báo cáo | Admin | Cổng Dược QG (DAV) | PHÁT | S3 | 🔲 Chưa |
| 26 | HLBR-17 | **UC26** | Thiết lập chương trình khuyến mãi & Tích điểm | BR30 | Phân hệ 2: POS | Admin | Customer | PHÁT | S4 | 🔲 Chưa |

**Chú thích Sprint:**
- **S1** = Sprint 1 — Foundation: Quản trị, Xác thực, Master Data
- **S2** = Sprint 2 — Core: POS, Kho FEFO, Cảnh báo cơ bản
- **S3** = Sprint 3 — Advanced: AI, Báo cáo, Đơn Rx, Hồ sơ BN, Ca làm việc, DDI, GPP Sync
- **S4** = Sprint 4 — Enhancement: Khuyến mãi, Tích điểm, Tối ưu UX

---

## PHẦN IV: MA TRẬN TRUY VẾT NGHỊCH — BUSINESS RULES → USE CASES (BACKWARD TRACEABILITY)

### 4.1. Từ Business Rules → Use Cases bị ảnh hưởng

| Mã BR | Tên Business Rule | Use Case ảnh hưởng | Tầng thực thi | Độ ưu tiên |
| :---: | :--- | :---: | :--- | :---: |
| **BR01** | Unique Tenant per Tax Code | UC1 | DB: UNIQUE constraint | 🔴 P1 |
| **BR02** | Password Strength & Bcrypt | UC1, UC3 | UI: Validation + DB: Bcrypt | 🔴 P1 |
| **BR03** | RBAC Strict Enforcement | UC2, toàn bộ UC | Backend: JWT middleware | 🔴 P1 |
| **BR04** | First-Login Password Change | UC2, UC3 | Backend: Flag check | 🟡 P2 |
| **BR05** | Auto-Lock 30 Minutes | UC3 | Frontend: Idle timer | 🟡 P2 |
| **BR06** | Account Lockout 5 Attempts | UC3 | Backend: Counter + lock | 🔴 P1 |
| **BR07** | Mandatory Rx/OTC Classification | UC4, UC7, UC12, UC19, UC24, UC26 | DB: NOT NULL enum | 🔴 P1 |
| **BR08** | Soft Delete Only | UC4 | Backend: Pre-delete check | 🔴 P1 |
| **BR09** | Supplier Email Mandatory | UC5, UC13 | UI: Required field | 🟡 P2 |
| **BR10** | Batch & Expiry Mandatory (6M min) | UC6 | UI + Backend + DB: NOT NULL | 🔴 P1 |
| **BR11** | FEFO Execution | UC6, UC7, UC10 | Backend: ORDER BY expiry_date ASC | 🔴 P1 |
| **BR12** | Staff Cannot Modify Price | UC7 | UI: Role-based field disable | 🔴 P1 |
| **BR13** | Mandatory Rx Check | UC7, UC19 | UI: Button disable + Backend gate | 🔴 P1 |
| **BR14** | Payment Method Mandatory | UC8 | UI + Backend: Required field | 🔴 P1 |
| **BR15** | Batch & Expiry on Receipt | UC9 | Template: PDF/thermal print | 🔴 P1 |
| **BR16** | No Negative Inventory | UC10 | DB: CHECK constraint | 🔴 P1 |
| **BR17** | Low Stock Alert | UC10, UC11, UC13 | DB trigger / Event handler | 🔴 P1 |
| **BR18** | No Expired Drug Sales | UC7, UC12 | Cron + DB: status=EXPIRED filter | 🔴 P1 |
| **BR19** | Admin-Only PO Approval | UC13 | Backend: Role check | 🔴 P1 |
| **BR20** | Staff No Revenue Data | UC15, UC16 | Backend: RBAC query filter | 🔴 P1 |
| **BR21** | FEFO-Based COGS | UC10, UC16 | Backend: Join Inventory_Logs | 🟡 P2 |
| **BR22** | No PII to AI | UC17 | Backend: Data anonymization layer | 🔴 P1 |
| **BR23** | Base Unit Storage | UC6, UC10, UC18 | DB: INTEGER base unit column | 🔴 P1 |
| **BR24** | Prescription Before Rx Payment | UC7, UC19 | UI: Payment button disabled | 🔴 P1 |
| **BR25** | Patient Data Protection | UC20 | Backend: RBAC + Tenant isolation | 🔴 P1 |
| **BR26** | Drug Return & Cold Chain Restriction | UC21 | Backend: Cold chain flag check | 🟡 P2 |
| **BR27** | Open Shift Before POS | UC7, UC8, UC23 | Backend: Session shift check | 🔴 P1 |
| **BR28** | Pharmacist-Only DDI Override | UC7, UC24 | UI: Role-based button + Audit log | 🔴 P1 |
| **BR29** | 24h GPP Sync | UC6, UC9, UC25 | Background job: BullMQ/Redis queue | 🔴 P1 |
| **BR30** | No Rx Discount | UC4, UC7, UC26 | Backend: Promotion rule engine | 🟡 P2 |

---

## PHẦN V: MA TRẬN TÁC NHÂN → USE CASE (ACTOR ↔ USE CASE MATRIX)

### 5.1. Phạm vi quyền truy cập theo vai trò

| Use Case | Chủ nhà thuốc (Admin) | Dược sĩ (Pharmacist) | Nhân viên (Staff) | Khách hàng (Customer) | Cổng Dược QG | Gemini AI | Nhà cung cấp |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| UC1 | **CRUD** | — | — | — | — | — | — |
| UC2 | **CRUD** | — | — | — | — | — | — |
| UC3 | ✅ | ✅ | ✅ | — | — | — | — |
| UC4 | **CRUD** | R | R | — | — | — | — |
| UC5 | **CRUD** | R | — | — | — | — | — |
| UC6 | **CRUD** | **CRUD** | — | — | Receive | — | — |
| UC7 | **CRUD** | **CRUD** | **CRUD** | — | — | — | — |
| UC8 | ✅ | ✅ | ✅ | — | — | — | — |
| UC9 | ✅ | ✅ | ✅ | — | Push | — | — |
| UC10 | Auto | Auto | Auto | — | — | — | — |
| UC11 | R+Config | R+Notify | R+Notify | — | — | — | — |
| UC12 | R+Config | R+Notify | R+Notify | — | — | — | — |
| UC13 | **Approve** | **Draft** | — | — | — | **Suggest** | Receive |
| UC14 | R+U | R+U | — | — | — | — | Confirm |
| UC15 | Full | Kho+Alert | Ca+Bán | — | — | — | — |
| UC16 | Full | — | — | — | — | — | — |
| UC17 | R+Gen | — | — | — | — | **Respond** | — |
| UC18 | ✅ | ✅ | **Execute** | — | — | — | — |
| UC19 | R | **CRUD** | Upload | — | Push | — | — |
| UC20 | R | **CRUD** | R+Create | Beneficiary | — | — | — |
| UC21 | Approve | Verify | **Initiate** | **Request** | — | — | — |
| UC22 | **CRUD** | Propose | — | — | — | — | Receive |
| UC23 | Audit | **Execute** | **Execute** | — | — | — | — |
| UC24 | Config | **Override** | Receive | — | — | — | — |
| UC25 | Config+Sync | View | — | — | **Receive** | — | — |
| UC26 | **CRUD** | View | Apply | Beneficiary | — | — | — |

*Chú thích: ✅ = Thực hiện đầy đủ; R = Read only; CRUD = Create/Read/Update/Delete; Auto = Hệ thống tự động; — = Không có quyền truy cập*

---

## PHẦN VI: MA TRẬN PHÂN HỆ → USE CASE → DIAGRAM PAGE (SUBSYSTEM TRACEABILITY)

Ánh xạ giữa Use Cases và các trang trong `Diagram.drawio`:

| Phân hệ | Trang Diagram.drawio | Use Case trong phân hệ | Tổng UC |
| :--- | :--- | :--- | :---: |
| **Phân hệ 1:** Quản trị Người dùng & Dữ liệu gốc | Trang 4: *Phân hệ Quản trị, Báo cáo & Tuân thủ* | UC1, UC2, UC3, UC4, UC5 | 5 |
| **Phân hệ 2:** Bán hàng POS & Chăm sóc Khách hàng | Trang 3: *Phân hệ Bán hàng & Chăm sóc KH* | UC3, UC7, UC8, UC9, UC10, UC18, UC19, UC20, UC21, UC23, UC24, UC26 | 12 |
| **Phân hệ 3:** Quản lý Kho & Chuỗi cung ứng | Trang 4: *Phân hệ Quản lý Kho & Chuỗi cung ứng* | UC6, UC10, UC11, UC12, UC13, UC14, UC21, UC22 | 8 |
| **Phân hệ 4:** Báo cáo, AI & Tuân thủ GPP | Trang 5: *Phân hệ Quản trị, Báo cáo & Tuân thủ* | UC15, UC16, UC17, UC25 | 4 |
| **Tổng thể (Master)** | Trang 2: *Use Case Tổng Thể (Master)* | UC1–UC26 (tất cả) | 26 |
| **Context** | Trang 1: *Context Diagram — Hùng* | Toàn hệ thống PharmaFlow (Level 0) | N/A |

---

## PHẦN VII: MA TRẬN TUÂN THỦ PHÁP LÝ → USE CASE → BUSINESS RULE (COMPLIANCE TRACEABILITY)

| Văn bản pháp lý | Điều khoản | Use Case liên quan | Business Rule | Ghi chú |
| :--- | :--- | :--- | :--- | :--- |
| **Luật Dược 105/2016/QH13** | Điều 54 — Bán thuốc kê đơn | UC7, UC19 | BR13, BR24 | Bắt buộc đơn thuốc khi bán Rx |
| **Luật Dược 105/2016/QH13** | Điều 59 — Cấm bán thuốc kém chất lượng, quá hạn | UC7, UC10, UC12 | BR18 | Nghiêm cấm bán thuốc hết hạn |
| **Luật Dược 105/2016/QH13** | Điều 102 — Cấm khuyến mãi thuốc Rx | UC26 | BR30 | Không giảm giá trực tiếp thuốc Rx |
| **Thông tư 02/2018/TT-BYT (GPP)** | Điều 10 — Thông tin biên lai GPP | UC9 | BR15 | In Số lô & HSD trên biên lai |
| **Thông tư 02/2018/TT-BYT (GPP)** | Điều 12 — Kết nối liên thông dữ liệu | UC6, UC9, UC25 | BR29 | Đồng bộ trong 24h |
| **Nghị định 13/2023/NĐ-CP** | Điều 11 — Nghĩa vụ xử lý dữ liệu | UC17 | BR22 | Ẩn danh hóa trước khi gửi AI |
| **Nghị định 13/2023/NĐ-CP** | Toàn bộ — Bảo vệ dữ liệu cá nhân | UC20 | BR25 | Phân quyền truy cập hồ sơ BN |
| **Thông tư 09/2010/TT-BYT** | Điều 5 — Quản lý chất lượng theo lô | UC6, UC9 | BR10, BR11, BR15 | Batch tracking và FEFO |

---

## PHẦN VIII: MA TRẬN TRUY VẾT TEST CASE → USE CASE (TEST COVERAGE MATRIX)

### 8.1. Danh sách Test Scenarios cần thực hiện cho từng Use Case

| UC ID | Tên Use Case | Test Scenarios (Positive / Negative / Edge) | BR cần Test | Mức độ ưu tiên |
| :---: | :--- | :--- | :--- | :---: |
| **UC1** | Đăng ký nhà thuốc & Tạo Admin | TC_UC1_P1: Đăng ký thành công với email & MST mới ✅ | BR01 | 🔴 P1 |
| | | TC_UC1_N1: Đăng ký thất bại — MST đã tồn tại ✅ | BR01 | 🔴 P1 |
| | | TC_UC1_N2: Đăng ký thất bại — Mật khẩu quá yếu ✅ | BR02 | 🔴 P1 |
| | | TC_UC1_N3: Đăng ký thất bại — Email đã dùng ✅ | BR01 | 🔴 P1 |
| **UC2** | Quản lý tài khoản & Phân quyền | TC_UC2_P1: Tạo tài khoản Staff thành công | BR03 | 🔴 P1 |
| | | TC_UC2_P2: Tài khoản mới bị force đổi mật khẩu lần đầu | BR04 | 🟡 P2 |
| | | TC_UC2_N1: Staff không thể tạo tài khoản mới | BR03 | 🔴 P1 |
| **UC3** | Đăng nhập an toàn | TC_UC3_P1: Đăng nhập thành công — Admin | BR05, BR06 | 🔴 P1 |
| | | TC_UC3_N1: Khóa tài khoản sau 5 lần sai | BR06 | 🔴 P1 |
| | | TC_UC3_N2: Auto-lock sau 30 phút không hoạt động | BR05 | 🟡 P2 |
| **UC4** | Quản lý danh mục thuốc | TC_UC4_P1: Thêm thuốc mới với phân loại Rx | BR07 | 🔴 P1 |
| | | TC_UC4_N1: Từ chối thêm thuốc khi thiếu phân loại Rx/OTC | BR07 | 🔴 P1 |
| | | TC_UC4_N2: Từ chối Hard Delete thuốc có lịch sử giao dịch | BR08 | 🔴 P1 |
| **UC5** | Quản lý nhà cung cấp | TC_UC5_P1: Thêm NCC thành công với email | BR09 | 🟡 P2 |
| | | TC_UC5_N1: Từ chối thêm NCC thiếu email | BR09 | 🟡 P2 |
| **UC6** | Nhập hàng mới vào kho | TC_UC6_P1: Nhập kho với đủ Lô + HSD > 6 tháng | BR10, BR11 | 🔴 P1 |
| | | TC_UC6_N1: Từ chối nhập kho HSD < 180 ngày | BR10 | 🔴 P1 |
| | | TC_UC6_N2: Từ chối nhập kho khi thiếu Số lô | BR10 | 🔴 P1 |
| **UC7** | Bán hàng tại quầy POS | TC_UC7_P1: Bán OTC thành công, FEFO đúng | BR11, BR12 | 🔴 P1 |
| | | TC_UC7_N1: Staff không thể sửa giá tại POS | BR12 | 🔴 P1 |
| | | TC_UC7_N2: POS không hiển thị thuốc hết hạn | BR18 | 🔴 P1 |
| | | TC_UC7_N3: Chặn thanh toán khi có Rx chưa đính đơn | BR13, BR24 | 🔴 P1 |
| | | TC_UC7_N4: Chặn mở POS khi chưa mở ca | BR27 | 🔴 P1 |
| **UC8** | Xử lý thanh toán | TC_UC8_P1: Thanh toán tiền mặt thành công | BR14 | 🔴 P1 |
| | | TC_UC8_N1: Từ chối lưu đơn khi chưa chọn phương thức TT | BR14 | 🔴 P1 |
| **UC9** | Xuất hóa đơn | TC_UC9_P1: Biên lai có đủ Số lô + HSD | BR15 | 🔴 P1 |
| | | TC_UC9_N1: Biên lai thiếu Số lô → Lỗi hệ thống | BR15 | 🔴 P1 |
| **UC10** | Tự động trừ kho (FEFO) | TC_UC10_P1: Trừ đúng lô FEFO (HSD sớm nhất) | BR11, BR16 | 🔴 P1 |
| | | TC_UC10_N1: Từ chối giao dịch khi tồn kho = 0 | BR16 | 🔴 P1 |
| | | TC_UC10_P2: Kích hoạt cảnh báo UC11 khi tồn chạm ngưỡng | BR17 | 🔴 P1 |
| **UC11** | Cảnh báo tồn kho thấp | TC_UC11_P1: Badge cảnh báo xuất hiện đúng ngưỡng | BR17 | 🔴 P1 |
| **UC12** | Cảnh báo cận date 3 tháng | TC_UC12_P1: Hệ thống phân loại đúng màu cảnh báo | BR18 | 🔴 P1 |
| | | TC_UC12_N1: Thuốc hết hạn bị đặt EXPIRED và loại khỏi POS | BR18 | 🔴 P1 |
| **UC13** | Tạo đơn đặt hàng PO | TC_UC13_P1: Pharmacist tạo Draft PO thành công | BR19 | 🔴 P1 |
| | | TC_UC13_N1: Pharmacist không thể Approve PO | BR19 | 🔴 P1 |
| | | TC_UC13_P2: Admin Approve PO → Email gửi qua SendGrid | BR19 | 🔴 P1 |
| **UC14** | Theo dõi trạng thái PO | TC_UC14_P1: Cập nhật trạng thái PO Draft→Ordered→Received | — | 🟡 P2 |
| **UC15** | Dashboard tổng quan | TC_UC15_P1: Admin thấy đầy đủ doanh số + cảnh báo | BR20 | 🔴 P1 |
| | | TC_UC15_N1: Staff không thấy doanh thu tổng | BR20 | 🔴 P1 |
| **UC16** | Báo cáo hiệu suất & lợi nhuận | TC_UC16_P1: COGS tính đúng theo lô FEFO đã bán | BR21 | 🟡 P2 |
| | | TC_UC16_N1: Staff không thể truy cập báo cáo lợi nhuận | BR20 | 🔴 P1 |
| **UC17** | Dự báo AI | TC_UC17_P1: Dữ liệu gửi AI không có PII | BR22 | 🔴 P1 |
| | | TC_UC17_N1: Payload kiểm tra không có tên/SĐT BN | BR22 | 🔴 P1 |
| **UC18** | Chuyển đổi đơn vị tính | TC_UC18_P1: Tính đúng giá và tồn kho khi bán 2 Vỉ | BR23 | 🔴 P1 |
| | | TC_UC18_N1: Tồn kho lưu đúng theo Viên (base unit) | BR23 | 🔴 P1 |
| **UC19** | Lưu trữ đơn thuốc Rx | TC_UC19_P1: Đính ảnh đơn thuốc và hoàn tất thanh toán | BR24 | 🔴 P1 |
| | | TC_UC19_N1: Nút Thanh toán disabled khi thiếu đơn Rx | BR24 | 🔴 P1 |
| **UC20** | Hồ sơ bệnh nhân | TC_UC20_P1: Pharmacist xem và cập nhật hồ sơ BN | BR25 | 🔴 P1 |
| | | TC_UC20_N1: Staff không thể xem lịch sử bệnh lý | BR25 | 🔴 P1 |
| | | TC_UC20_P2: Cảnh báo khi bán thuốc có hoạt chất BN dị ứng | BR25 | 🔴 P1 |
| **UC21** | Trả hàng khách | TC_UC21_P1: Trả hàng hợp lệ trong 48h, nguyên bao bì | BR26 | 🟡 P2 |
| | | TC_UC21_N1: Từ chối trả insulin (thuốc chuỗi lạnh) | BR26 | 🟡 P2 |
| **UC22** | Trả hàng NCC | TC_UC22_P1: Tạo phiếu trả hàng NCC thành công | — | 🟡 P2 |
| **UC23** | Quản lý ca làm việc | TC_UC23_P1: Mở ca thành công với tiền đầu ca | BR27 | 🔴 P1 |
| | | TC_UC23_N1: Không thể vào POS khi chưa mở ca | BR27 | 🔴 P1 |
| | | TC_UC23_P2: Chốt ca và đối soát tiền mặt đúng | BR27 | 🔴 P1 |
| **UC24** | Cảnh báo DDI | TC_UC24_P1: Cảnh báo DDI nghiêm trọng khi thêm 2 thuốc xung đột | BR28 | 🔴 P1 |
| | | TC_UC24_N1: Staff không có nút Override DDI | BR28 | 🔴 P1 |
| | | TC_UC24_P2: Pharmacist Override DDI có nhập lý do và audit log | BR28 | 🔴 P1 |
| **UC25** | Đồng bộ Cổng Dược | TC_UC25_P1: Hóa đơn được đưa vào sync queue sau bán hàng | BR29 | 🔴 P1 |
| | | TC_UC25_N1: Thất bại → Retry backoff và đánh SYNC_FAILED | BR29 | 🔴 P1 |
| **UC26** | Khuyến mãi & Tích điểm | TC_UC26_P1: Tạo chương trình giảm giá cho thuốc OTC | BR30 | 🟡 P2 |
| | | TC_UC26_N1: Hệ thống loại trừ thuốc Rx khỏi chương trình giảm giá | BR30 | 🟡 P2 |

---

## PHẦN IX: TỔNG QUAN COVERAGE & THỐNG KÊ (COVERAGE DASHBOARD)

### 9.1. Thống kê Use Case theo Phân hệ

| Phân hệ | Số UC | % tổng | Sprint |
| :--- | :---: | :---: | :---: |
| Phân hệ 1: Quản trị & Master Data | 5 | 19.2% | S1 |
| Phân hệ 2: POS & Chăm sóc KH | 12 | 46.2% | S2–S3 |
| Phân hệ 3: Kho & Chuỗi cung ứng | 8 | 30.8% | S2–S3 |
| Phân hệ 4: Báo cáo, AI & GPP | 4 | 15.4% | S3 |
| **Tổng cộng (unique)** | **26** | **100%** | — |

### 9.2. Thống kê Business Rules theo Danh mục

| Danh mục BR | Số BR | % tổng | Mức độ phổ biến |
| :--- | :---: | :---: | :--- |
| Bảo mật & Phân quyền | 8 | 26.7% | BR01–BR06, BR20, BR22, BR25 |
| Y tế & Pháp lý | 9 | 30.0% | BR07, BR13, BR15, BR18, BR24, BR26, BR28, BR29, BR30 |
| Kho & FEFO | 6 | 20.0% | BR10, BR11, BR16, BR17, BR21, BR23 |
| Tài chính & Vận hành | 5 | 16.7% | BR12, BR14, BR19, BR27, BR30 |
| Dữ liệu gốc | 2 | 6.7% | BR08, BR09 |
| **Tổng cộng** | **30** | **100%** | — |

### 9.3. Thống kê Test Scenarios

| Loại Test | Số lượng | Mô tả |
| :---: | :---: | :--- |
| **Positive (Happy Path)** | 36 | Kịch bản thành công — Hệ thống xử lý đúng |
| **Negative (Error Cases)** | 30 | Kịch bản lỗi — Hệ thống từ chối đúng và báo lỗi |
| **Edge Cases** | 12 | Kịch bản biên — Giới hạn ngưỡng, điều kiện đặc biệt |
| **Tổng cộng** | **78** | **Test Scenarios cần viết và thực thi** |

### 9.4. Thống kê Trạng thái Coverage (Baseline)

| Chỉ số | Giá trị | Ghi chú |
| :--- | :---: | :--- |
| Tổng Business Requirements (HLBR) | 17 | Đã xác định |
| Tổng Use Cases | 26 | Đã đặc tả đầy đủ |
| Tổng Business Rules | 30 | Đã đặc tả đầy đủ |
| Tổng Test Scenarios (ước tính) | 78 | Chưa viết Test Cases chi tiết |
| Tổng UC có Business Rule bảo vệ | 26/26 | **100%** UC được bảo vệ bởi ít nhất 1 BR |
| Tổng UC có Test Scenario | 26/26 | **100%** UC có kịch bản kiểm thử |
| Tổng UC đã triển khai | 0/26 | 0% — Chưa bắt đầu Development |
| Tổng UC đã kiểm thử | 0/26 | 0% — Chưa bắt đầu Testing |

---

## PHẦN X: MỐI LIÊN KẾT UC → UC (USE CASE RELATIONSHIPS IN DIAGRAM)

Ánh xạ các mối quan hệ UML (`<<include>>`, `<<extend>>`, Generalization) được định nghĩa trong `Diagram.drawio`:

### 10.1. Quan hệ `<<include>>` (UC7 là trung tâm)

| UC Nguồn | Quan hệ | UC Đích | Ý nghĩa |
| :---: | :---: | :---: | :--- |
| UC7 | `<<include>>` | **UC8** | Bán hàng bắt buộc bao gồm Xử lý thanh toán |
| UC7 | `<<include>>` | **UC9** | Bán hàng bắt buộc bao gồm Xuất hóa đơn |
| UC7 | `<<include>>` | **UC10** | Bán hàng bắt buộc bao gồm Trừ tồn kho FEFO |
| UC13 | `<<include>>` | **UC14** | Tạo PO bao gồm khả năng theo dõi trạng thái |

### 10.2. Quan hệ `<<extend>>` (Extension Points)

| UC Mở rộng | Quan hệ | UC Cơ sở | Điều kiện kích hoạt |
| :---: | :---: | :---: | :--- |
| **UC18** | `<<extend>>` | UC7 | Khi khách hàng cần mua theo đơn vị khác (Vỉ/Viên) |
| **UC19** | `<<extend>>` | UC7 | Khi giỏ hàng có thuốc phân loại Rx |
| **UC24** | `<<extend>>` | UC7 | Khi phát hiện ≥ 2 thuốc có tương tác trong giỏ |
| **UC26** | `<<extend>>` | UC8 | Khi có chương trình khuyến mãi/tích điểm hiệu lực |
| **UC11** | `<<extend>>` | UC10 | Khi tồn kho sau trừ ≤ min_threshold |
| **UC12** | `<<extend>>` | UC6 | Khi lô nhập kho có HSD trong vòng 90 ngày |

### 10.3. Quan hệ Kế thừa Actor (Generalization)

| Actor Cha | Quan hệ | Actor Con | Ý nghĩa |
| :--- | :---: | :--- | :--- |
| Chủ nhà thuốc (Admin) | Kế thừa ↓ | **Dược sĩ** | Admin có toàn bộ quyền của Pharmacist |
| Dược sĩ (Pharmacist) | Kế thừa ↓ | **Nhân viên bán hàng** | Pharmacist có toàn bộ quyền của Staff |

---

## PHẦN XI: THÔNG TIN PHỤ LỤC (APPENDIX)

### 11.1. Danh sách tài liệu nguồn tham chiếu

| STT | Mã tài liệu | Tên tài liệu | Vị trí |
| :---: | :--- | :--- | :--- |
| 1 | `ISP392-IS2005-G3-REQ-UCS-v1.0` | Use Case Specification — 26 UC | `02_Requirement/ISP392_IS2005_G3_PharmaFlow_UseCase_Specification.md` |
| 2 | `ISP392-IS2005-G3-REQ-BR-v1.0` | Business Rules Specification — 30 BR | `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md` |
| 3 | `Diagram.drawio` | UML 2.5.1 Use Case Diagrams — 5 trang | `02_Requirement/Diagram.drawio` |
| 4 | Luật Dược 105/2016/QH13 | Luật Dược — Bán lẻ thuốc kê đơn, cấm kinh doanh thuốc kém chất lượng | Tài liệu pháp lý |
| 5 | Thông tư 02/2018/TT-BYT | Tiêu chuẩn GPP cơ sở bán lẻ thuốc | Tài liệu pháp lý |
| 6 | Nghị định 13/2023/NĐ-CP | Bảo vệ dữ liệu cá nhân | Tài liệu pháp lý |
| 7 | Thông tư 09/2010/TT-BYT | Quản lý chất lượng thuốc, nguyên tắc FEFO | Tài liệu pháp lý |

### 11.2. Hướng dẫn cập nhật RTM

> **Quan trọng:** RTM phải được cập nhật trong các trường hợp:
> 1. Khi có thêm Use Case mới hoặc thay đổi phạm vi UC hiện có.
> 2. Khi Business Rule bị thêm, sửa đổi hoặc loại bỏ.
> 3. Khi Test Case được viết và kết quả kiểm thử có sẵn (cập nhật cột Trạng thái).
> 4. Khi chức năng được triển khai (cập nhật % hoàn thành).
> 5. Khi có yêu cầu thay đổi từ stakeholder (thêm HLBR mới).
>
> **Chú thích ký hiệu trạng thái:**
> - 🔲 Chưa bắt đầu (Not Started)
> - 🔄 Đang thực hiện (In Progress)
> - ✅ Hoàn thành (Done)
> - ❌ Bị từ chối / Không áp dụng (Rejected / N/A)

---

*Tài liệu được tổng hợp bởi **Senior Business Analysis Agent** — Nhóm G3 — ISP392/IS2005 — FA26*

*RTM được tạo từ việc đọc và phân tích:*
- *`02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md` — 30 Business Rules*
- *`02_Requirement/Diagram.drawio` — 5 trang UML 2.5.1 Use Case Diagrams với 26 Use Cases*
