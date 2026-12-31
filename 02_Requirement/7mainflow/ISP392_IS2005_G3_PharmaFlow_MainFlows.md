# ĐẶC TẢ 5 LUỒNG NGHIỆP VỤ CHÍNH (5 MAIN BUSINESS FLOWS SPECIFICATION)
## DỰ ÁN: PHARMAFLOW — HỆ THỐNG QUẢN LÝ KHO & BÁN HÀNG THÔNG MINH CHO NHÀ THUỐC TƯ NHÂN
### (A SMART INVENTORY & SALES MANAGEMENT SYSTEM FOR PRIVATE PHARMACIES)

---

| **MÃ TÀI LIỆU** | **ISP392-IS2005-G3-REQ-FLW-v1.0** |
| :--- | :--- |
| **KHÓA HỌC / MÔN HỌC** | ISP392 - Dự án Phát triển Hệ thống Thông tin (Information Systems Project) |
| **LỚP / HỌC KỲ** | IS2005 — Fall 2026 (FA26) |
| **NHÓM THỰC HIỆN** | Nhóm 03 (Group 3) |
| **NGÀY BAN HÀNH** | 23/09/2026 |
| **PHIÊN BẢN** | 1.0 |
| **TRẠNG THÁI** | Đã phê duyệt (Approved) — Sẵn sàng chuyển tiếp sang giai đoạn System Architecture & UX/UI Design |
| **TÀI LIỆU THAM CHIẾU** | `ISP392-IS2005-G3-REQ-RTM-v1.0` (Requirements Traceability Matrix) |
| | `ISP392-IS2005-G3-REQ-UCS-v1.0` (Use Case Specification - 26 UCs) |
| | `ISP392-IS2005-G3-REQ-BR-v1.0` (Business Rules Specification - 30 BRs) |
| | `Diagram.drawio` — UML 2.5.1 Use Case Diagrams (5 trang) |
| **NGƯỜI SOẠN** | Senior Business Analyst & Solution Architect — Nhóm G3 |

---

### BẢNG THEO DÕI THAY ĐỔI (REVISION HISTORY)

| Phiên bản | Ngày | Người thực hiện | Nội dung tóm tắt |
| :---: | :---: | :--- | :--- |
| **v1.0** | 23/09/2026 | Senior BA & Solution Architect (G3) | Tổng hợp và phân rã 26 Use Cases và 30 Business Rules từ RTM thành 5 Luồng nghiệp vụ cốt lõi (End-to-End Main Flows) kèm Activity Diagram (Mermaid), kịch bản chi tiết, xử lý ngoại lệ và ma trận kiểm soát. |

---

## PHẦN I: TỔNG QUAN VỀ 5 LUỒNG NGHIỆP VỤ CHÍNH (EXECUTIVE SUMMARY)

Dựa trên tài liệu **Requirements Traceability Matrix (RTM)** và mô hình hóa Use Case theo tiêu chuẩn **UML 2.5.1**, toàn bộ 26 Use Cases và 30 Business Rules của hệ thống PharmaFlow được xâu chuỗi thành **5 Luồng Nghiệp vụ Chính (5 Main Business Flows)** xuyên suốt vòng đời vận hành nhà thuốc:

```mermaid
graph LR
    F1[FLOW 1: Khởi tạo Nhà thuốc, RBAC & Dữ liệu gốc] --> F2[FLOW 2: Mua hàng, Nhập kho FEFO & Chuỗi cung ứng]
    F1 --> F3[FLOW 3: Vận hành Ca, Bán hàng POS, Rx & An toàn Dược]
    F2 --> F3
    F3 --> F4[FLOW 4: Chăm sóc Bệnh nhân & Đổi trả thuốc]
    F3 --> F5[FLOW 5: Báo cáo, Dự báo AI & Đồng bộ Cổng Dược]
    F2 --> F5
    F4 --> F2
    F4 --> F5
```

### Bảng tóm tắt 5 Luồng nghiệp vụ

| Luồng | Tên luồng nghiệp vụ | Phạm vi Use Cases | Business Rules bảo vệ | Tác nhân chính | Ý nghĩa chiến lược |
| :---: | :--- | :---: | :---: | :--- | :--- |
| **FLOW 1** | **Khởi tạo Nhà thuốc, RBAC & Quản lý Dữ liệu gốc** | UC1, UC2, UC3, UC4, UC5 | BR01, BR02, BR03, BR04, BR05, BR06, BR07, BR08, BR09 | Admin, Firebase Auth | Nền tảng định danh Multi-tenant, bảo mật và chuẩn hóa danh mục thuốc, nhà cung cấp trước khi vận hành. |
| **FLOW 2** | **Quản lý Kho, Nhập hàng, Kiểm soát FEFO & Chuỗi cung ứng** | UC6, UC10, UC11, UC12, UC13, UC14, UC22 | BR10, BR11, BR16, BR17, BR18, BR19, BR23 | Pharmacist, Admin, Gemini AI, Supplier | Đảm bảo nguồn hàng, tuân thủ nguyên tắc FEFO chống cận date, tự động đề xuất PO và quản lý hoàn hàng NCC. |
| **FLOW 3** | **Vận hành Ca, Bán lẻ POS, Kiểm soát Rx & An toàn Dược học** | UC7, UC8, UC9, UC10, UC18, UC19, UC23, UC24, UC26 | BR11, BR12, BR13, BR14, BR15, BR16, BR23, BR24, BR27, BR28, BR30 | Staff, Pharmacist, Customer, Barcode Scanner | Trái tim vận hành hàng ngày: mở ca, quét barcode, cắt liều, chặn bán sai đơn Rx, kiểm tra tương tác DDI, thanh toán và in hóa đơn GPP. |
| **FLOW 4** | **Chăm sóc Khách hàng, Bệnh nhân Mãn tính & Xử lý Đổi trả** | UC20, UC21, UC7, UC8, UC10 | BR16, BR25, BR26 | Pharmacist, Staff, Customer | Tăng tỷ lệ giữ chân khách hàng, theo dõi đơn thuốc tái khám mãn tính theo NĐ 13/2023, tiếp nhận đổi trả có kiểm soát dược sĩ. |
| **FLOW 5** | **Báo cáo Tài chính, Dự báo Nhu cầu AI & Tuân thủ Cổng Dược QG** | UC15, UC16, UC17, UC25 | BR20, BR21, BR22, BR29 | Admin, Gemini AI API, Cổng Dược Quốc Gia (DAV) | Minh bạch tài chính, tối ưu vốn lưu kho nhờ trí tuệ nhân tạo (Gemini AI) và tự động liên thông dữ liệu GPP theo quy định Bộ Y tế. |

