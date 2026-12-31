# Mô hình sáu workflow nghiệp vụ PharmaFlow

## 1. Mục đích và phạm vi

Tài liệu này chuyển đặc tả 26 use case của PharmaFlow thành sáu workflow liên chức năng ở mức phân tích yêu cầu. Mỗi workflow mô tả hệ thống như một hộp đen, các tác nhân chính/phụ, điều kiện vào-ra, các bước được đánh số và các điểm rẽ nhánh nghiệp vụ. Chi tiết thiết kế cơ sở dữ liệu, API, màn hình và thuật toán triển khai chưa thuộc phạm vi mô hình này.

Nguồn đối chiếu:

- `02_Requirement/ISP392_IS2005_G3_PharmaFlow_UseCase_Specification.md`
- `07_Document - References/PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx`
- `02_Requirement/ISP392_IS2005_G3_PharmaFlow_MainFlows.md`
- `02_Requirement/ISP392_IS2005_G3_PharmaFlow_BusinessRules.md`

Quy ước màu dùng chung cho cả PlantUML và draw.io: hệ thống/nhiệm vụ chính `#EAF4FF`, tác nhân `#D7ECFF`, điểm quyết định `#DBEAFE`, đường nối `#1565C0`, chữ/viền đậm `#0D47A1`.

## 2. Danh mục workflow đề xuất

| Mã | Workflow | Mục tiêu nghiệp vụ | Tác nhân chính | Use case bao phủ |
|---|---|---|---|---|
| WF01 | Khởi tạo nhà thuốc, RBAC và dữ liệu gốc | Tạo tenant, tài khoản và dữ liệu đủ để vận hành | Chủ nhà thuốc, Firebase Auth | UC1–UC5 |
| WF02 | Mở ca và bán hàng POS an toàn | Bán OTC/Rx, thanh toán, in hóa đơn và cập nhật ca | Nhân viên bán hàng, Dược sĩ, Khách hàng, Barcode Scanner | UC3, UC7–UC10, UC18, UC19, UC23, UC24, UC26 |
| WF03 | Nhập kho, FEFO và cảnh báo tồn/hạn | Ghi nhận lô nhập, kiểm soát tồn khả dụng, phát cảnh báo | Dược sĩ, Chủ nhà thuốc, DAV, SendGrid | UC6, UC10–UC12, UC25 (hàng đợi đồng bộ) |
| WF04 | Thu mua, duyệt PO, nhận hàng và trả NCC | Biến cảnh báo/gợi ý thành PO có phê duyệt và xử lý ngoại lệ giao hàng | Dược sĩ, Chủ nhà thuốc, NCC/SendGrid, Gemini AI | UC13, UC14, UC17 (gợi ý), UC22 |
| WF05 | Hồ sơ bệnh nhân và đổi trả/hoàn tiền | Bảo vệ dữ liệu bệnh nhân và hoàn trả đúng lô | Khách hàng, Nhân viên, Dược sĩ | UC20, UC21 |
| WF06 | Điều hành, báo cáo, dự báo AI và GPP | Theo dõi hiệu quả, dự báo nhu cầu và đồng bộ DAV | Chủ nhà thuốc, Gemini AI, DAV | UC15–UC17, UC25 |

Các use case UC10, UC17 và UC25 xuất hiện ở nhiều workflow vì chúng là dịch vụ dùng chung/điểm tích hợp. Không xem các lần xuất hiện này là use case mới.

## 3. Chi tiết workflow ở mức phân tích

### WF01 — Khởi tạo nhà thuốc, RBAC và dữ liệu gốc

**Mục tiêu:** tạo một tenant hợp lệ, phân quyền đúng vai trò và chuẩn hóa danh mục thuốc/nhà cung cấp trước khi bán hàng.

**Điều kiện vào:** email và mã số thuế chưa tồn tại; thiết bị có Internet.

