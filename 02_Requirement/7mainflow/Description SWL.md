# Mô Tả Chi Tiết 7 Luồng Hoạt Động — SWL 2.1 đến SWL 2.7

> **Dự án:** PharmaFlow — Hệ thống Quản lý Kho & Bán hàng Thông minh cho Nhà thuốc Tư nhân  
> **Mã tài liệu:** `ISP392-IS2005-G3-REQ-SWL-v1.0`  
> **Phạm vi:** Mô tả 7 luồng con của **Luồng Nghiệp vụ 2 (FLOW 2)** — Quản lý Kho, Nhập hàng, Kiểm soát FEFO & Chuỗi cung ứng  
> **Nguồn tham chiếu:**
> - `ISP392_IS2005_G3_PharmaFlow_MainFlows.md` (FLOW 2 — bảng kịch bản 2.1–2.7)
> - `ISP392_IS2005_G3_PharmaFlow_6_Workflows_Modeling.md` (WF03, WF04)
> - `PharmaFlow_5_Main_Business_Process_Flows.md` (Luồng 3: Kho & FEFO)
> - `ISP392-IS2005-G3-REQ-UCS-v1.1.md` (UC11–UC14, UC19, UC22–UC26)  
> **Ngày tạo:** 13/10/2026  
> **Phiên bản:** v1.0  

---

## Tổng Quan FLOW 2 — Quản lý Kho & Chuỗi Cung Ứng

**Mục tiêu nghiệp vụ:** Đảm bảo nhà thuốc luôn có đủ hàng bán, không bao giờ đứt gãy nguồn cung; quản lý chặt chẽ mọi lô thuốc theo **Số lô (Batch No)** và **Hạn sử dụng (Expiry Date)**; tự động phát cảnh báo khi tồn kho thấp hoặc thuốc sắp hết hạn; hỗ trợ gợi ý đơn đặt hàng thông minh; và xử lý hoàn trả thuốc lỗi/cận date cho nhà cung cấp.

**Tác nhân liên quan:**

| Tác nhân | Vai trò trong FLOW 2 |
|----------|----------------------|
| Hệ thống PharmaFlow | Tự động quét tồn kho, phát cảnh báo, sắp xếp FEFO |
| Dược sĩ (Pharmacist) | Kiểm nhận hàng, nhập kho theo lô, tạo đề xuất PO |
| Chủ nhà thuốc (Admin) | Phê duyệt đơn đặt hàng PO, quyết định trả hàng NCC |
| Gemini AI API | Gợi ý số lượng đặt hàng dựa trên dự báo nhu cầu |
| Nhà cung cấp (Supplier) | Nhận PO, giao hàng, tiếp nhận hoàn trả |
| SendGrid | Gửi email PO tới nhà cung cấp |

**Use Cases bao phủ:** UC6, UC10, UC11, UC12, UC13, UC14, UC22  
**Business Rules áp dụng:** BR10, BR11, BR16, BR17, BR18, BR19, BR23

---

## SWL 2.1 — Quét Kiểm Tra Tồn Kho & Phát Cảnh Báo Tự Động

### 2.1.1 Mô Tả Tổng Quan

**Tên luồng:** Kiểm tra tồn kho tự động và phát cảnh báo  
**Tác nhân chính:** Hệ thống PharmaFlow (tự động — không cần người kích hoạt)  
**Tác nhân nhận thông báo:** Dược sĩ, Chủ nhà thuốc (Admin)  
**Điều kiện kích hoạt:** Chạy nền liên tục (hoặc theo lịch Cron Job định kỳ)  
**Kết quả mong đợi:** Badge cảnh báo hiển thị trên giao diện; thông báo gửi đến người có trách nhiệm để ra quyết định bổ hàng hoặc xử lý thuốc cận hạn

### 2.1.2 Các Bước Thực Hiện

