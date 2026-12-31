<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thuốc — PharmaFlow</title>
    <link rel="stylesheet" href="${ctx}/css/main.css">
</head>
<body>

<%@ include file="/WEB-INF/jspf/header.jspf" %>

<section class="section">
    <div class="container">
        <div class="section-head">
            <div>
                <h2><c:choose>
                    <c:when test="${catalogTopic == 'health'}">Chăm sóc sức khỏe</c:when>
                    <c:when test="${catalogTopic == 'mother-baby'}">Mẹ &amp; Bé</c:when>
                    <c:when test="${promotionOnly}">Khuyến mãi</c:when>
                    <c:otherwise>Danh mục sản phẩm</c:otherwise>
                </c:choose></h2>
                <p class="section-sub">${total} sản phẩm phù hợp. Thuốc kê đơn và mặt hàng hạn chế chỉ dùng để tra cứu, không đặt mua trực tuyến.</p>
            </div>
        </div>

        <%-- Filter bar (GET → bookmarkable) --%>
        <form class="filter-bar" method="get" action="${ctx}/products">
            <input type="search" name="q" value="<c:out value='${param.q}'/>"
                   placeholder="Tìm theo tên, hoạt chất, nhà sản xuất…" aria-label="Tìm kiếm sản phẩm">
            <select name="category" aria-label="Danh mục">
                <option value="">Tất cả danh mục</option>
                <c:forEach var="c" items="${categories}">
                    <option value="${c.categoryId}" ${param.category == c.categoryId ? 'selected' : ''}>
                        <c:out value="${c.categoryName}"/>
                    </option>
                </c:forEach>
            </select>
            <select name="tag" aria-label="Chủ đề">
                <option value="">Tất cả chủ đề</option>
                <option value="health" ${catalogTopic == 'health' ? 'selected' : ''}>Chăm sóc sức khỏe</option>
                <option value="mother-baby" ${catalogTopic == 'mother-baby' ? 'selected' : ''}>Mẹ &amp; Bé</option>
            </select>
            <select name="type" aria-label="Loại sản phẩm">
                <option value="">Tất cả loại</option>
                <option value="KHONG_KE_DON" ${param.type == 'KHONG_KE_DON' ? 'selected' : ''}>Không kê đơn</option>
                <option value="KE_DON"       ${param.type == 'KE_DON'       ? 'selected' : ''}>Kê đơn</option>
                <option value="HAN_CHE"      ${param.type == 'HAN_CHE'      ? 'selected' : ''}>Hạn chế</option>
            </select>
            <label class="check-label">
                <input type="checkbox" name="promo" value="1" ${promotionOnly ? 'checked' : ''}>
                Đang khuyến mãi
            </label>
            <button type="submit" class="btn btn-secondary btn-sm">Lọc</button>
            <c:if test="${not empty param.q or not empty param.category or not empty param.type or not empty catalogTopic or promotionOnly}">
                <a class="btn btn-ghost btn-sm" href="${ctx}/products">Xóa bộ lọc</a>
            </c:if>
        </form>
        <c:if test="${promotionOnly}">
            <p class="field-hint">Chỉ hiển thị chương trình của cửa hàng đã có nguồn xác nhận và còn thời hạn áp dụng.</p>
        </c:if>

        <c:choose>
            <c:when test="${empty products}">
                <div class="empty-state">
                    <p>Không có sản phẩm nào phù hợp với bộ lọc.</p>
                    <a class="btn btn-ghost btn-sm" href="${ctx}/products">Duyệt tất cả</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="product-grid">
                    <c:forEach var="p" items="${products}">
                        <c:set var="product" value="${p}" scope="request"/>
                        <jsp:include page="/WEB-INF/jspf/product-card.jsp"/>
                    </c:forEach>
                </div>

                <c:if test="${pages > 1}">
                    <nav class="pager" aria-label="Trang">
                        <c:forEach var="i" begin="1" end="${pages}">
                            <c:url var="pageUrl" value="/products">
                                <c:param name="q" value="${param.q}"/>
                                <c:param name="category" value="${param.category}"/>
                                <c:param name="type" value="${param.type}"/>
                                <c:param name="tag" value="${catalogTopic}"/>
                                <c:param name="promo" value="${promotionOnly ? '1' : ''}"/>
                                <c:param name="page" value="${i}"/>
                            </c:url>
                            <a class="pager-num ${i == page ? 'current' : ''}" href="${pageUrl}">${i}</a>
                        </c:forEach>
                    </nav>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>

</body>
</html>