---

## PHẦN II: CHI TIẾT 5 MAIN FLOWS

---

### FLOW 1: KHỞI TẠO NHÀ THUỐC, PHÂN QUYỀN RBAC & QUẢN LÝ DỮ LIỆU GỐC
*(PHARMACY ONBOARDING, ACCESS CONTROL & MASTER DATA MANAGEMENT)*

#### 1.1. Mục tiêu & Ý nghĩa nghiệp vụ
Thiết lập môi trường làm việc độc lập cho một chi nhánh/nhà thuốc mới (Multi-tenant Isolation), kích hoạt tài khoản quản trị tối cao (Admin), tạo và phân quyền cho nhân sự (Dược sĩ, Nhân viên bán hàng), đồng thời số hóa danh mục thuốc chuẩn (mã SKU, hoạt chất, phân nhóm Rx/OTC, đơn vị quy đổi) và danh bạ nhà cung cấp.

#### 1.2. Các Use Cases & Business Rules tham gia
- **Use Cases:** UC1 (Đăng ký nhà thuốc), UC2 (Quản lý tài khoản & phân quyền), UC3 (Đăng nhập an toàn), UC4 (Quản lý danh mục thuốc), UC5 (Quản lý nhà cung cấp).
- **Business Rules:** 
  - `BR01` (Mỗi Mã số thuế chỉ 1 Tenant)
  - `BR02` (Mật khẩu mạnh & Bcrypt)
  - `BR03` (RBAC nghiêm ngặt: Admin, Pharmacist, Staff)
  - `BR04` (Đổi mật khẩu lần đầu)
  - `BR05` (Auto-lock sau 30 phút)
  - `BR06` (Khóa tài khoản sau 5 lần sai)
  - `BR07` (Bắt buộc phân loại Rx / OTC)
  - `BR08` (Soft Delete cho thuốc có lịch sử giao dịch)
  - `BR09` (Email NCC bắt buộc)

#### 1.3. Sơ đồ luồng (Workflow Diagram - Mermaid)

```mermaid
sequenceDiagram
    autonumber
    actor Admin as Chủ nhà thuốc (Admin)
    participant UI as Giao diện PharmaFlow Web
    participant Auth as Auth & RBAC Service
    participant Master as Master Data Service
    participant DB as PostgreSQL Database

    Admin->>UI: 1. Đăng ký thông tin Nhà thuốc (Tên, MST, SĐT, Email, Địa chỉ)
    UI->>Auth: 2. Gửi request tạo Tenant & Tài khoản Admin
    Auth->>DB: 3. Kiểm tra trùng lặp MST / Email (BR01) & Hash password (BR02)
    DB-->>Auth: 4. Xác nhận hợp lệ & Tạo Tenant Schema
    Auth-->>UI: 5. Trả JWT Token & Gửi email kích hoạt
    Admin->>UI: 6. Đăng nhập hệ thống (UC3) & Đổi mật khẩu nếu cần (BR04)
    Admin->>UI: 7. Tạo tài khoản nhân viên (Pharmacist, Staff) gán vai trò RBAC (BR03)
    Admin->>UI: 8. Thiết lập Danh mục Nhà cung cấp (Tên, MST, Email bắt buộc BR09)
    UI->>Master: 9. Lưu danh bạ NCC (UC5)
    Admin->>UI: 10. Khai báo Danh mục Dược phẩm (Tên thuốc, SKU, Hoạt chất, phân loại Rx/OTC BR07, Đơn vị tính cơ sở BR23, Ngưỡng min)
    UI->>Master: 11. Validate & Lưu Master Data Thuốc (UC4)
    Master->>DB: 12. Ghi nhận dữ liệu gốc (Kèm ràng buộc Soft-delete BR08)
    DB-->>UI: 13. Hoàn tất cấu hình nền tảng
```

#### 1.4. Bảng kịch bản từng bước (Step-by-Step Execution Table)

| Bước | Hành động của Tác nhân | Hệ thống xử lý | Ràng buộc nghiệp vụ (BR) | Kết quả đầu ra |
| :---: | :--- | :--- | :--- | :--- |
| **1.1** | Admin nhập Form đăng ký Nhà thuốc (Tên nhà thuốc, Mã số thuế GPP, Email, Mật khẩu quản trị) | Kiểm tra định dạng form; Query DB kiểm tra MST và Email | **BR01, BR02** | Báo lỗi nếu trùng MST hoặc mật khẩu không đủ 8 ký tự/chữ hoa/số/ký tự đặc biệt |
| **1.2** | Admin xác nhận tạo tài khoản | Hash mật khẩu bằng Bcrypt salt 10; Ghi bản ghi vào bảng `tenants` và `users` với role = `admin` | **BR01, BR02** | Khởi tạo thành công Tenant mới, sinh JWT Token |
| **1.3** | Admin tạo tài khoản cho nhân sự (Họ tên, SĐT, Email, Vai trò: Pharmacist hoặc Staff) | Sinh mật khẩu ngẫu nhiên; Gửi email thông báo; Gắn cờ `must_change_password = true` | **BR03, BR04** | Nhân viên nhận tài khoản, bắt buộc đổi mật khẩu tại lần đăng nhập 1 |
| **1.4** | Nhân viên/Admin đăng nhập hàng ngày | Xác thực credential; Kiểm tra số lần sai (khóa 15p nếu sai liên tiếp 5 lần); Đặt session timeout 30 phút | **BR05, BR06** | Cấp phiên làm việc an toàn; Khóa màn hình khi không hoạt động |
| **1.5** | Admin nhập danh sách Nhà cung cấp | Kiểm tra trường `supplier_email` không được để trống | **BR09** | Danh sách NCC sẵn sàng liên kết đơn mua hàng |
| **1.6** | Admin thiết lập Danh mục thuốc | Bắt buộc chọn cờ `is_prescription` (Rx hoặc OTC); Cấu hình quy đổi đơn vị (Hộp/Vỉ/Viên); Định nghĩa ngưỡng tồn min | **BR07, BR23** | Danh mục thuốc số hóa, sẵn sàng phục vụ nhập kho và bán lẻ |
| **1.7** | Admin thực hiện vô hiệu hóa thuốc ngừng bán | Kiểm tra lịch sử giao dịch: nếu đã từng nhập/bán, chỉ cho phép đặt `is_active = false` | **BR08** | Đảm bảo tính toàn vẹn dữ liệu cho báo cáo kiểm toán GPP |

---

### FLOW 2: QUẢN LÝ KHO, NHẬP HÀNG, KIỂM SOÁT FEFO & CHUỖI CUNG ỨNG
*(PROCUREMENT, GOODS RECEIPT, FEFO INVENTORY & SUPPLY CHAIN)*