**Điều kiện ra:** tenant và Admin đã xác thực; tài khoản Staff/Pharmacist, sản phẩm Rx/OTC, đơn vị quy đổi, ngưỡng tồn và NCC đã sẵn sàng.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF01.01 | Chủ nhà thuốc | Chọn Đăng ký nhà thuốc mới và nhập thông tin cơ sở/tài khoản Admin. | Tạo yêu cầu đăng ký. |
| WF01.02 | PharmaFlow | Kiểm tra định dạng, điều khoản dữ liệu cá nhân và tính duy nhất email/mã số thuế. | Không hợp lệ thì từ chối và nêu lỗi; hợp lệ thì tiếp tục. |
| WF01.03 | PharmaFlow/Firebase Auth | Tạo tenant, Admin và gửi email/OTP xác thực. | Mật khẩu được bảo vệ; tenant chưa được vận hành trước khi xác thực. |
| WF01.04 | Chủ nhà thuốc | Xác thực email và đăng nhập. | Phiên làm việc được cấp theo vai trò Admin. |
| WF01.05 | Admin | Tạo tài khoản Dược sĩ/Nhân viên và gán quyền RBAC. | Staff không có quyền xem giá vốn/báo cáo/người dùng. |
| WF01.06 | Admin/Dược sĩ | Khai báo thuốc: tên, hoạt chất, SKU, Rx/OTC, đơn vị cơ sở và quy đổi. | Rx/OTC bắt buộc; sản phẩm đã có giao dịch chỉ được soft-delete. |
| WF01.07 | Admin | Khai báo ngưỡng tồn, thời gian cảnh báo cận hạn và hồ sơ NCC có email. | Cấu hình được dùng bởi WF03/WF04. |
| WF01.08 | PharmaFlow | Ghi audit log và hiển thị trạng thái “Sẵn sàng vận hành”. | Các workflow sau có thể bắt đầu. |

**Ngoại lệ chính:** email/mã số thuế trùng; OTP hết hạn; dữ liệu Rx/OTC hoặc email NCC bỏ trống; quyền không đủ.

**Mô hình:** [PlantUML WF01](plantuml/PharmaFlow_WF01.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF01 - Khởi tạo và RBAC`)

### WF02 — Mở ca và bán hàng POS an toàn

**Mục tiêu:** hoàn tất một giao dịch OTC/Rx có kiểm soát ca, đơn vị, tương tác thuốc, khuyến mãi và thanh toán.

**Điều kiện vào:** người dùng đã đăng nhập; sản phẩm có tồn khả dụng; ca đang mở.

**Điều kiện ra:** giao dịch, thanh toán, lô xuất FEFO, biên lai và audit log được ghi; tồn kho/ca/cảnh báo được cập nhật.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF02.01 | Nhân viên | Mở ca, khai báo tiền đầu ca và truy cập POS. | Không có ca Open thì hệ thống chặn POS. |
| WF02.02 | Nhân viên/Barcode Scanner | Quét mã hoặc tìm thuốc theo tên, chọn số lượng và đơn vị hộp/vỉ/viên. | Hệ thống quy đổi về đơn vị cơ sở; không hiển thị lô hết hạn. |
| WF02.03 | PharmaFlow | Kiểm tra tồn khả dụng, Rx/OTC, giá niêm yết và tính tạm tính. | Staff không sửa được giá. |
| WF02.04 | Nhân viên/Dược sĩ | Nếu có Rx, nhập mã/chụp đơn và thông tin bác sĩ. | Thiếu đơn hợp lệ thì khóa nút thanh toán. |
| WF02.05 | PharmaFlow/Dược sĩ | Kiểm tra DDI và tiền sử dị ứng liên quan. | Severe/Contraindicated: chỉ Dược sĩ/Admin được override kèm lý do; Staff phải bỏ thuốc. |
| WF02.06 | PharmaFlow | Áp dụng khuyến mãi/tích điểm đủ điều kiện. | Không giảm giá theo %/số tiền cho Rx. |
| WF02.07 | Nhân viên/Khách hàng | Xác nhận giỏ hàng, chọn tiền mặt, QR, thẻ hoặc ví điện tử. | Ít nhất một phương thức thanh toán được ghi nhận. |
| WF02.08 | PharmaFlow | Chốt giao dịch và trừ tồn theo FEFO, ghi lô/HSD thực tế. | Không cho phép tồn âm; tạo log COGS theo lô. |
| WF02.09 | PharmaFlow | In/gửi biên lai gồm thuốc, đơn vị, lô, HSD, số lượng, giá và hướng dẫn dùng. | Biên lai là chứng từ truy vết. |
| WF02.10 | PharmaFlow/Nhân viên | Cập nhật doanh số ca, điểm khách hàng, cảnh báo tồn thấp và hàng đợi DAV. | Ca tiếp tục phục vụ giao dịch kế tiếp. |

**Ngoại lệ chính:** không đủ tồn; lô hết hạn; Rx thiếu đơn; DDI nghiêm trọng; thanh toán thất bại; ca chưa mở.

**Mô hình:** [PlantUML WF02](plantuml/PharmaFlow_WF02.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF02 - Mở ca và POS`)