| STT | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------------|----------------|---------|
| 1 | Hệ thống tự động chạy truy vấn kiểm tra tồn kho | So sánh `available_quantity` của từng SKU với `min_threshold` đã cấu hình | **BR17** | Xác định danh sách SKU dưới ngưỡng tối thiểu |
| 2 | Hệ thống kiểm tra hạn sử dụng tất cả lô đang trong kho | Tính khoảng cách giữa `expiry_date` và ngày hiện tại | **BR18** | Xác định danh sách lô cận hạn (≤ 90 ngày) |
| 3 | Hệ thống tạo cảnh báo **Tồn kho thấp** (Low Stock Alert) | Gán nhãn `LOW_STOCK`, đẩy badge đỏ lên thanh điều hướng | **BR17** | Thông báo tức thì trên giao diện Admin/Dược sĩ |
| 4 | Hệ thống tạo cảnh báo **Cận hạn sử dụng** (Near-Expiry Alert) | Gán nhãn `NEAR_EXPIRY`, ưu tiên lô này trong FEFO | **BR18** | Badge cam cảnh báo; lô được đưa lên đầu hàng đợi xuất kho |
| 5 | Hệ thống gửi thông báo tới Dược sĩ và Admin | Qua kênh email/push notification đã cấu hình | **BR17, BR18** | Người có trách nhiệm nhận thông tin để hành động (→ SWL 2.2 hoặc SWL 2.7) |

### 2.1.3 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR17 — Cảnh báo tồn kho thấp:** Khi `available_quantity ≤ min_threshold`, bắt buộc phát cảnh báo. Ngưỡng này được Admin cấu hình riêng cho từng SKU.
- **BR18 — Cấm bán thuốc quá hạn:** Lô có `expiry_date ≤ ngày hiện tại` bị khóa hoàn toàn, không thể chọn trong POS. Lô cận hạn (≤ 90 ngày) được cảnh báo để ưu tiên xả hàng.

### 2.1.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| Không có SKU nào dưới ngưỡng | Không phát cảnh báo; ghi log "Tồn kho ổn định" |
| Toàn bộ lô của một SKU đã hết hạn | Phát cảnh báo khẩn cấp; khóa SKU khỏi danh sách bán |
| Mất kết nối gửi thông báo | Lưu cảnh báo vào bảng `alerts` để hiển thị khi mở lại giao diện |

---

## SWL 2.2 — Tạo Đề Xuất Đơn Đặt Hàng (Draft PO)

### 2.2.1 Mô Tả Tổng Quan

**Tên luồng:** Dược sĩ lập đề xuất đơn đặt hàng nhà cung cấp  
**Tác nhân chính:** Dược sĩ (Pharmacist)  
**Tác nhân hỗ trợ:** Hệ thống PharmaFlow, Gemini AI (tuỳ chọn)  
**Điều kiện vào:** Cảnh báo tồn kho thấp (từ SWL 2.1) hoặc Dược sĩ chủ động mở màn hình đặt hàng  
**Kết quả mong đợi:** Một bản thảo đơn đặt hàng (Draft PO) được tạo trong hệ thống, sẵn sàng chờ Admin phê duyệt

### 2.2.2 Các Bước Thực Hiện

| STT | Tác nhân | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------|----------------|----------------|---------|
| 1 | Dược sĩ | Mở màn hình **Đặt hàng nhà cung cấp** (UC13) | Hệ thống hiển thị danh sách SKU cảnh báo tồn thấp, gợi ý số lượng cần đặt | **BR17** | Dược sĩ thấy danh sách ưu tiên theo mức độ cảnh báo |
| 2 | Dược sĩ | (Tuỳ chọn) Nhấn **"Gợi ý AI"** | Hệ thống gửi chuỗi lịch sử bán hàng đã ẩn danh đến Gemini AI API | **BR22** | Gemini AI trả về dự báo nhu cầu 30 ngày và số lượng gợi ý đặt |
| 3 | Dược sĩ | Chọn nhà cung cấp cho từng mặt hàng | Kiểm tra nhà cung cấp có email và đang hoạt động | **BR09** | Liên kết NCC hợp lệ với từng dòng PO |
| 4 | Dược sĩ | Nhập hoặc điều chỉnh số lượng đặt hàng và ghi chú | Tính toán tổng giá trị PO dự kiến | — | Bản thảo PO được điền đủ thông tin |
| 5 | Dược sĩ | Nhấn **"Lưu đề xuất"** | Hệ thống tạo bản ghi PO với trạng thái `DRAFT`; ghi `created_by = pharmacist_id` | **BR19** | Draft PO xuất hiện trong danh sách chờ duyệt của Admin |