#### 2.1. Mục tiêu & Ý nghĩa nghiệp vụ
Đảm bảo cơ sở luôn có đủ hàng bán, không đứt gãy nguồn cung dược phẩm, quản lý chặt chẽ theo Số lô (Batch Number) và Hạn sử dụng (Expiry Date), tự động cảnh báo tồn thấp/cận date, ứng dụng gợi ý đơn hàng thông minh và hỗ trợ hoàn trả thuốc lỗi/cận date cho nhà cung cấp.

#### 2.2. Các Use Cases & Business Rules tham gia
- **Use Cases:** UC6 (Nhập hàng mới), UC10 (Tự động trừ kho FEFO), UC11 (Cảnh báo tồn kho thấp), UC12 (Cảnh báo cận date 3 tháng), UC13 (Tạo đơn PO & gợi ý AI), UC14 (Theo dõi đơn PO), UC22 (Trả hàng cho NCC).
- **Business Rules:**
  - `BR10` (Bắt buộc Số lô & HSD > 180 ngày khi nhập kho)
  - `BR11` (Nguyên tắc FEFO: Hạn sớm xuất trước)
  - `BR16` (Nghiêm cấm tồn kho âm)
  - `BR17` (Cảnh báo tồn kho khi chạm ngưỡng min)
  - `BR18` (Cấm bán thuốc quá hạn)
  - `BR19` (Chỉ Admin mới có quyền duyệt PO chính thức)
  - `BR23` (Tồn kho lưu theo Base Unit)

#### 2.3. Sơ đồ luồng (Workflow Diagram - Mermaid)

```mermaid
flowchart TD
    Start([Bắt đầu kiểm kho/hàng ngày]) --> CheckAlert{Kiểm tra cảnh báo tự động}
    CheckAlert -->|Tồn kho <= Min| AlertLow[UC11: Kích hoạt cảnh báo Đỏ tồn thấp - BR17]
    CheckAlert -->|HSD <= 90 ngày| AlertDate[UC12: Kích hoạt cảnh báo Cam cận date - BR18]
    
    AlertLow --> ProposePO[Dược sĩ tạo đề xuất Đơn mua hàng PO - UC13]
    AlertDate --> CheckReturn{Có thể trả NCC không?}
    CheckReturn -->|Đồng ý nhận lại| ReturnSupplier[UC22: Tạo phiếu trả hàng NCC]
    CheckReturn -->|Không thể trả| PrioritizeSale[Đẩy lên đầu giỏ hàng POS theo FEFO - BR11]

    ProposePO --> AdminReview{Admin xét duyệt PO - BR19}
    AdminReview -->|Từ chối/Sửa đổi| ProposePO
    AdminReview -->|Phê duyệt| SendPO[Gửi PO PDF qua SendGrid cho NCC - BR09]

    SendPO --> TrackPO[UC14: Theo dõi giao hàng: Ordered -> Delivering]
    TrackPO --> GoodsArrive[Hàng về tại cửa hàng]

    GoodsArrive --> InspectGoods[Dược sĩ kiểm định vật lý & cảm quan]
    InspectGoods --> EnterStock[UC6: Lập Phiếu nhập kho - Nhập Số lô & HSD]
    EnterStock --> ValidateDate{HSD >= 180 ngày? - BR10}
    ValidateDate -->|Không| RejectReceipt[Từ chối nhập lô - Lập biên bản hoàn trả]
    ValidateDate -->|Hợp lệ| ConvertBaseUnit[Quy đổi về Đơn vị cơ sở nhỏ nhất - BR23]
    ConvertBaseUnit --> UpdateDB[(Cập nhật Tồn kho theo Lô - inventory_batches)]
    UpdateDB --> SyncGPP[Đẩy Phiếu nhập lên Cổng Dược Quốc Gia - UC25/BR29]
    SyncGPP --> End([Kết thúc luồng nhập kho])
```

#### 2.4. Bảng kịch bản từng bước (Step-by-Step Execution Table)

| Bước | Tác nhân | Hành động & Xử lý nghiệp vụ | Ràng buộc nghiệp vụ (BR) | Kết quả đầu ra |
| :---: | :--- | :--- | :--- | :--- |
| **2.1** | Hệ thống (Tự động) | Quét kiểm tra số lượng tồn hiện tại của từng SKU so với `min_threshold` và kiểm tra hạn sử dụng | **BR17, BR18** | Đẩy badge cảnh báo lên thanh điều hướng; Gửi thông báo cho Dược sĩ & Admin |
| **2.2** | Dược sĩ (Pharmacist) | Mở màn hình Đặt hàng NCC (UC13), xem danh sách đề xuất tự động từ hệ thống hoặc gợi ý từ AI | **BR17** | Lập bản thảo đơn đặt hàng (Draft PO) |
| **2.3** | Chủ nhà thuốc (Admin) | Rà soát số lượng, tổng ngân sách của Draft PO và bấm nút "Phê duyệt & Gửi NCC" | **BR19, BR09** | Chuyển trạng thái PO sang `Ordered`; Gửi email đính kèm PO PDF tới NCC qua SendGrid |
| **2.4** | Dược sĩ / Admin | Theo dõi tiến độ giao hàng (UC14), cập nhật trạng thái khi xe hàng tới | — | Chuẩn bị khu vực tiếp nhận và kiểm nghiệm |
| **2.5** | Dược sĩ | Tiếp nhận thuốc, kiểm tra ngoại quan (bao bì, tem niêm phong, vỉ không rách); Khai báo Số lô và Hạn sử dụng | **BR10** | Hệ thống chặn nhập kho nếu HSD còn lại dưới 180 ngày kể từ ngày nhập |
| **2.6** | Hệ thống | Tự động nhân số lượng bao bì với hệ số quy đổi để đưa về đơn vị cơ sở nhỏ nhất (Viên/Gói) | **BR23** | Lưu chính xác số lượng tồn kho theo đơn vị nhỏ nhất, loại trừ hoàn toàn sai số làm tròn |
| **2.7** | Dược sĩ / Admin | Phát hiện hàng lỗi hoặc lô hàng cận date 3 tháng muốn trả NCC (UC22) | **BR18** | Tạo phiếu xuất trả hàng NCC, giảm trừ tồn kho tương ứng của đúng số lô đó |

---

### FLOW 3: VẬN HÀNH CA LÀM VIỆC, BÁN LẺ POS, KIỂM SOÁT RX & AN TOÀN DƯỢC HỌC
*(SHIFT OPERATION, POINT-OF-SALE, PRESCRIPTION CONTROL & MEDICATION SAFETY)*