### WF03 — Nhập kho, FEFO và cảnh báo tồn/hạn

**Mục tiêu:** ghi nhận đúng lô nhập, lưu tồn theo đơn vị cơ sở nhỏ nhất và tạo cảnh báo có thể hành động.

**Điều kiện vào:** phiếu nhập/PO và NCC hợp lệ; người thực hiện là Dược sĩ/Admin.

**Điều kiện ra:** lô đã nhập, tồn được sắp theo FEFO, cảnh báo đã gửi và chứng từ vào hàng đợi đồng bộ.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF03.01 | Dược sĩ | Chọn PO/phiếu nhập và thuốc cần nhận. | Liên kết được NCC và sản phẩm. |
| WF03.02 | Dược sĩ/Barcode Scanner | Nhập hoặc quét SKU, số lô, số lượng, giá vốn, ngày nhập và HSD. | BR10: lô và HSD bắt buộc. |
| WF03.03 | PharmaFlow | Kiểm tra HSD tương lai và khoảng cách tối thiểu theo chính sách (tối thiểu 180 ngày). | Dữ liệu sai bị trả lại để sửa. |
| WF03.04 | PharmaFlow | Quy đổi số lượng về đơn vị cơ sở nhỏ nhất và tạo inventory batch. | BR23: tồn chỉ lưu ở base unit. |
| WF03.05 | PharmaFlow | Sắp xếp các lô theo HSD tăng dần và cập nhật tồn khả dụng. | Lô hết hạn không được bán. |
| WF03.06 | PharmaFlow | Đưa phiếu nhập vào hàng đợi đồng bộ DAV. | Tuân thủ thời hạn 24 giờ. |
| WF03.07 | PharmaFlow | Chạy kiểm tra tồn ≤ ngưỡng tối thiểu và HSD trong khoảng cảnh báo. | Sinh cảnh báo UC11/UC12. |
| WF03.08 | PharmaFlow/SendGrid | Hiển thị badge và gửi thông báo cho Admin/Dược sĩ/Nhân viên theo quyền. | Cảnh báo dẫn sang WF04 hoặc xử lý bán trước hạn. |

**Ngoại lệ chính:** SKU không tồn tại; trùng số lô; HSD không đạt chính sách; số lượng âm; lỗi đồng bộ DAV.

**Mô hình:** [PlantUML WF03](plantuml/PharmaFlow_WF03.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF03 - Nhập kho và FEFO`)

### WF04 — Thu mua, duyệt PO, nhận hàng và trả NCC

**Mục tiêu:** biến nhu cầu bổ sung thành PO được phê duyệt, theo dõi đến khi nhận hoặc trả hàng.

**Điều kiện vào:** cảnh báo tồn, đề xuất Dược sĩ hoặc gợi ý Gemini; NCC có email.

**Điều kiện ra:** PO được gửi/nhận và chuyển sang WF03, hoặc hàng lỗi/cận hạn được lập phiếu trả.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF04.01 | Dược sĩ/PharmaFlow | Chọn mặt hàng cảnh báo hoặc yêu cầu gợi ý bổ sung. | Tập nhu cầu được gom theo NCC. |
| WF04.02 | Gemini AI (tuỳ chọn) | Nhận chuỗi doanh số đã tổng hợp và trả về dự báo/số lượng gợi ý. | Không gửi PII bệnh nhân. |
| WF04.03 | Dược sĩ | Tạo PO Draft, điều chỉnh số lượng và ghi chú. | Dược sĩ chưa được gửi PO chính thức. |
| WF04.04 | Admin | Kiểm tra giá, NCC, ngân sách và phê duyệt PO. | Chỉ Admin chuyển Draft → Ordered. |
| WF04.05 | PharmaFlow/SendGrid | Sinh PO và gửi email tới NCC. | Ghi thời điểm gửi, người duyệt và trạng thái. |
| WF04.06 | NCC/Admin | Cập nhật Ordered → Delivering → Received hoặc báo thiếu/chậm. | Trạng thái truy vết được. |
| WF04.07 | Dược sĩ | Đối chiếu hàng nhận với PO, chuyển sang WF03 để nhập theo lô/HSD. | Sai lệch được ghi nhận. |
| WF04.08 | Admin/Dược sĩ | Với hàng cận date/hỏng/lỗi, tạo phiếu trả NCC và cập nhật tồn. | UC22; không làm mất lịch sử lô. |

**Ngoại lệ chính:** PO thiếu email NCC; Admin từ chối; NCC giao thiếu; hàng không đạt chất lượng; SendGrid/Gemini lỗi.

**Mô hình:** [PlantUML WF04](plantuml/PharmaFlow_WF04.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF04 - Thu mua và trả NCC`)