### 2.2.3 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR09 — Email NCC bắt buộc:** Nhà cung cấp phải có email hợp lệ trước khi có thể liên kết vào PO. Hệ thống chặn nếu NCC chưa có email.
- **BR19 — Chỉ Admin được gửi PO chính thức:** Dược sĩ **chỉ được tạo Draft**, không có quyền chuyển sang trạng thái `ORDERED`. Đây là điểm kiểm soát quan trọng về tài chính.
- **BR22 — Không gửi PII lên AI:** Dữ liệu gửi Gemini AI chỉ là chuỗi số lượng bán theo thời gian, không chứa tên bệnh nhân, số điện thoại, hay thông tin cá nhân.

### 2.2.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| Gemini AI không phản hồi | Bỏ qua bước gợi ý AI; Dược sĩ tự nhập số lượng thủ công |
| Nhà cung cấp chưa có email | Hệ thống báo lỗi, yêu cầu cập nhật thông tin NCC trước |
| Dược sĩ thoát giữa chừng | Draft được lưu tự động, tiếp tục được sau |

---

## SWL 2.3 — Phê Duyệt PO & Gửi Đến Nhà Cung Cấp

### 2.3.1 Mô Tả Tổng Quan

**Tên luồng:** Admin xét duyệt và gửi đơn đặt hàng chính thức  
**Tác nhân chính:** Chủ nhà thuốc (Admin)  
**Tác nhân hỗ trợ:** Hệ thống PharmaFlow, SendGrid (dịch vụ email)  
**Điều kiện vào:** Draft PO đã được Dược sĩ tạo (từ SWL 2.2)  
**Kết quả mong đợi:** PO được chuyển sang trạng thái `ORDERED`; email kèm file PO PDF gửi tới nhà cung cấp

### 2.3.2 Các Bước Thực Hiện

| STT | Tác nhân | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------|----------------|----------------|---------|
| 1 | Admin | Mở danh sách Draft PO chờ duyệt | Hiển thị tổng quan: mặt hàng, số lượng, NCC, tổng tiền dự kiến | — | Admin thấy đầy đủ thông tin để quyết định |
| 2 | Admin | Rà soát số lượng, đơn giá và nhà cung cấp | Hệ thống hiển thị lịch sử giá từ các PO trước cùng NCC để so sánh | — | Admin có cơ sở đánh giá |
| 3 | Admin | (Nếu cần) Chỉnh sửa số lượng hoặc ghi chú | Cập nhật Draft PO | — | Draft PO được điều chỉnh |
| 4 | Admin | Nhấn **"Phê duyệt & Gửi NCC"** | Kiểm tra NCC có email; tạo file PDF PO; chuyển trạng thái `DRAFT → ORDERED` | **BR19, BR09** | PO chính thức được ghi nhận trong hệ thống |
| 5 | Hệ thống | Gửi email đính kèm PO PDF qua SendGrid | Ghi timestamp gửi, tên người duyệt vào PO record | **BR09** | Nhà cung cấp nhận được đơn đặt hàng |
| 6 | Admin | (Nếu từ chối) Nhấn **"Từ chối"** và ghi lý do | Hệ thống cập nhật trạng thái `DRAFT` hoặc `REJECTED`; thông báo lại Dược sĩ | **BR19** | Dược sĩ điều chỉnh lại đề xuất |

### 2.3.3 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR19 — Chỉ Admin duyệt PO:** Đây là điểm kiểm soát tài chính bắt buộc. Không có PO nào được gửi NCC mà không qua phê duyệt Admin.
- **BR09 — Email NCC bắt buộc:** Hệ thống từ chối hoàn tất nếu NCC trong PO chưa có email. Thao tác gửi email là bằng chứng kiểm toán quan trọng.

