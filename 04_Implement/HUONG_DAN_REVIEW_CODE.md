# Hướng dẫn trình bày code PharmaFlow trước giáo viên

Tài liệu được đối chiếu với mã nguồn trong `E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main` ngày 31/10/2026. Phạm vi đọc sâu: danh mục sản phẩm, đăng nhập, CRUD danh mục, checkout và webhook SePay. Không phải kết luận đã audit toàn bộ hệ thống.

## 1. Bài mở đầu khoảng 30 giây

“Dự án của nhóm em là ứng dụng quản lý nhà thuốc và bán hàng trực tuyến, dùng Java Servlet/JSP trên Tomcat, kết nối MySQL bằng JDBC. Giao diện được viết bằng JSP kết hợp HTML, CSS, JSTL và một số JavaScript. Servlet nhận HTTP request và điều phối xử lý; DAO chạy SQL; Model mang dữ liệu; JSP sinh HTML trả về trình duyệt. Dự án chưa tách Service layer riêng, một phần nghiệp vụ nằm trong Servlet và các DAO transaction.”

Không giới thiệu dự án là Spring Boot, Hibernate/JPA hoặc ứng dụng React: các luồng được đọc ở đây không dùng các công nghệ đó.

## 2. Nhìn một request qua toàn bộ các lớp

```text
Người dùng nhập form / bấm link
  → Browser gửi HTTP GET hoặc POST
  → Tomcat chọn Servlet theo @WebServlet
  → CharacterEncodingFilter đặt UTF-8, rồi chain.doFilter()
  → Servlet đọc tham số, kiểm tra dữ liệu/quyền và gọi DAO
  → DAO dùng DBContext để mở JDBC Connection
  → PreparedStatement thực thi SQL trên MySQL
  → ResultSet được chuyển thành Model / List<Model>
  → Servlet đặt request attributes
  → forward đến JSP dưới WEB-INF/views
  → JSP/JSTL sinh HTML; browser hiển thị HTML/CSS
```

Filter chạy trước phần xử lý Servlet trong chuỗi request. JSP chạy ở server; trình duyệt nhận HTML đã sinh, không nhận mã Java DAO hoặc JDBC credentials.