#### 3.1. Mục tiêu & Ý nghĩa nghiệp vụ
Là luồng hoạt động trực tiếp tạo ra doanh thu và bảo vệ an toàn tính mạng cho người bệnh. Đảm bảo nhân viên phải mở ca kiểm quỹ trước khi bán, quét mã vạch bán hàng siêu tốc, hỗ trợ bán cắt liều chẵn lẻ, bắt buộc kiểm soát đơn thuốc bác sĩ với thuốc kê đơn (Rx), tự động phát hiện tương tác thuốc nguy hiểm (DDI), thực hiện trừ kho tự động theo hạn sớm nhất (FEFO) và in hóa đơn chuẩn GPP.

#### 3.2. Các Use Cases & Business Rules tham gia
- **Use Cases:** UC23 (Quản lý ca), UC7 (Bán hàng POS), UC18 (Đơn vị tính), UC19 (Lưu đơn thuốc Rx), UC24 (Cảnh báo DDI), UC8 (Thanh toán đa phương thức), UC9 (Xuất hóa đơn), UC10 (Trừ kho FEFO), UC26 (Khuyến mãi/Tích điểm).
- **Business Rules:**
  - `BR11` (Xuất kho hạn sớm nhất trước — FEFO)
  - `BR12` (Khóa sửa giá tại POS đối với Staff)
  - `BR13` & `BR24` (Bắt buộc đính kèm đơn thuốc khi bán thuốc Rx)
  - `BR14` (Bắt buộc chọn phương thức thanh toán)
  - `BR15` (Biên lai bắt buộc có Số lô và HSD)
  - `BR16` (Nghiêm cấm tồn kho âm)
  - `BR23` (Trừ kho theo Base Unit)
  - `BR27` (Bắt buộc mở ca trước khi dùng POS)
  - `BR28` (Chỉ Dược sĩ mới được quyền Override cảnh báo DDI)
  - `BR30` (Cấm khuyến mãi giảm giá trực tiếp cho thuốc Rx)

#### 3.3. Sơ đồ luồng (Workflow Diagram - Mermaid)

```mermaid
flowchart TD
    StartPOS([Nhân viên vào quầy]) --> CheckShift{Đã mở ca làm việc chưa? - BR27}
    CheckShift -->|Chưa| OpenShift[UC23: Khai báo tiền đầu ca -> Mở ca]
    CheckShift -->|Đã mở| ScanItem[UC7: Quét Barcode hoặc tìm tên thuốc]

    OpenShift --> ScanItem
    ScanItem --> CheckStock{Kiểm tra tồn kho lô FEFO - BR11, BR16}
    CheckStock -->|Hết hàng / Tồn = 0| OutOfStockError[Báo lỗi hết hàng - Từ chối thêm vào giỏ]
    CheckStock -->|Còn hàng| SelectUnit[UC18: Chọn Đơn vị bán: Hộp/Vỉ/Viên - BR23]

    SelectUnit --> PriceLock{Nhân viên Staff sửa giá? - BR12}
    PriceLock -->|Cố tình sửa| LockError[Khóa trường giá - Giữ nguyên giá niêm yết]
    PriceLock -->|Không| AddToCart[Thêm thuốc vào Giỏ hàng POS]

    AddToCart --> CheckDDI{Kiểm tra tương tác thuốc DDI - UC24}
    CheckDDI -->|Có tương tác nghiêm trọng| DDIAlert[Hiển thị Popup đỏ cảnh báo DDI]
    DDIAlert --> RoleOverride{Ai đang thao tác? - BR28}
    RoleOverride -->|Staff| StaffBlock[Chặn bán - Yêu cầu bỏ 1 trong 2 thuốc]
    RoleOverride -->|Dược sĩ| PhramOverride[Nhập lý do chuyên môn -> Override & Ghi log]

    CheckDDI -->|Không có tương tác| CheckRx{Giỏ hàng có thuốc kê đơn Rx? - BR07}
    PhramOverride --> CheckRx

    CheckRx -->|Có thuốc Rx| AttachRx[UC19: Chụp/Tải ảnh đơn thuốc hoặc nhập Bác sĩ/Bệnh viện - BR13, BR24]
    CheckRx -->|Chỉ có thuốc OTC| ApplyPromo[UC26: Áp dụng KM & Tích điểm thành viên - BR30]
    AttachRx --> ApplyPromo

    ApplyPromo --> Payment[UC8: Chọn phương thức TT: Tiền mặt/VietQR/Thẻ - BR14]
    Payment --> ConfirmPay[Xác nhận Thanh toán thành công]

    ConfirmPay --> DeductStock[UC10: Trừ tồn kho tự động theo lô FEFO - BR11, BR16]
    DeductStock --> PrintReceipt[UC9: In biên lai hiển thị Tên, Hoạt chất, Số lô, HSD - BR15]
    PrintReceipt --> QueueSync[Đưa hóa đơn vào Sync Queue đẩy Cổng Dược - UC25/BR29]
    QueueSync --> NextCustomer([Sẵn sàng phục vụ khách tiếp theo])
```

#### 3.4. Bảng kịch bản từng bước (Step-by-Step Execution Table)