### 2.3.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| SendGrid gặp lỗi khi gửi email | Hệ thống lưu PO trạng thái `ORDERED` nhưng gắn cờ `email_sent = false`; retry tự động; báo Admin |
| Admin từ chối toàn bộ PO | PO về trạng thái `REJECTED`; Dược sĩ nhận thông báo để điều chỉnh |
| Admin chỉnh sửa làm tăng ngân sách vượt hạn mức | Ghi log audit; Admin chịu trách nhiệm quyết định |

---

## SWL 2.4 — Theo Dõi Tiến Độ Giao Hàng

### 2.4.1 Mô Tả Tổng Quan

**Tên luồng:** Theo dõi trạng thái đơn đặt hàng từ khi gửi đến khi nhận hàng  
**Tác nhân chính:** Dược sĩ / Admin  
**Điều kiện vào:** PO đã được gửi đi (trạng thái `ORDERED`)  
**Kết quả mong đợi:** Nhà thuốc biết được tình trạng đơn hàng; chuẩn bị sẵn sàng để tiếp nhận hàng khi về

### 2.4.2 Các Bước Thực Hiện

| STT | Tác nhân | Thao tác | Hệ thống xử lý | Kết quả |
|-----|----------|----------|----------------|---------|
| 1 | Dược sĩ/Admin | Vào màn hình **Theo dõi đơn hàng** (UC14) | Hiển thị danh sách PO theo trạng thái: `ORDERED`, `DELIVERING`, `RECEIVED`, `PARTIALLY_RECEIVED` | Theo dõi tổng quan toàn bộ đơn hàng |
| 2 | Dược sĩ/Admin | Nhấn vào một PO để xem chi tiết | Hiển thị: danh sách mặt hàng, số lượng đặt, NCC, ngày gửi, tình trạng giao | Nắm rõ chi tiết từng PO |
| 3 | Dược sĩ/Admin | Cập nhật trạng thái khi xe hàng tới | Nhập ngày dự kiến giao; chuyển trạng thái `ORDERED → DELIVERING` | Hệ thống ghi nhận thời điểm hàng trong quá trình vận chuyển |
| 4 | Admin | Báo cáo NCC giao thiếu hoặc chậm | Ghi ghi chú sự cố vào PO record; đánh dấu `PARTIALLY_RECEIVED` nếu có | Lưu vết để đàm phán với NCC |
| 5 | Hệ thống | Tự động nhắc nhở nếu PO quá hạn giao | So sánh `expected_delivery_date` với ngày hiện tại | Badge cảnh báo "Quá hạn giao" xuất hiện |

### 2.4.3 Sơ Đồ Trạng Thái PO

```
DRAFT → ORDERED → DELIVERING → RECEIVED
                            ↘ PARTIALLY_RECEIVED → RECEIVED
              ↘ CANCELLED
```

### 2.4.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| NCC thông báo không thể giao | Admin cập nhật trạng thái `CANCELLED`; xem xét đặt lại với NCC khác |
| Hàng về một phần | Ghi nhận `PARTIALLY_RECEIVED`; phần còn lại tiếp tục theo dõi |
| NCC giao sai mặt hàng | Ghi chú sự cố; khởi động quy trình SWL 2.7 (Trả hàng NCC) |

---

## SWL 2.5 — Tiếp Nhận Hàng & Kiểm Nhận Lô (Goods Receipt)

### 2.5.1 Mô Tả Tổng Quan

**Tên luồng:** Dược sĩ tiếp nhận và kiểm định lô hàng thực tế  
**Tác nhân chính:** Dược sĩ (Pharmacist)  
**Điều kiện vào:** Hàng thực tế đã về tại nhà thuốc (PO trạng thái `DELIVERING`)  
**Kết quả mong đợi:** Lô hàng hợp lệ được nhập vào kho với đầy đủ thông tin; lô không đạt bị từ chối và ghi nhận nguyên nhân