| Thành phần | Đường dẫn trong dự án | Câu giải thích |
|---|---|---|
| View | web/WEB-INF/views/*.jsp | Nhận dữ liệu và sinh giao diện |
| Fragment | web/WEB-INF/jspf/ | Header, footer, product card dùng lại |
| CSS / JavaScript | web/css/main.css, web/js/payment-status.js | Định dạng giao diện / hành vi phía browser |
| Controller | src/java/controller/ | Chọn hành động và điều phối request |
| DAO | src/java/dao/ | SQL, JDBC và một số transaction nghiệp vụ |
| Model | src/java/model/ | Biểu diễn dữ liệu bằng đối tượng Java |
| DBContext | src/java/db/DBContext.java | Tạo Connection và đóng tài nguyên JDBC |
| Filter | src/java/filter/CharacterEncodingFilter.java | Đặt UTF-8 cho request/response |
| Cấu hình web | web/WEB-INF/web.xml | Welcome page, lỗi 404/500, cấu hình JSP |

## 3. Luồng nên trình bày đầu tiên: tìm kiếm sản phẩm

### Bước 1 — Form HTML gửi gì?

Mở [products.jsp](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/web/WEB-INF/views/products.jsp:31>).

```jsp
<form class="filter-bar" method="get" action="${ctx}/products">
    <input type="search" name="q" ...>
    <select name="category" ...>
```

Giải thích từng phần:

- `action`: địa chỉ nhận request; ở đây là Servlet `/products`.
- `method="get"`: tìm kiếm/đọc dữ liệu; tham số có thể nằm trên URL.
- `name="q"`: khóa gửi về server. `id` chủ yếu định danh phần tử cho label/JS; không thay thế `name`.
- `${ctx}` lấy context path, ví dụ `/Pharma_Flow`; giúp URL hoạt động trong context triển khai của ứng dụng.
- Ví dụ nhập `para`: request dạng `/Pharma_Flow/products?q=para`. Có thể thêm `category`, `type`, `tag`, `promo`, `page`.

Lời nói: “Tên tham số phía form và tên trong getParameter phải khớp nhau. Ở đây ô tìm kiếm có name q nên Servlet đọc getParameter q.”

### Bước 2 — URL đi vào Servlet nào?

Mở [ProductServlet.java](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/ProductServlet.java:21>).

`@WebServlet` ánh xạ cả `/products` và `/products/*`. `doGet()` kiểm tra `getPathInfo()`:

- `/products`: gọi `handleCatalog()`.
- `/products/5`: lấy phần ID và gọi `handleDetail()`; ID không hợp lệ hoặc không thấy sản phẩm thì trả 404.

Trong `handleCatalog()` ở dòng 38:

1. Đọc `q`, `category`, `type`, `tag`, `promo`, `page`.
2. Chuẩn hóa chuỗi, parse ID, giới hạn tag vào `health` hoặc `mother-baby`.
3. `countCatalog(...)` lấy tổng số sản phẩm theo bộ lọc.
4. Tính tổng trang và điều chỉnh trang yêu cầu vào phạm vi hợp lệ.
5. `findCatalog(...)` lấy danh sách trang hiện tại, mỗi trang 12 sản phẩm.
6. Đặt các attribute: `products`, `categories`, `total`, `page`, `pages`...
7. `forward()` đến `/WEB-INF/views/products.jsp`.

Ví dụ có 25 sản phẩm: `(25 + 12 - 1) / 12 = 3` trang bằng phép chia nguyên. Trang 2 có `offset = (2 - 1) * 12 = 12`, bỏ qua 12 kết quả đầu.

### Bước 3 — DAO tạo và thực thi SQL

Mở [ProductDAO.java](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:137>).

`findCatalog(...)` dùng SQL có các bảng:

- `products p`: thông tin sản phẩm.
- `categories c`: tên/trạng thái danh mục.
- `product_catalog_details m`: ảnh, nguồn thông tin, chủ đề, dữ liệu khuyến mại.
- `inventory_batches b`: số lượng theo lô.

`LEFT JOIN` cho phép giữ sản phẩm khi không có bản ghi tương ứng ở bảng phụ, nhưng điều kiện `WHERE` vẫn quyết định bản ghi nào được trả về. Không khẳng định mọi LEFT JOIN luôn giữ lại tất cả sản phẩm.

Các điểm cần chỉ trong code:

- `appendCatalogFilters(...)`: thêm điều kiện; dùng chung cho đếm và lấy danh sách để phân trang nhất quán.
- `CATALOG_VISIBLE`: sản phẩm và danh mục phải hoạt động; được bán online hoặc được đánh dấu hiển thị trong catalog.
- `bindCatalogFilters(...)` ở dòng 267: bind từ khóa, category, loại sản phẩm vào placeholder `?`.
- Từ khóa được tạo thành `%keyword%`, bind ba lần để tìm trong tên, hoạt chất hoặc nhà sản xuất.
- `LIMIT ? OFFSET ?`: phân trang ở database.
- `statement.executeQuery()`: thực thi SELECT, trả về ResultSet.
- `while (resultSet.next())`: đọc từng dòng.
- `getFromResultSet(...)`: chuyển một dòng thành `Product`.

Ví dụ SQL rút gọn để giải thích cơ chế bind, không phải nguyên văn truy vấn đầy đủ:

```java
String sql = "SELECT ... FROM products p WHERE p.product_name LIKE ?";
PreparedStatement ps = connection.prepareStatement(sql);
ps.setString(1, "%para%");
ResultSet rs = ps.executeQuery();
```

“Em truyền giá trị người dùng bằng setString/setLong thay vì nối trực tiếp vào câu SQL. Phần cấu trúc câu SQL động trong luồng này do chương trình kiểm soát.”

### Bước 4 — Connection được tạo ở đâu?

Mở [DBContext.java](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/db/DBContext.java:27>).

- JDBC URL hiện trỏ tới MySQL `127.0.0.1:3306/pharmaflow2`.
- Constructor gọi `Class.forName("com.mysql.cj.jdbc.Driver")` để nạp driver; chưa mở Connection ở constructor.
- `getConnection()` gọi `DriverManager.getConnection(DB_URL, DB_USER, DB_PWD)`.
- Các DAO kế thừa DBContext và gọi phương thức này.
- `closeResources()` đóng ResultSet → PreparedStatement → Connection; thường được gọi trong `finally` của DAO đọc/CRUD.
- Các DAO transaction có Connection cục bộ và cơ chế đóng/rollback riêng; không nói mọi DAO đều chỉ dựa vào closeResources().

“Connection là kết nối tới database. PreparedStatement mang SQL và tham số. ResultSet là tập kết quả SELECT. Đây là ba đối tượng khác nhau.”

### Bước 5 — ResultSet trở thành dữ liệu HTML thế nào?

Mở [ProductDAO.getFromResultSet](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/ProductDAO.java:41>), rồi quay lại [ProductServlet](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/ProductServlet.java:64>).

```text
rs.getString("product_name")
  → p.setProductName(...)
  → List<Product>
  → req.setAttribute("products", danhSach)
  → products.jsp: <c:forEach var="p" items="${products}">
```

JSP đặt từng `p` vào request attribute `product` rồi include product card. Trong [product-card.jsp](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/web/WEB-INF/jspf/product-card.jsp:34>):

```jsp
<c:out value="${product.productName}"/>
```

`${product.productName}` dùng getter `getProductName()`. `c:out` mặc định escape ký tự XML/HTML khi xuất dữ liệu. `fmt:formatNumber` định dạng giá hiển thị; không tính lại tiền đơn hàng.

Giá trị `availableQuantity` là dữ liệu tính từ tổng `on_hand_quantity - reserved_quantity` của lô hợp lệ; không phải cột thật trong bảng products. Điều kiện lô nằm ở `InventoryDAO.ALLOCATABLE`: trạng thái `CO_SAN`/`SAP_HET_HAN` và `expiry_date > CURDATE()`. Theo điều kiện hiện tại, lô hết hạn ngay ngày hôm nay bị loại.

`Product.isPurchasable()` yêu cầu được bán online, loại `KHONG_KE_DON`, và còn hàng. JSP dùng nó để bật/tắt nút mua. Backend vẫn kiểm tra lại khi đặt hàng; sửa HTML để bật nút không được coi là đủ điều kiện mua.

## 4. Luồng đăng nhập

Mở theo thứ tự:

1. [login.jsp:33](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/web/WEB-INF/views/auth/login.jsp:33>): POST `/authen?action=login`, gửi `identifier`, `password`.
2. [AuthenController.handleLogin:171](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/AuthenController.java:171>): kiểm tra rỗng và tìm user.
3. [UserDAO.findByIdentifier:48](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/UserDAO.java:48>): JOIN users/roles, tìm theo email hoặc username, hai placeholder bind cùng identifier.
4. [PasswordUtil.java](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/util/PasswordUtil.java>): verify mật khẩu với dữ liệu lưu theo dạng salt:hash.
5. Quay lại controller: kiểm tra tài khoản hoạt động, lưu `currentUser`, `currentUserRole` trong session, redirect theo role ở `targetFor()`.

Lời nói: “Database trả về user và password hash. Việc kiểm tra mật khẩu diễn ra trong PasswordUtil, không phải SELECT với mật khẩu rõ. Session giúp các request sau nhận ra người dùng đã đăng nhập.”

Các nhánh nên biết:

- Sai dữ liệu: đặt `error`, forward lại login.jsp.
- Khách hàng chưa hoạt động: chuyển sang luồng xác minh email.
- Tài khoản nội bộ bị ngừng hoạt động: từ chối đăng nhập.
- `CHU_QUAN_QUAN_TRI` → admin; `NHAN_VIEN` → staff; `NHAN_VIEN_GIAO_HANG` → shipper; khách hàng → home.
- Logout gọi `session.invalidate()`.

Không nói POST tự mã hóa mật khẩu. `type="password"` chỉ che ký tự trên giao diện; bảo vệ dữ liệu truyền cần HTTPS. PasswordUtil hiện dùng salted SHA-256, không phải BCrypt, Argon2 hay mã hóa có thể giải mã.

## 5. Luồng ghi dữ liệu dễ trình bày: thêm danh mục

1. [category-form.jsp:30](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/web/WEB-INF/views/admin/category-form.jsp:30>): form POST `/admin?action=category-create`, `categoryName`, `description`.
2. [AdminServlet.doPost:85](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:85>): gọi `requireAdmin()` trước khi điều phối action.
3. [handleCategoryCreate:210](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/AdminServlet.java:210>): trim, validate tên bắt buộc/tối đa 150 ký tự, kiểm tra tên trùng bằng `existsByName()`.
4. Có lỗi: đặt `errors` và giá trị đã nhập, forward lại form.
5. Hợp lệ: gọi [CategoryDAO.create:137](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/CategoryDAO.java:137>).
6. DAO chạy INSERT bằng `executeUpdate()`, lấy ID bằng `getGeneratedKeys()`.
7. Controller redirect sang danh sách; GET tiếp theo đọc lại dữ liệu để hiển thị.

```sql
INSERT INTO categories (category_name, description, status)
VALUES (?, ?, 'HOAT_DONG');
```

“required và maxlength trên HTML hỗ trợ người dùng nhập đúng. Backend vẫn phải validate vì client có thể bỏ qua HTML hoặc tự gửi request.”

Sửa danh mục dùng UPDATE. Xóa danh mục là xóa mềm: `UPDATE categories SET status='NGUNG_HOAT_DONG' WHERE category_id=?`, không DELETE bản ghi. Dữ liệu sản phẩm liên quan và lịch sử vẫn được giữ.

**Điểm cần thừa nhận khi review:** hiện `handleCategoryCreate()` bỏ qua ID trả về từ `dao.create()` rồi redirect `ok=created`; DAO trả -1 khi lỗi. Do đó có thể báo thành công dù INSERT thất bại. Update cũng chưa dùng số dòng cập nhật để quyết định thông báo. Hướng sửa là kiểm tra kết quả DAO và trả thông báo đúng; tài liệu này chỉ chỉ ra vấn đề, chưa sửa mã nguồn.

## 6. Luồng nâng cao: checkout và thanh toán

[checkout.jsp:79](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/web/WEB-INF/views/customer/checkout.jsp:79>) gửi POST `/orders?action=place`, dữ liệu giao hàng, `checkoutToken` và `paymentMethod`.

[OnlineOrderServlet.handlePlace:232](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/OnlineOrderServlet.java:232>) kiểm tra token trong session và bỏ token sau khi nhận, validate giao hàng, chỉ chấp nhận COD hoặc `CHUYEN_KHOAN_SEPAY`. Giá trị SePay được ánh xạ sang phương thức lưu DB `THANH_TOAN_TRUC_TUYEN`. VNPAY không được dùng để tạo checkout mới.

[OnlineOrderDAO.placeOrder:253](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/OnlineOrderDAO.java:253>) thực hiện trong một JDBC transaction:

1. `setAutoCommit(false)`.
2. Khóa giỏ và sản phẩm bằng `SELECT ... FOR UPDATE`.
3. Đọc lại trạng thái/loại/giá từ database; tính tổng bằng BigDecimal, không tin giá từ browser.
4. Khóa và phân bổ lô theo FEFO: hết hạn trước được ưu tiên; thiếu tồn thì rollback.
5. Tạo order, items, reservations, ghi movement; tăng `reserved_quantity`, chưa trừ `on_hand_quantity`.
6. Nếu QR: tạo online_payments provider SEPAY trong cùng transaction.
7. Chuyển giỏ thành đơn rồi commit. Lỗi hoặc không đủ điều kiện thì rollback theo nhánh xử lý.

Lời nói: “Các bảng phải nhất quán. Nếu đã tạo đơn nhưng giữ kho lỗi, transaction giúp hoàn tác thay vì để đơn dở dang. Khóa dòng giúp điều phối các checkout đồng thời; backend đọc lại giá để tránh tin dữ liệu do client sửa.”

SePay thông báo theo luồng độc lập:

```text
SePay → POST /payment/sepay/webhook
      → SePayWebhookServlet kiểm tra HMAC trên raw body + timestamp
      → kiểm tra mã PFSP, tài khoản, ngân hàng, chiều tiền vào, dữ liệu sự kiện
      → SePayPaymentDAO.confirmTransfer kiểm tra số tiền và trạng thái DB
      → khóa sự kiện / khóa dòng, cập nhật payment + order trong transaction
      → browser polling đọc trạng thái đã lưu để cập nhật giao diện
```

Mở [SePayWebhookServlet.java:20](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/controller/SePayWebhookServlet.java:20>) và [SePayPaymentDAO.java:18](<E:/FA26_ISP392_IS2005_G3/05_Development/Pharma_Flow-main/src/java/dao/SePayPaymentDAO.java:18>).

Không dùng nút xác nhận của khách hoặc ảnh chuyển khoản để tự ghi đã thanh toán. Webhook thành công không đồng nghĩa đã giao hàng/xuất kho. JSON `success:true` có thể chỉ xác nhận đã nhận thông báo; một số sự kiện được bỏ qua hoặc cần đối soát, nên phải đọc trạng thái database để kết luận đã trả tiền.

## 7. Những câu hỏi thường gặp và câu trả lời ngắn

| Giáo viên hỏi | Cách trả lời |
|---|---|
| Vì sao JSP nằm trong WEB-INF? | Browser không truy cập trực tiếp như trang công khai; Servlet kiểm soát luồng rồi forward nội bộ. |
| Servlet mapping ở đâu? | Chủ yếu ở @WebServlet; web.xml hiện cấu hình welcome file, lỗi, JSP encoding. |
| request parameter và attribute khác nhau? | Parameter là dữ liệu request gửi lên; attribute là dữ liệu server gắn vào request để xử lý/render. |
| Request và session khác nhau? | Request sống trong một lượt xử lý; session duy trì giữa nhiều request, dùng cho currentUser. |
| forward và redirect khác gì? | Forward xử lý tiếp nội bộ trên cùng request, giữ attributes; redirect yêu cầu browser gửi request mới, URL thay đổi, request attributes cũ không tự đi theo. |
| Vì sao dùng redirect sau POST? | Chuyển sang trang GET để refresh thông thường không lặp POST; vẫn cần kiểm soát gửi lặp ở backend cho nghiệp vụ quan trọng. |
| executeQuery và executeUpdate? | SELECT dùng executeQuery trả ResultSet; INSERT/UPDATE/DELETE thường dùng executeUpdate trả số dòng ảnh hưởng. |
| Model có gọi DB không? | Product/User giữ dữ liệu và có một số getter/logic dẫn xuất; DAO chịu trách nhiệm JDBC. |
| PreparedStatement có tác dụng gì? | Tách dữ liệu tham số khỏi cấu trúc SQL trong các truy vấn đã bind; không có nghĩa mọi SQL động trong toàn dự án tự động an toàn. |
| Vì sao vẫn validate phía server? | Client có thể tự sửa HTML, hidden field hoặc gửi HTTP trực tiếp. |
| Chỉ ẩn nút admin đã đủ chưa? | Chưa; requireAdmin kiểm tra session và role khi xử lý GET/POST. |
| Vì sao có countCatalog và findCatalog? | Một hàm lấy tổng để tính trang; một hàm lấy dữ liệu của trang hiện tại. |
| Vì sao BigDecimal? | Tiền cần phép tính thập phân chính xác; checkout hiện dùng BigDecimal để tính tổng. |
| Vì sao còn hàng hiển thị nhưng checkout vẫn báo thiếu? | Tồn có thể đổi giữa lúc xem và lúc đặt; phải đọc và khóa dữ liệu lại trong transaction. |
| Có Service layer không? | Chưa tách lớp riêng; nghiệp vụ đang nằm trong Servlet và DAO, nhất là DAO transaction. |
| Dự án đã test thế nào? | Lần chạy 31/10 có 269 mục riêng biệt pass qua 7 lượt test gốc: 29 unit/240 integration theo suite. Có MySQL TEMPORARY, HTTP gateway và DOM mô phỏng. Chưa đo code coverage hay chạy E2E toàn hệ thống. |

## 8. Các điểm hạn chế nên chủ động nói đúng

- DBContext còn cấu hình credentials trực tiếp trong mã, và mở Connection bằng DriverManager mỗi lần; chưa dùng connection pool ở phần này.
- PasswordUtil hiện là salted SHA-256; chính chú thích mã nguồn cũng ghi nhận giới hạn và dự kiến chuyển BCrypt/Argon2. Không quảng bá là đã dùng thuật toán đó.
- Không suy ra có CSRF protection toàn hệ thống chỉ từ checkoutToken; form category đã đọc chưa có token tương ứng.
- DAO đọc ở nhiều nơi catch SQLException rồi trả danh sách rỗng/null/0, nên UI có thể khó phân biệt không có dữ liệu với database lỗi.
- Controller CRUD danh mục chưa kiểm tra kết quả ghi DB trước khi báo thành công.
- Test hiện có tập trung thanh toán/catalog và các thành phần liên quan; PASS 100% không phải coverage 100%.

## 9. Kịch bản 12–15 phút

| Thời lượng | Việc làm |
|---|---|
| 0–1 phút | Nêu bài toán, công nghệ, sơ đồ JSP–Servlet–DAO–DB. |
| 1–6 phút | Demo tìm sản phẩm; mở form → Servlet → DAO → DBContext → mapper → JSP card. |
| 6–8 phút | Đi qua login: form → user query → verify hash → session/role. |
| 8–11 phút | Thêm danh mục: quyền → validate → INSERT → redirect → list. |
| 11–13 phút | Nếu được hỏi nghiệp vụ khó: checkout transaction, giữ kho, giá từ DB. |
| 13–15 phút | Nêu kiểm thử đã chạy, giới hạn và 1–2 hướng cải tiến. |

Nên đặt breakpoint tại ProductServlet.handleCatalog, ProductDAO.findCatalog và getFromResultSet. Watch `q`, `catId`, `page`, `total`, SQL và danh sách kết quả. Với login chỉ quan sát identifier, user status/role và luồng xử lý; tránh chiếu mật khẩu hoặc giá trị hash/secret lên màn hình.

Nếu DB lỗi khi demo: kiểm tra MySQL service/cổng → tên schema trong DBContext → JDBC JAR → log SQLException. Nếu HTTP 404: kiểm tra context path và @WebServlet. Nếu trang trống: kiểm tra điều kiện hoạt động/hiển thị và request attributes. Nếu lỗi tiếng Việt: kiểm tra Filter và encoding JSP.

## 10. Một đoạn trình bày có thể luyện nói

“Em chọn chức năng tìm sản phẩm để minh họa luồng dữ liệu. Form này dùng GET, gửi từ khóa bằng tham số q tới đường dẫn products. Tomcat ánh xạ đường dẫn vào ProductServlet. Servlet đọc và chuẩn hóa tham số, gọi DAO để đếm tổng và lấy danh sách phân trang. DAO mở kết nối qua DBContext, tạo PreparedStatement, bind tham số rồi executeQuery. Mỗi dòng ResultSet được chuyển thành Product. Danh sách quay về Servlet, được gắn vào request bằng tên products và forward đến JSP. JSP lặp danh sách bằng JSTL, đọc getter của Model rồi sinh HTML cho browser. Như vậy giao diện không trực tiếp kết nối MySQL, và dữ liệu luôn đi qua lớp xử lý phía server.”