| Bước | Tác nhân | Hành động & Xử lý nghiệp vụ | Ràng buộc nghiệp vụ (BR) | Kết quả đầu ra |
| :---: | :--- | :--- | :--- | :--- |
| **3.1** | Thu ngân (Staff) | Truy cập màn hình POS bán hàng | **BR27** | Hệ thống kiểm tra phiên ca; Nếu chưa mở, chuyển hướng sang Form "Mở ca" bắt buộc khai báo tiền lẻ ban đầu |
| **3.2** | Thu ngân | Dùng máy quét mã vạch quét hộp thuốc hoặc gõ tên/hoạt chất trên ô tìm kiếm nhanh | **BR16, BR18** | Hiển thị sản phẩm; Tự động loại trừ các lô đã hết hạn (`EXPIRED`) |
| **3.3** | Thu ngân | Khách yêu cầu mua 2 vỉ (trong khi đóng gói là Hộp 5 vỉ) | **BR23** | Chọn đơn vị "Vỉ"; Hệ thống tự động tính đơn giá vỉ và quy đổi ra số viên cơ sở để giữ chỗ kho |
| **3.4** | Thu ngân | Thêm thuốc thứ hai vào giỏ hàng | **BR28** | Thuật toán DDI quét ma trận hoạt chất. Nếu phát hiện xung đột nguy hiểm (vd: Clopidogrel + Omeprazole), bật Popup cảnh báo đỏ |
| **3.5** | Thu ngân / Dược sĩ | Xử lý cảnh báo tương tác thuốc DDI | **BR28** | Staff không thể vượt qua; Chỉ Dược sĩ mới được bấm "Bỏ qua cảnh báo", phải nhập giải trình y khoa và hệ thống lưu audit log |
| **3.6** | Thu ngân | Giỏ hàng có thuốc kháng sinh Augmentin 1g (Phân loại Rx) | **BR13, BR24** | Nút "Thanh toán" bị vô hiệu hóa màu xám; Bắt buộc mở modal UC19 để tải ảnh chụp đơn thuốc hoặc điền tên Bác sĩ kê đơn |
| **3.7** | Thu ngân | Áp dụng mã giảm giá hoặc tích điểm số điện thoại khách hàng | **BR30** | Hệ thống chỉ tính chiết khấu trên các mặt hàng OTC/Thực phẩm chức năng, tuyệt đối không giảm giá thuốc Rx |
| **3.8** | Thu ngân | Chọn phương thức thanh toán (Khách quẹt VietQR động hoặc trả tiền mặt) | **BR14** | Hiển thị mã QR có sẵn số tiền chính xác; Xác nhận tiền đã vào tài khoản hoặc tính tiền thối |
| **3.9** | Hệ thống | Trừ kho tự động theo thuật toán FEFO | **BR11, BR16** | Giảm số lượng tồn kho của lô có HSD gần nhất trước; Chặn triệt để không bao giờ để tồn kho < 0 |
| **3.10** | Thu ngân / Máy in | In biên lai bán lẻ nhiệt (K80) trao cho người mua | **BR15** | Trên hóa đơn in rõ: Tên biệt dược, Hàm lượng, Số lô (Batch No), Hạn dùng (Exp Date) theo quy định GPP |
| **3.11** | Thu ngân | Hết ca làm việc, thực hiện đếm tiền két và bấm "Chốt ca" (UC23) | **BR27** | Lập biên bản bàn giao ca: Liệt kê Doanh thu tiền mặt, Chuyển khoản, Tiền lệch (chênh lệch thực tế vs hệ thống) |

---

### FLOW 4: CHĂM SÓC KHÁCH HÀNG, BỆNH NHÂN MÃN TÍNH & XỬ LÝ ĐỔI TRẢ
*(PATIENT PROFILE CARE, CHRONIC DISEASE MANAGEMENT & REVERSE LOGISTICS)*

#### 4.1. Mục tiêu & Ý nghĩa nghiệp vụ
Xây dựng mối quan hệ dài hạn với khách hàng, quản lý an toàn hồ sơ bệnh nhân mắc bệnh mãn tính (tiểu đường, huyết áp, tim mạch), kiểm tra tiền sử dị ứng thuốc khi kê đơn, đồng thời chuẩn hóa quy trình xử lý khiếu nại, khách đổi trả thuốc theo đúng tiêu chuẩn an toàn y tế GPP (chống đổi trả hàng chuỗi lạnh bảo quản sai cách).

#### 4.2. Các Use Cases & Business Rules tham gia
- **Use Cases:** UC20 (Quản lý hồ sơ bệnh nhân), UC21 (Khách trả hàng & hoàn tiền), liên kết UC7 (POS), UC8 (Thanh toán), UC10 (Hoàn kho FEFO).
- **Business Rules:**
  - `BR16` (Toàn vẹn tồn kho)
  - `BR25` (Bảo vệ dữ liệu sức khỏe bệnh nhân theo NĐ 13/2023)
  - `BR26` (Dược sĩ kiểm định đổi trả — Nghiêm cấm đổi trả thuốc chuỗi lạnh)

#### 4.3. Sơ đồ luồng (Workflow Diagram - Mermaid)

```mermaid
stateDiagram-v2
    [*] --> TiepNhanKhachHang: Khách hàng tới quầy thuốc

    state "Nhánh 1: Khách mua thuốc mãn tính" as Nhanh1 {
        TiepNhanKhachHang --> TraCuuHoSo: Tìm theo SĐT / Mã bệnh nhân (UC20)
        TraCuuHoSo --> KiemTraQuyen: Phân quyền truy cập hồ sơ (BR25)
        KiemTraQuyen --> CanhBaoDiUng: Quét Tiền sử dị ứng thuốc với giỏ hàng
        CanhBaoDiUng --> NhacNhoTaiKham: Cảnh báo chu kỳ uống thuốc & Nhắc tái khám
        NhacNhoTaiKham --> ChuyenSangBanHang: Chuyển giỏ hàng sang FLOW 3
    }

    state "Nhánh 2: Khách yêu cầu trả hàng / hoàn tiền" as Nhanh2 {
        TiepNhanKhachHang --> YeuCauTraHang: Khách xuất trình thuốc & hóa đơn (UC21)
        YeuCauTraHang --> KiemTraThoiGian: Kiểm tra thời gian mua (trong vòng 48h?)
        KiemTraThoiGian --> KiemTraChuoiLanh: Kiểm tra loại thuốc (Vắc xin / Insulin? - BR26)
        KiemTraChuoiLanh -->|Thuốc bảo quản lạnh| TuChoiTraHang: TỪ CHỐI ĐỔI TRẢ (Quy định an toàn nhiệt độ GPP)
        KiemTraChuoiLanh -->|Thuốc thường| DuocSiKiemDinh: Dược sĩ kiểm định ngoại quan bao bì tem mác
        DuocSiKiemDinh -->|Không đạt| TuChoiTraHang
        DuocSiKiemDinh -->|Đạt chuẩn| LapPhieuTraHang: Tạo Phiếu trả hàng trên hệ thống
        LapPhieuTraHang --> HoanTien: Hoàn tiền mặt hoặc chuyển khoản cho khách (UC8)
        HoanTien --> NhapLaiDungLo: Nhập lại tồn kho vào đúng Số lô ban đầu (BR11, BR26)
    }

    TuChoiTraHang --> [*]: Giải thích cho khách & Kết thúc
    NhapLaiDungLo --> [*]: Đồng bộ báo cáo hoàn hàng
    ChuyenSangBanHang --> [*]: Hoàn tất bán lẻ
```

#### 4.4. Bảng kịch bản từng bước (Step-by-Step Execution Table)