### 2.5.2 Các Bước Thực Hiện

| STT | Tác nhân | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------|----------------|----------------|---------|
| 1 | Dược sĩ | Chọn PO tương ứng và mở **Phiếu nhập kho** (UC6) | Tải danh sách mặt hàng trong PO để đối chiếu | — | Form nhập kho sẵn sàng |
| 2 | Dược sĩ | Kiểm tra ngoại quan: bao bì, tem niêm phong, vỉ thuốc | Không có bước hệ thống; dược sĩ kiểm định thực tế | **BR10** | Xác nhận hàng đạt/không đạt về ngoại quan |
| 3 | Dược sĩ | Nhập **Số lô (Batch No)** và **Hạn sử dụng (Expiry Date)** | Hệ thống kiểm tra: `expiry_date - today ≥ 180 ngày` | **BR10** | Nếu HSD < 180 ngày → hệ thống **chặn nhập**, hiển thị lỗi |
| 4 | Dược sĩ | Nhập số lượng thực nhận và giá vốn nhập | Kiểm tra số lượng ≥ 0 và giá hợp lệ | **BR16** | Dữ liệu sẵn sàng để lưu vào kho |
| 5 | Hệ thống | Quy đổi số lượng về **đơn vị cơ sở nhỏ nhất** | Nhân số lượng với hệ số quy đổi đã cấu hình (Hộp → Vỉ → Viên) | **BR23** | Tồn kho lưu chính xác theo base unit |
| 6 | Hệ thống | Tạo bản ghi `inventory_batch` mới | Sắp xếp lô theo FEFO (HSD tăng dần); cập nhật `available_quantity` | **BR11** | Lô hàng xuất hiện trong danh sách tồn kho; sẵn sàng để bán |
| 7 | Dược sĩ | Xác nhận hoàn tất nhập kho | Chuyển trạng thái PO sang `RECEIVED` | — | Luồng nhập kho hoàn tất |

### 2.5.3 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR10 — Số lô & HSD bắt buộc (≥ 180 ngày):** Không được nhập bất kỳ lô thuốc nào nếu thiếu số lô, thiếu hạn sử dụng, hoặc HSD còn lại dưới 180 ngày. Đây là quy định GPP bắt buộc.
- **BR11 — FEFO (First-Expired, First-Out):** Mọi lô mới nhập được sắp xếp theo thứ tự HSD tăng dần để đảm bảo lô cận hạn được xuất trước.
- **BR16 — Cấm tồn kho âm:** Số lượng nhập phải ≥ 0; hệ thống không chấp nhận giá trị âm.
- **BR23 — Tồn kho lưu theo Base Unit:** Mọi số lượng đều được quy đổi về đơn vị nhỏ nhất (viên/gói/ml) để tránh sai số làm tròn khi tính toán.

### 2.5.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| HSD không đạt 180 ngày | Hệ thống chặn, hiển thị lỗi rõ ràng; chuyển sang SWL 2.7 (trả hàng NCC) |
| Số lô trùng với lô đã có trong kho | Hệ thống cảnh báo; Dược sĩ xác nhận có phải nhập thêm vào lô đó không |
| Số lượng thực nhận ít hơn PO | Nhập đúng số lượng thực tế; PO chuyển `PARTIALLY_RECEIVED`; phần còn lại tiếp tục theo dõi |
| Thiếu số lô trên bao bì | Dược sĩ yêu cầu NCC cung cấp giấy tờ chứng minh; không nhập kho khi chưa có |

---

## SWL 2.6 — Quy Đổi Đơn Vị & Cập Nhật Tồn Kho

### 2.6.1 Mô Tả Tổng Quan

**Tên luồng:** Hệ thống tự động quy đổi số lượng về đơn vị cơ sở và cập nhật tồn kho  
**Tác nhân chính:** Hệ thống PharmaFlow (tự động)  
**Điều kiện vào:** Dược sĩ đã nhập đầy đủ thông tin lô và số lượng (từ SWL 2.5)  
**Kết quả mong đợi:** Tồn kho được cập nhật chính xác theo đơn vị cơ sở; mọi phép tính POS sau đó đều dùng đơn vị này