### WF05 — Hồ sơ bệnh nhân và đổi trả/hoàn tiền

**Mục tiêu:** hỗ trợ chăm sóc bệnh nhân mãn tính và xử lý trả hàng có kiểm soát chất lượng, đúng lô.

**Điều kiện vào:** khách hàng đồng ý cung cấp thông tin; giao dịch gốc có hóa đơn; người kiểm định là Dược sĩ.

**Điều kiện ra:** hồ sơ/lịch nhắc được bảo vệ; hàng hợp lệ được hoàn tiền và nhập lại đúng lô, hàng không hợp lệ bị từ chối có lý do.

Workflow này gom hai nhánh có trigger độc lập: quản lý hồ sơ/nhắc mua lại (WF05.01–WF05.03) và yêu cầu đổi trả (WF05.04–WF05.08). Một giao dịch đổi trả không bắt buộc phải tạo hồ sơ bệnh nhân trước đó.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF05.01 | Dược sĩ | Tạo/cập nhật hồ sơ bệnh nhân, dị ứng, bệnh mãn tính và đồng ý lưu trữ. | Chỉ Admin/Dược sĩ được truy cập dữ liệu sức khỏe. |
| WF05.02 | PharmaFlow | Liên kết lịch sử mua và thuốc đang dùng với hồ sơ. | Không gửi PII sang AI. |
| WF05.03 | PharmaFlow | Theo dõi ngày dự kiến hết liều và phát sinh nhắc mua lại. | Nhắc qua kênh được cấu hình. |
| WF05.04 | Khách hàng/Nhân viên | Xuất trình hóa đơn và yêu cầu trả/đổi. | Hệ thống tra giao dịch, lô và điều kiện trả. |
| WF05.05 | PharmaFlow | Kiểm tra thời hạn, loại thuốc và điều kiện cold-chain. | Thuốc chuỗi lạnh bị từ chối đổi trả. |
| WF05.06 | Dược sĩ | Kiểm tra vật lý bao bì, số lượng và nguyên trạng thuốc. | Phê duyệt hoặc từ chối kèm lý do. |
| WF05.07 | PharmaFlow | Nếu hợp lệ, hoàn tiền theo phương thức được phép và cộng lại đúng batch gốc. | Không nhập trả vào lô khác; tạo audit log. |
| WF05.08 | PharmaFlow/Nhân viên | In phiếu hoàn/đổi, cập nhật lịch sử khách hàng và tồn kho. | Báo cáo và đồng bộ DAV nhận sự kiện liên quan. |

**Ngoại lệ chính:** không tìm thấy hóa đơn; quá thời hạn trả; thiếu bao bì; hàng cold-chain; người dùng không đủ quyền.

