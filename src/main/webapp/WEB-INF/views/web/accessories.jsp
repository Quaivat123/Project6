<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Phụ kiện bàn giao</title>

<section class="page-banner accessory-banner">
    <div class="container">
        <span class="eyebrow">TRANG PHỤ KIỆN</span>
        <h1>Phụ kiện và gói decor đi kèm bất động sản</h1>
        <p>Xem sản phẩm, lọc theo phòng/khu vực, thêm giỏ hàng và tạo đơn mua hàng trực tiếp trong hệ thống.</p>
    </div>
</section>

<section class="section-block bg-white pt-4">
    <div class="container">
        <c:if test="${not empty cartMessage}">
            <div class="alert alert-success">${cartMessage}</div>
        </c:if>
        <div class="row">
            <div class="col-lg-3 mb-4">
                <div class="filter-panel filter-panel-sticky">
                    <h3 class="mb-3">Bộ lọc sản phẩm</h3>
                    <form action="<c:url value='/phu-kien'/>" method="get">
                        <div class="form-group">
                            <label>Từ khóa</label>
                            <input type="text" name="keyword" class="form-control" value="${filter.keyword}" placeholder="Tên phụ kiện, phòng, mô tả"/>
                        </div>
                        <div class="form-group">
                            <label>Danh mục</label>
                            <select name="category" class="form-control">
                                <option value="">Tất cả</option>
                                <c:forEach var="item" items="${categories}">
                                    <option value="${item}" <c:if test="${filter.category == item}">selected</c:if>>${item}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Khu vực sử dụng</label>
                            <select name="room" class="form-control">
                                <option value="">Tất cả</option>
                                <c:forEach var="item" items="${rooms}">
                                    <option value="${item}" <c:if test="${filter.room == item}">selected</c:if>>${item}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Theo tòa nhà</label>
                            <select name="buildingId" class="form-control">
                                <option value="">Tất cả tòa nhà</option>
                                <c:forEach var="item" items="${buildingOptions}">
                                    <option value="${item.key}" <c:if test="${filter.buildingId == item.key}">selected</c:if>>${item.value}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-row">
                            <div class="form-group col-6">
                                <label>Giá từ</label>
                                <input type="number" min="0" name="minPrice" class="form-control" value="${filter.minPrice}"/>
                            </div>
                            <div class="form-group col-6">
                                <label>Đến</label>
                                <input type="number" min="0" name="maxPrice" class="form-control" value="${filter.maxPrice}"/>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Sắp xếp</label>
                            <select name="sortBy" class="form-control">
                                <option value="featured" <c:if test="${filter.sortBy == 'featured' || empty filter.sortBy}">selected</c:if>>Nổi bật</option>
                                <option value="newest" <c:if test="${filter.sortBy == 'newest'}">selected</c:if>>Mới nhất</option>
                                <option value="priceAsc" <c:if test="${filter.sortBy == 'priceAsc'}">selected</c:if>>Giá tăng dần</option>
                                <option value="priceDesc" <c:if test="${filter.sortBy == 'priceDesc'}">selected</c:if>>Giá giảm dần</option>
                            </select>
                        </div>
                        <button class="btn btn-success btn-block" type="submit">Lọc sản phẩm</button>
                    </form>
                </div>
            </div>
            <div class="col-lg-9">
                <div class="d-flex justify-content-between align-items-center flex-wrap mb-3">
                    <h2 class="mb-2 mb-md-0">Danh sách phụ kiện</h2>
                    <span class="result-count">Hiển thị <strong>${fn:length(accessories)}</strong> sản phẩm</span>
                </div>
                <div class="row">
                    <c:choose>
                        <c:when test="${not empty accessories}">
                            <c:forEach var="item" items="${accessories}">
                                <div class="col-md-6 col-xl-4 mb-4">
                                    <div class="accessory-card h-100">
                                        <c:set var="itemImageUrl" value=""/>
                                        <c:if test="${not empty item.image}">
                                            <c:choose>
                                                <c:when test="${fn:startsWith(item.image, 'http://') || fn:startsWith(item.image, 'https://')}">
                                                    <c:set var="itemImageUrl" value="${item.image}"/>
                                                </c:when>
                                                <c:when test="${fn:startsWith(item.image, '/')}">
                                                    <c:set var="itemImageUrl" value="${pageContext.request.contextPath}${item.image}"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <c:set var="itemImageUrl" value="${pageContext.request.contextPath}/images/accessories/${item.image}"/>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>
                                        <c:if test="${empty itemImageUrl and item.productCode == 'PK-008'}">
                                            <c:set var="itemImageUrl" value="${pageContext.request.contextPath}/images/accessories/pk-008.png"/>
                                        </c:if>
                                        <div class="accessory-thumb accessory-thumb-${item.id % 4}" <c:if test="${not empty itemImageUrl}">style="background-image: linear-gradient(rgba(15, 23, 42, 0.12), rgba(15, 23, 42, 0.12)), url('${itemImageUrl}'); background-size: cover; background-position: center;"</c:if>>
                                            <span class="accessory-tag">${item.category}</span>
                                            <c:if test="${item.featured}">
                                                <span class="featured-badge">Hot</span>
                                            </c:if>
                                        </div>
                                        <div class="accessory-body">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <span class="mini-code">${item.productCode}</span>
                                                <span class="stock-chip ${item.stock == 0 ? 'stock-empty' : ''}">
                                                    <c:choose>
                                                        <c:when test="${item.stock == 0}">Hết hàng</c:when>
                                                        <c:otherwise>Còn ${item.stock}</c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </div>
                                            <h3>${item.name}</h3>
                                            <p class="accessory-desc">${item.shortDescription}</p>
                                            <div class="accessory-meta">
                                                <span><i class="fa fa-home"></i> ${empty item.buildingName ? 'Nhiều dự án' : item.buildingName}</span>
                                                <span><i class="fa fa-tags"></i> ${item.room}</span>
                                            </div>
                                            <div class="price-row mt-3">
                                                <strong><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/> VNĐ</strong>
                                                <c:if test="${not empty item.originalPrice}">
                                                    <small><fmt:formatNumber value="${item.originalPrice}" type="number" groupingUsed="true"/> VNĐ</small>
                                                </c:if>
                                            </div>
                                            <div class="mt-3 d-flex flex-wrap">
                                                <a class="btn btn-outline-success btn-sm mr-2 mb-2" href="<c:url value='/phu-kien'/>/${item.id}">Xem sản phẩm</a>
                                                <security:authorize access="isAuthenticated()">
                                                    <form action="<c:url value='/phu-kien/gio-hang/them'/>" method="post" class="mb-2">
                                                        <input type="hidden" name="accessoryId" value="${item.id}"/>
                                                        <input type="hidden" name="quantity" value="1"/>
                                                        <input type="hidden" name="redirectUrl" value="/phu-kien"/>
                                                        <button type="submit" class="btn btn-success btn-sm" <c:if test="${item.stock == 0}">disabled</c:if>>
                                                            <i class="fa fa-shopping-cart mr-1"></i>Thêm giỏ hàng
                                                        </button>
                                                    </form>
                                                </security:authorize>
                                                <security:authorize access="isAnonymous()">
                                                    <a class="btn btn-success btn-sm mb-2" href="<c:url value='/login?requiredPurchase'/>">
                                                        <i class="fa fa-sign-in mr-1"></i>Đăng nhập để mua
                                                    </a>
                                                </security:authorize>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12">
                                <div class="empty-box text-center">
                                    <h3>Chưa có sản phẩm phù hợp</h3>
                                    <p>Thử đổi bộ lọc hoặc thêm dữ liệu phụ kiện vào database theo file SQL mở rộng.</p>
                                    <a class="btn btn-success" href="<c:url value='/phu-kien'/>">Xem toàn bộ phụ kiện</a>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</section>