### 2.6.2 Các Bước Thực Hiện

| STT | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------------|----------------|---------|
| 1 | Hệ thống nhận dữ liệu từ form nhập kho | Đọc `quantity_received` (ví dụ: 50 Hộp) và `unit_type` (Hộp) | **BR23** | Xác định loại đơn vị nhập |
| 2 | Hệ thống tra cứu bảng quy đổi của SKU | Đọc `conversion_factor`: 1 Hộp = 10 Vỉ = 100 Viên | **BR23** | Có hệ số quy đổi chính xác |
| 3 | Hệ thống tính toán số lượng base unit | `base_quantity = quantity_received × conversion_factor` (50 × 100 = 5.000 Viên) | **BR23** | Số lượng cơ sở được tính đúng, không làm tròn |
| 4 | Hệ thống ghi bản ghi `inventory_batch` | Lưu: `product_id`, `batch_no`, `expiry_date`, `on_hand_quantity = 5000`, `unit_cost` | **BR10, BR11** | Lô mới xuất hiện trong danh sách tồn kho |
| 5 | Hệ thống cập nhật `available_quantity` của SKU | Cộng thêm base quantity vào tổng tồn khả dụng | **BR16** | Tồn kho SKU tăng; cảnh báo Low Stock có thể tự động tắt nếu đã đủ ngưỡng |
| 6 | Hệ thống sắp xếp lại danh sách lô theo FEFO | `ORDER BY expiry_date ASC` | **BR11** | Lô có HSD sớm nhất luôn ở đầu danh sách xuất kho |

### 2.6.3 Ví Dụ Minh Họa

**Tình huống:** Nhập 50 hộp Paracetamol 500mg, quy đổi: 1 Hộp = 2 Vỉ = 20 Viên

```
Dữ liệu nhập:   quantity = 50, unit = "Hộp"
Hệ số quy đổi: 1 Hộp = 20 Viên
Tính toán:      base_quantity = 50 × 20 = 1.000 Viên
Lưu vào DB:     inventory_batch.on_hand_quantity = 1000
```

### 2.6.4 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR23 — Tồn kho theo Base Unit:** Lý do quan trọng: khi bán 2 Vỉ từ hộp 4 Vỉ, hệ thống cần tính đúng số lượng còn lại là 2 Vỉ × 10 Viên = 20 Viên, không thể tính theo "Hộp" được nữa. Base Unit loại bỏ hoàn toàn sai số này.
- **BR16 — Cấm tồn kho âm:** Mọi phép cộng/trừ tồn kho đều có constraint `quantity ≥ 0` ở tầng cơ sở dữ liệu.

---

## SWL 2.7 — Xử Lý Trả Hàng Nhà Cung Cấp

### 2.7.1 Mô Tả Tổng Quan

**Tên luồng:** Lập phiếu trả hàng và giảm tồn kho khi thuốc lỗi, hỏng, hoặc cận date  
**Tác nhân chính:** Dược sĩ / Admin  
**Điều kiện vào:** Phát hiện lô hàng lỗi trong quá trình nhận (SWL 2.5) HOẶC lô thuốc trong kho đã cận hạn không thể bán kịp (từ cảnh báo SWL 2.1) HOẶC có quyết định thu hồi từ Cục Quản lý Dược  
**Kết quả mong đợi:** Phiếu trả hàng NCC được tạo; tồn kho giảm đúng lô tương ứng; lịch sử lô được bảo toàn

### 2.7.2 Các Bước Thực Hiện