**Mô hình:** [PlantUML WF05](plantuml/PharmaFlow_WF05.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF05 - Bệnh nhân và đổi trả`)

### WF06 — Điều hành, báo cáo, dự báo AI và GPP

**Mục tiêu:** cung cấp thông tin điều hành đáng tin cậy, dự báo nhu cầu không làm lộ dữ liệu cá nhân và hoàn thành nghĩa vụ GPP.

**Điều kiện vào:** có dữ liệu giao dịch/lô/ca; Admin đã đăng nhập.

**Điều kiện ra:** dashboard/báo cáo/dự báo được hiển thị; chứng từ được đồng bộ DAV hoặc được đánh dấu lỗi để xử lý.

| Bước | Tác nhân | Hoạt động phân tích | Kết quả/điểm kiểm soát |
|---|---|---|---|
| WF06.01 | Admin | Mở dashboard và chọn khoảng thời gian/chỉ số. | Staff chỉ thấy dữ liệu ca của mình. |
| WF06.02 | PharmaFlow | Tổng hợp doanh số, tồn thấp, cận hạn, giá trị tồn và biên lợi nhuận. | COGS lấy theo giá vốn lô FEFO thực tế. |
| WF06.03 | Admin | Xem hoặc xuất báo cáo theo sản phẩm, thời gian và lợi nhuận. | Dữ liệu có thể truy vết về giao dịch/lô. |
| WF06.04 | PharmaFlow | Ẩn danh và tổng hợp chuỗi bán hàng trước khi gọi Gemini. | Không gửi tên/SĐT/bệnh án/PII. |
| WF06.05 | Gemini AI | Trả về dự báo tháng tới và giải thích/gợi ý nhu cầu. | Kết quả chỉ là đề xuất, không tự gửi PO. |
| WF06.06 | Admin | Đánh giá gợi ý và chuyển nhu cầu phù hợp sang WF04. | Quyết định mua vẫn do người có quyền. |
| WF06.07 | PharmaFlow | Đưa hóa đơn bán, phiếu nhập và sự kiện cần thiết vào hàng đợi DAV. | Mỗi bản ghi có trạng thái đồng bộ. |
| WF06.08 | DAV/PharmaFlow | Gửi trong 24 giờ; nếu lỗi thì retry exponential backoff. | Thành công = SYNCED; quá lỗi = SYNC_FAILED và báo Admin. |

**Ngoại lệ chính:** thiếu dữ liệu; Gemini không phản hồi; DAV từ chối payload; báo cáo không đủ quyền; quá hạn đồng bộ.

**Mô hình:** [PlantUML WF06](plantuml/PharmaFlow_WF06.puml) · [IBM workflow draw.io](PharmaFlow_6_Workflows.drawio) (trang `WF06 - Báo cáo và GPP`)

## 4. Ma trận truy vết use case → workflow

| Use case | Workflow chính | Liên kết dùng chung |
|---|---|---|
| UC1–UC5 | WF01 | — |
| UC6 | WF03 | WF04.07 |
| UC7–UC10 | WF02 | WF03 cảnh báo sau bán |
| UC11–UC12 | WF03 | WF06 dashboard |
| UC13–UC14 | WF04 | WF06.06 gợi ý |
| UC15–UC16 | WF06 | — |
| UC17 | WF06 | WF04.02 |
| UC18–UC19 | WF02 | WF05 lịch sử |
| UC20–UC21 | WF05 | WF02 liên kết khách hàng |
| UC22 | WF04 | WF03 điều chỉnh tồn |
| UC23 | WF02 | — |
| UC24 | WF02 | — |
| UC25 | WF06 | WF03/WF02 hàng đợi chứng từ |
| UC26 | WF02 | WF01 cấu hình quyền |

## 5. Quyết định mô hình hóa

1. **Activity diagram PlantUML** dùng swimlane `partition` cho hành vi tuần tự và quyết định ở cấp yêu cầu; không mô tả lớp, bảng hay endpoint.
2. **IBM workflow chart draw.io** dùng các lane `Tác nhân`, `PharmaFlow`, `Dịch vụ ngoài`, task bo góc, gateway hình thoi, start/end event và đường nối xanh lam.
3. Các quy tắc bắt buộc được đặt ngay sau bước chịu tác động: FEFO/không tồn âm, Rx/đơn thuốc, DDI, quyền Admin duyệt PO, bảo vệ PII, cận hạn và đồng bộ DAV 24 giờ.
4. Các bước nối sang workflow khác được ghi rõ thay vì nhân bản logic. Ví dụ: WF04.07 chuyển sang WF03; WF06.06 chuyển sang WF04; các giao dịch WF02/WF03 đưa chứng từ vào hàng đợi WF06.

## 6. Tệp mô hình

- [PlantUML WF01](plantuml/PharmaFlow_WF01.puml)
- [PlantUML WF02](plantuml/PharmaFlow_WF02.puml)
- [PlantUML WF03](plantuml/PharmaFlow_WF03.puml)
- [PlantUML WF04](plantuml/PharmaFlow_WF04.puml)
- [PlantUML WF05](plantuml/PharmaFlow_WF05.puml)
- [PlantUML WF06](plantuml/PharmaFlow_WF06.puml)
- [IBM workflow chart sáu trang](PharmaFlow_6_Workflows.drawio)