| Bước | Tác nhân | Hành động & Xử lý nghiệp vụ | Ràng buộc nghiệp vụ (BR) | Kết quả đầu ra |
| :---: | :--- | :--- | :--- | :--- |
| **4.1** | Dược sĩ (Pharmacist) | Khách hàng quen đến tái khám/mua thuốc định kỳ, nhập SĐT vào ô tra cứu hồ sơ (UC20) | **BR25** | Hệ thống tải hồ sơ: Lịch sử bệnh nền, tiền sử dị ứng; Ẩn các thông tin nhạy cảm đối với nhân viên bán hàng thường |
| **4.2** | Dược sĩ | Thêm thuốc theo đơn tái khám vào giỏ hàng POS | **BR25** | Hệ thống đối chiếu hoạt chất đơn mới với danh sách dị ứng của bệnh nhân; Phát cảnh báo nếu trùng hoạt chất gây phản vệ |
| **4.3** | Khách hàng & Thu ngân | Khách hàng mang thuốc quay lại yêu cầu trả hàng và hoàn tiền (UC21) | — | Thu ngân yêu cầu xuất trình hóa đơn mua hàng hoặc quét mã barcode trên biên lai cũ |
| **4.4** | Hệ thống | Kiểm tra thời hạn đổi trả (trong vòng 48 giờ kể từ lúc xuất hóa đơn) và kiểm tra cờ thuộc nhóm bảo quản lạnh | **BR26** | Nếu là Insulin, Vắc xin, Thuốc trữ mát (2–8°C), hệ thống lập tức khóa chức năng trả hàng và đưa thông báo từ chối tuân thủ GPP |
| **4.5** | Dược sĩ | Trực tiếp kiểm tra hộp thuốc: Hộp còn nguyên vẹn, tem niêm phong chưa rách, vỉ thuốc không bị biến màu | **BR26** | Xác nhận chấp thuận nhận lại hàng trên giao diện |
| **4.6** | Thu ngân | Lập phiếu trả hàng; Thực hiện hoàn tiền mặt hoặc chuyển khoản lại cho khách qua ngân hàng | — | In phiếu hoàn trả hàng có chữ ký của Dược sĩ và Khách hàng |
| **4.7** | Hệ thống | Tự động cộng lại số lượng vào đúng Số lô (Batch No) đã xuất bán trên hóa đơn gốc | **BR11, BR26** | Đảm bảo tính nhất quán của lịch sử lô hàng; Điều chỉnh giảm doanh thu ca bán hiện tại |

---

### FLOW 5: BÁO CÁO TÀI CHÍNH, DỰ BÁO NHU CẦU AI & TUÂN THỦ CỔNG DƯỢC QG
*(FINANCIAL ANALYTICS, AI DEMAND FORECASTING & GPP REGULATORY SYNC)*

#### 5.1. Mục tiêu & Ý nghĩa nghiệp vụ
Cung cấp bức tranh toàn cảnh về sức khỏe tài chính cho Chủ nhà thuốc (doanh thu, giá vốn COGS thực tế theo lô xuất, biên lợi nhuận ròng), ứng dụng mô hình AI tiên tiến (Google Gemini AI) để dự báo nhu cầu tiêu thụ tháng tới tránh đọng vốn, và tự động liên thông dữ liệu bán lẻ lên Cổng Dược Quốc Gia (Cục Quản lý Dược - Bộ Y tế) đảm bảo nhà thuốc duy trì chứng nhận GPP.

#### 5.2. Các Use Cases & Business Rules tham gia
- **Use Cases:** UC15 (Bảng điều khiển tổng quan), UC16 (Báo cáo hiệu suất & lợi nhuận), UC17 (Dự báo doanh số AI qua Gemini API), UC25 (Đồng bộ Cổng Dược Quốc Gia).
- **Business Rules:**
  - `BR20` (Nhân viên bán hàng không thấy dữ liệu doanh thu/lợi nhuận)
  - `BR21` (COGS tính theo giá vốn thực tế lô xuất bán FEFO)
  - `BR22` (Nghiêm cấm gửi thông tin định danh cá nhân PII bệnh nhân lên dịch vụ AI)
  - `BR29` (Bắt buộc đồng bộ Cổng Dược Quốc Gia trong vòng 24 giờ)

#### 5.3. Sơ đồ luồng (Workflow Diagram - Mermaid)

```mermaid
sequenceDiagram
    autonumber
    actor Admin as Chủ nhà thuốc (Admin)
    participant Core as PharmaFlow Analytics Engine
    participant DB as Database (Logs & Batches)
    participant AI as Google Gemini AI API
    participant DAV as Cổng Dược Quốc Gia (DAV API)

    Note over Admin, DAV: GIAI ĐOẠN 1: BÁO CÁO HIỆU SUẤT & TÀI CHÍNH THỰC TẾ
    Admin->>Core: 1. Yêu cầu xem Báo cáo Lợi nhuận & Tồn kho (UC15, UC16)
    Core->>Core: 2. Xác thực Role = Admin (BR20 chặn Staff)
    Core->>DB: 3. Query doanh thu & JOIN inventory_logs lấy giá vốn lô thực tế (BR21)
    DB-->>Core: 4. Trả dữ liệu Doanh thu, COGS chính xác theo FEFO, Giá trị tồn kho
    Core-->>Admin: 5. Hiển thị Dashboard: Biểu đồ doanh thu, Top bán chạy, Tỷ suất lợi nhuận gộp

    Note over Admin, DAV: GIAI ĐOẠN 2: DỰ BÁO DOANH SỐ AI BẢO MẬT (PRIVACY-FIRST)
    Admin->>Core: 6. Yêu cầu chạy Dự báo nhu cầu thuốc tháng tới (UC17)
    Core->>DB: 7. Lấy chuỗi thời gian số lượng bán ra của Top sản phẩm
    Core->>Core: 8. Khử định danh PII: Xóa sạch Tên BN, SĐT, Bác sĩ (BR22)
    Core->>AI: 9. Gửi Prompt chứa dữ liệu thống kê số lượng + mùa vụ
    AI-->>Core: 10. Trả về kết quả dự báo sản lượng & tỷ lệ tăng trưởng dự kiến
    Core-->>Admin: 11. Trực quan hóa gợi ý nhập hàng tháng tới trên Dashboard

    Note over Admin, DAV: GIAI ĐOẠN 3: ĐỒNG BỘ TUÂN THỦ PHÁP LÝ GPP (BACKGROUND JOB)
    loop Mỗi khi có Hóa đơn bán hoặc Phiếu nhập kho
        DB->>Core: 12. Kích hoạt Event lưu giao dịch
        Core->>Core: 13. Đưa Payload vào Sync Queue (BullMQ)
        Core->>DAV: 14. Gọi API Cổng Dược Quốc Gia (Gửi hóa đơn, số lô, HSD) (UC25)
        alt Gửi thành công trong 24h (BR29)
            DAV-->>Core: 15a. Trả mã tra cứu quốc gia (DAV Transaction ID)
            Core->>DB: 16a. Đánh dấu trạng thái SYNC_SUCCESS
        else Lỗi mạng hoặc Cổng Dược bảo trì
            DAV-->>Core: 15b. Timeout / Lỗi kết nối
            Core->>Core: 16b. Kích hoạt Retry tự động (Exponential Backoff)
            Core->>DB: 17b. Cảnh báo Admin nếu quá 24h chưa đồng bộ thành công
        end
    end
```