| STT | Tác nhân | Thao tác | Hệ thống xử lý | Ràng buộc (BR) | Kết quả |
|-----|----------|----------|----------------|----------------|---------|
| 1 | Dược sĩ/Admin | Mở màn hình **Trả hàng NCC** (UC22) | Hiển thị danh sách lô hiện có; cho phép lọc theo trạng thái `NEAR_EXPIRY`, `EXPIRED`, hoặc tìm theo Số lô | — | Giao diện sẵn sàng chọn lô cần trả |
| 2 | Dược sĩ/Admin | Chọn lô cần trả và nhập số lượng trả | Kiểm tra: `quantity_return ≤ on_hand_quantity` của lô đó | **BR16** | Xác nhận số lượng trả hợp lệ |
| 3 | Dược sĩ/Admin | Chọn **lý do trả hàng** | Các lý do: Cận hạn sử dụng / Hàng hỏng / Sai quy cách / Thu hồi theo lệnh Cục Dược | **BR18** | Lý do được lưu vào phiếu trả làm căn cứ kiểm toán |
| 4 | Dược sĩ/Admin | Xác nhận và **lưu phiếu trả hàng** | Hệ thống tạo bản ghi `goods_return`; ghi đủ: `batch_no`, `quantity`, `reason`, `created_by`, `timestamp` | — | Phiếu trả hàng được lưu trong hệ thống với đầy đủ vết kiểm toán |
| 5 | Hệ thống | Tự động **giảm tồn kho** đúng lô | Trừ `on_hand_quantity` của lô được chọn; không ảnh hưởng các lô khác | **BR16** | Tồn kho chính xác; lịch sử lô được bảo toàn hoàn toàn |
| 6 | Hệ thống | Cập nhật trạng thái lô | Nếu `on_hand_quantity = 0` sau trả → gán trạng thái `RETURNED`/`DEPLETED` | — | Lô không còn xuất hiện trong danh sách bán |
| 7 | Dược sĩ/Admin | (Tuỳ chọn) Tạo email thông báo NCC | Gửi qua SendGrid kèm thông tin phiếu trả | **BR09** | NCC nhận được thông báo và sắp xếp nhận lại hàng |

### 2.7.3 Quy Tắc Nghiệp Vụ Áp Dụng

- **BR16 — Cấm tồn kho âm:** Số lượng trả không được vượt quá số lượng hiện có trong lô. Hệ thống kiểm tra `quantity_return ≤ on_hand_quantity` trước khi cho phép thực hiện.
- **BR18 — Cấm bán thuốc quá hạn:** Nếu một lô đã vào trạng thái `EXPIRED`, nó phải được xử lý trả/hủy ngay. Không để lô hết hạn tồn tại trong hệ thống mà không có action.
- **Nguyên tắc bảo toàn lịch sử lô:** Phiếu trả hàng không xóa bản ghi `inventory_batch` mà chỉ giảm số lượng và cập nhật trạng thái. Đây là yêu cầu GPP bắt buộc — mọi lô thuốc phải có lịch sử truy vết đầy đủ từ nhập đến xuất/trả.

### 2.7.4 Luồng Ngoại Lệ

| Tình huống | Xử lý |
|------------|--------|
| Lô cần trả đã bán hết | Hệ thống thông báo `on_hand_quantity = 0`; không cần tạo phiếu trả; chỉ ghi nhận sự kiện |
| Thuốc bị thu hồi theo lệnh Cục Dược | Nhập số quyết định thu hồi vào phần ghi chú; tạo phiếu hủy thay vì phiếu trả NCC |
| NCC không đồng ý nhận lại | Ghi chú vào phiếu trả; lập biên bản hủy thuốc theo quy trình GPP |
| Lô vừa nhập (SWL 2.5) và phát hiện lỗi ngay | Tạo phiếu trả ngay sau khi nhập; đảm bảo truy vết "nhập → trả" trong cùng ngày |

---

## Tóm Tắt 7 Luồng SWL 2.1 → 2.7