#### 5.4. Bảng kịch bản từng bước (Step-by-Step Execution Table)

| Bước | Tác nhân | Hành động & Xử lý nghiệp vụ | Ràng buộc nghiệp vụ (BR) | Kết quả đầu ra |
| :---: | :--- | :--- | :--- | :--- |
| **5.1** | Admin | Đăng nhập tài khoản quản trị và truy cập module Báo cáo (UC15, UC16) | **BR20** | Hệ thống xác thực quyền Admin; Nếu Staff truy cập link trực tiếp sẽ bị từ chối `403 Forbidden` |
| **5.2** | Hệ thống | Tính toán chỉ số tài chính: Lấy giá bán trừ đi giá vốn nhập của đúng lô hàng FEFO đã xuất trong bảng `inventory_logs` | **BR21** | Hiển thị chính xác Giá vốn hàng bán (COGS) và Lợi nhuận gộp thực tế, không dùng giá bình quân ước lượng |
| **5.3** | Admin | Nhấn nút "Dự báo doanh số thông minh bằng AI" (UC17) | **BR22** | Hệ thống trích xuất lịch sử bán ra theo ngày/tuần của các mặt hàng chủ lực |
| **5.4** | Hệ thống | Thực hiện lớp tiền xử lý dữ liệu (Data Sanitization & Anonymization Layer) | **BR22** | Loại bỏ 100% thông tin định danh cá nhân (PII) như tên khách, địa chỉ, số điện thoại; Chỉ gửi mảng số liệu thống kê lên Google Gemini AI |
| **5.5** | Google Gemini AI | Phân tích xu hướng tiêu thụ, tính mùa vụ và phản hồi dự báo số lượng cần nhập cho chu kỳ tiếp theo | — | Biểu đồ trực quan hóa đường xu hướng dự báo và nút "Chuyển thành Đơn đặt hàng PO" |
| **5.6** | Hệ thống (Cron/Worker) | Khi có hóa đơn bán hoặc phiếu nhập mới, Background Worker tự động đóng gói payload chuẩn DAV | **BR29** | Đẩy dữ liệu lên Cổng Dược Quốc Gia thông qua API RESTful |
| **5.7** | Hệ thống | Quản lý trạng thái đồng bộ: Kiểm soát thời gian trong vòng 24 giờ | **BR29** | Lưu trạng thái `SYNC_SUCCESS` kèm mã định danh quốc gia; Bật cờ cảnh báo đỏ nếu phát sinh lỗi quá thời hạn quy định |

---

## PHẦN III: MA TRẬN PHÂN BỔ 26 USE CASES VÀO 5 MAIN FLOWS

Bảng ma trận tổng hợp chứng minh **100% Use Cases** đã được phân bổ trọn vẹn, không có Use Case nào bị cô lập:

| Use Case ID | Tên Use Case | Phân hệ tương ứng | Main Flow chính | Main Flow thứ cấp (liên kết) | Phụ trách (G3) |
| :---: | :--- | :--- | :---: | :---: | :---: |
| **UC1** | Đăng ký nhà thuốc & Tạo Admin | Phân hệ 1: Quản trị | **FLOW 1** | — | HẢO |
| **UC2** | Quản lý tài khoản & Phân quyền | Phân hệ 1: Quản trị | **FLOW 1** | FLOW 3 | HẢO |
| **UC3** | Đăng nhập hệ thống an toàn | Phân hệ 1: Quản trị | **FLOW 1** | FLOW 3, FLOW 5 | HẢO |
| **UC4** | Quản lý danh mục thuốc (Master Data) | Phân hệ 1: Quản trị | **FLOW 1** | FLOW 2, FLOW 3 | HẢO |
| **UC5** | Quản lý danh sách nhà cung cấp | Phân hệ 1: Quản trị | **FLOW 1** | FLOW 2 | HẢO |
| **UC6** | Nhập hàng mới vào kho (FEFO/Batch) | Phân hệ 3: Kho | **FLOW 2** | FLOW 5 | TRUNG |
| **UC7** | Bán hàng tại quầy POS (Barcode/Tên) | Phân hệ 2: POS | **FLOW 3** | FLOW 4 | TRUNG |
| **UC8** | Xử lý thanh toán đa phương thức | Phân hệ 2: POS | **FLOW 3** | FLOW 4 | TRUNG |
| **UC9** | Xuất hóa đơn / In biên lai | Phân hệ 2: POS | **FLOW 3** | FLOW 5 | TRUNG |
| **UC10** | Tự động trừ kho FEFO | Phân hệ 3: Kho | **FLOW 3** | FLOW 2, FLOW 4 | TRUNG |
| **UC11** | Cảnh báo tồn kho dưới ngưỡng min | Phân hệ 3: Kho | **FLOW 2** | — | TRUNG |
| **UC12** | Cảnh báo sản phẩm sắp hết hạn | Phân hệ 3: Kho | **FLOW 2** | — | HÙNG |
| **UC13** | Tạo đơn đặt hàng NCC (PO & AI) | Phân hệ 3: Kho | **FLOW 2** | FLOW 5 | HÙNG |
| **UC14** | Theo dõi trạng thái đơn hàng | Phân hệ 3: Kho | **FLOW 2** | — | HÙNG |
| **UC15** | Bảng điều khiển tổng quan (Dashboard) | Phân hệ 4: Báo cáo | **FLOW 5** | FLOW 2 | HÙNG |
| **UC16** | Báo cáo hiệu suất, lợi nhuận & tồn | Phân hệ 4: Báo cáo | **FLOW 5** | — | HÙNG |
| **UC17** | Dự báo doanh số AI (Gemini) | Phân hệ 4: Báo cáo | **FLOW 5** | FLOW 2 | HÙNG |
| **UC18** | Chuyển đổi đơn vị tính (Hộp/Vỉ/Viên) | Phân hệ 2: POS | **FLOW 3** | FLOW 1 | TÀI |
| **UC19** | Lưu trữ thông tin đơn thuốc Rx | Phân hệ 2: POS | **FLOW 3** | FLOW 5 | TÀI |
| **UC20** | Quản lý hồ sơ bệnh nhân mãn tính | Phân hệ 2: POS | **FLOW 4** | FLOW 3 | TÀI |
| **UC21** | Xử lý khách trả hàng / Hoàn tiền | Phân hệ 2: POS | **FLOW 4** | FLOW 2, FLOW 3 | TÀI |
| **UC22** | Trả hàng cho Nhà cung cấp | Phân hệ 3: Kho | **FLOW 2** | — | PHÁT |
| **UC23** | Quản lý ca làm việc & Giao ca | Phân hệ 2: POS | **FLOW 3** | — | PHÁT |
| **UC24** | Cảnh báo tương tác thuốc DDI | Phân hệ 2: POS | **FLOW 3** | — | PHÁT |
| **UC25** | Đồng bộ Cổng Dược Quốc Gia (GPP) | Phân hệ 4: Báo cáo | **FLOW 5** | FLOW 2, FLOW 3 | PHÁT |
| **UC26** | Khuyến mãi & Tích điểm thành viên | Phân hệ 2: POS | **FLOW 3** | FLOW 4 | PHÁT |

---

## PHẦN IV: MA TRẬN PHÂN BỔ 30 BUSINESS RULES VÀO 5 MAIN FLOWS

Bảng kiểm soát thực thi Business Rules trên từng luồng:

| Mã BR | Tên ngắn của Business Rule | Flow áp dụng chính | Cấp độ kiểm soát |
| :---: | :--- | :---: | :--- |
| **BR01** | Unique Tenant per Tax ID | **FLOW 1** | Database Constraint (UNIQUE) |
| **BR02** | Password Strength & Bcrypt | **FLOW 1** | UI Validation + Backend Hashing |
| **BR03** | RBAC Strict Enforcement | **FLOW 1** | Backend Middleware (JWT Role Claim) |
| **BR04** | Mandatory First-Login Password Change | **FLOW 1** | Backend Auth Guard |
| **BR05** | Auto-Lock Screen after 30 Mins | **FLOW 1** | Frontend Idle Timer |
| **BR06** | Account Lockout after 5 Fails | **FLOW 1** | Backend Redis/DB Counter |
| **BR07** | Mandatory Rx/OTC Classification | **FLOW 1** | Database Schema NOT NULL Enum |
| **BR08** | Soft Delete Only for Products | **FLOW 1** | Backend Service Pre-delete Check |
| **BR09** | Supplier Email Mandatory for PO | **FLOW 1, FLOW 2** | UI Required Field + Email Validator |
| **BR10** | Batch No & Expiry Mandatory (>=180d) | **FLOW 2** | Backend Validation Logic |
| **BR11** | FEFO Mandatory Execution | **FLOW 2, FLOW 3** | SQL Query: `ORDER BY expiry_date ASC` |
| **BR12** | Staff Cannot Modify Unit Price at POS | **FLOW 3** | UI Readonly Field + Backend Role Check |
| **BR13** | Mandatory Rx Check at POS | **FLOW 3** | UI State Guard (Disable Payment Button) |
| **BR14** | Payment Method Mandatory | **FLOW 3** | Backend Validation |
| **BR15** | Batch & Expiry on Sales Receipt | **FLOW 3** | Receipt Thermal Template / PDF Engine |
| **BR16** | Prohibition of Negative Inventory | **FLOW 2, FLOW 3** | Database CHECK Constraint (`quantity >= 0`) |
| **BR17** | Low Stock Alert at Min Threshold | **FLOW 2** | Event Listener / DB Trigger |
| **BR18** | Absolute Prohibition on Expired Drugs | **FLOW 2, FLOW 3** | Nightly Cron Job + POS Query Filter |
| **BR19** | Admin-Only PO Approval Authority | **FLOW 2** | Backend RBAC Guard |
| **BR20** | Staff Cannot View Revenue/Profit | **FLOW 5** | API Query Filter by Role |
| **BR21** | FEFO-Based Actual Cost COGS | **FLOW 5** | SQL Calculation joining `inventory_logs` |
| **BR22** | No PII to AI Cloud Services | **FLOW 5** | Data Sanitization Middleware |
| **BR23** | Inventory Stored in Smallest Base Unit | **FLOW 2, FLOW 3** | Schema Type (INTEGER Base Unit) |
| **BR24** | Prescription Attachment for Rx Sale | **FLOW 3** | Backend Validation Before Payment |
| **BR25** | Patient Health Data Protection | **FLOW 4** | Tenant Isolation + Field Masking |
| **BR26** | Drug Return & Cold Chain Restriction | **FLOW 4** | Backend Service Business Rule Validator |
| **BR27** | Open Shift Required Before POS Access | **FLOW 3** | POS Route Guard (Active Shift Check) |
| **BR28** | Pharmacist-Only DDI Override | **FLOW 3** | Modal UI Gate + Audit Trail Logging |
| **BR29** | 24-Hour GPP Sync to National Portal | **FLOW 5** | Background Job Queue (BullMQ) + Retry |
| **BR30** | No Discount on Prescription Drugs (Rx) | **FLOW 3** | Promotion Rule Engine Filter |

---

## PHẦN V: Ý NGHĨA VÀ ĐỊNH HƯỚNG CHO CÁC GIAI ĐOẠN TIẾP THEO

Tài liệu **5 Main Flows** này đóng vai trò là kim chỉ nam liên kết giữa giai đoạn **Phân tích Yêu cầu (Requirements Analysis)** và các giai đoạn tiếp theo trong SDLC:

1. **Giai đoạn Thiết kế Kiến trúc (System Architecture & DB Design):**
   - Định hình thiết kế cơ sở dữ liệu (ERD) và các bảng trung tâm (`tenants`, `users`, `products`, `inventory_batches`, `orders`, `order_items`, `shifts`, `patients`).
   - Thiết kế các Service tương ứng: `AuthService`, `InventoryService`, `POSService`, `CustomerService`, `AnalyticsService`, `SyncService`.

2. **Giai đoạn Thiết kế Giao diện (UX/UI Design):**
   - Thiết kế luồng đi màn hình (User Journey Mapping / Wireframes) bám sát 5 kịch bản End-to-End.
   - Bố trí các vị trí hiển thị cảnh báo (Cảnh báo DDI, Cảnh báo Cận date, Khóa màn hình, Modal tải đơn Rx).

3. **Giai đoạn Phát triển (Implementation & Coding):**
   - Chia nhỏ Backlog theo Sprint bám theo từng Flow nghiệp vụ hoàn chỉnh để có thể demo được sản phẩm (Product Increment).

4. **Giai đoạn Kiểm thử (Testing & QA):**
   - Thiết kế kịch bản **End-to-End (E2E) Test Scenarios** mô phỏng trọn vẹn hành trình người dùng thực tế từ Flow 1 đến Flow 5.

---

*Tài liệu được soạn thảo và chuẩn hóa bởi **Senior Business Analyst & Solution Architect** — Nhóm G3 — Dự án PharmaFlow ISP392/IS2005 FA26.*