```mermaid
flowchart TD
    SWL21["SWL 2.1\nQuét & Phát Cảnh Báo\nTồn thấp / Cận hạn"] 
    --> SWL22["SWL 2.2\nDược sĩ Tạo\nDraft PO"]

    SWL22 --> SWL23["SWL 2.3\nAdmin Phê Duyệt\n& Gửi PO tới NCC"]

    SWL23 --> SWL24["SWL 2.4\nTheo Dõi\nTiến Độ Giao Hàng"]

    SWL24 --> SWL25["SWL 2.5\nTiếp Nhận Hàng\n& Kiểm Nhận Lô"]

    SWL25 --> SWL26["SWL 2.6\nQuy Đổi Đơn Vị\n& Cập Nhật Tồn Kho"]

    SWL25 -->|Hàng lỗi / Cận hạn| SWL27["SWL 2.7\nTrả Hàng\nNhà Cung Cấp"]

    SWL21 -->|Cảnh báo cận hạn\nkhông thể bán kịp| SWL27
```

---

## Ma Trận Kiểm Soát — Business Rules theo SWL

| Business Rule | SWL 2.1 | SWL 2.2 | SWL 2.3 | SWL 2.4 | SWL 2.5 | SWL 2.6 | SWL 2.7 |
|---------------|:-------:|:-------:|:-------:|:-------:|:-------:|:-------:|:-------:|
| **BR09** — Email NCC bắt buộc | | ✅ | ✅ | | | | ✅ |
| **BR10** — Số lô & HSD ≥ 180 ngày | | | | | ✅ | ✅ | |
| **BR11** — FEFO | | | | | ✅ | ✅ | |
| **BR16** — Cấm tồn kho âm | | | | | ✅ | ✅ | ✅ |
| **BR17** — Cảnh báo tồn thấp | ✅ | ✅ | | | | | |
| **BR18** — Cấm bán thuốc quá hạn | ✅ | | | | | | ✅ |
| **BR19** — Chỉ Admin duyệt PO | | ✅ | ✅ | | | | |
| **BR22** — Không gửi PII lên AI | | ✅ | | | | | |
| **BR23** — Tồn kho theo Base Unit | | | | | ✅ | ✅ | |

---

## Ma Trận Tác Nhân theo SWL

| Tác nhân | SWL 2.1 | SWL 2.2 | SWL 2.3 | SWL 2.4 | SWL 2.5 | SWL 2.6 | SWL 2.7 |
|----------|:-------:|:-------:|:-------:|:-------:|:-------:|:-------:|:-------:|
| Hệ thống (Tự động) | ✅ | Hỗ trợ | ✅ | Cảnh báo | ✅ | ✅ | ✅ |
| Dược sĩ | Nhận TB | ✅ | | ✅ | ✅ | | ✅ |
| Chủ nhà thuốc (Admin) | Nhận TB | | ✅ | ✅ | | | ✅ |
| Gemini AI | | Tuỳ chọn | | | | | |
| Nhà cung cấp | | | Nhận PO | Cập nhật | Giao hàng | | Nhận trả |
| SendGrid | | | ✅ | | | | Tuỳ chọn |

---

## Use Case Coverage

| Use Case | SWL liên quan | Mô tả |
|----------|---------------|-------|
| UC6 — Nhập hàng mới vào kho | SWL 2.5, 2.6 | Kiểm nhận và ghi lô vào kho |
| UC11 — Cảnh báo tồn kho thấp | SWL 2.1 | Phát cảnh báo tự động |
| UC12 — Cảnh báo cận date 3 tháng | SWL 2.1 | Phát cảnh báo lô cận hạn |
| UC13 — Tạo đơn PO & gợi ý AI | SWL 2.2, 2.3 | Draft PO và phê duyệt |
| UC14 — Theo dõi đơn PO | SWL 2.4 | Theo dõi trạng thái giao hàng |
| UC22 — Trả hàng cho NCC | SWL 2.7 | Lập phiếu trả hàng NCC |
| UC10 — Tự động trừ kho FEFO | SWL 2.6 | Cập nhật tồn sau nhập kho |

---

*Tài liệu được soạn thảo phục vụ giai đoạn **Phân tích Yêu cầu Chi tiết** — Dự án PharmaFlow ISP392/IS2005 FA26 — Nhóm G3.*  
*Phiên bản: v1.0 | Ngày: 13/10/2026*
