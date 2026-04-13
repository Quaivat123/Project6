<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>${accessory.name}</title>

<c:choose>
    <c:when test="${not empty accessory}">
        <section class="page-banner accessory-banner">
            <div class="container">
                <span class="eyebrow">CHI TIẾT PHỤ KIỆN</span>
                <h1>${accessory.name}</h1>
                <p>${accessory.shortDescription}</p>
            </div>
        </section>

        <section class="section-block bg-white">
            <div class="container">
                <c:if test="${not empty cartMessage}">
                    <div class="alert alert-success">${cartMessage}</div>
                </c:if>
                <div class="row">
                    <div class="col-lg-6 mb-4 mb-lg-0">
                        <c:set var="detailImageUrl" value=""/>
                        <c:if test="${not empty accessory.image}">
                            <c:choose>
                                <c:when test="${fn:startsWith(accessory.image, 'http://') || fn:startsWith(accessory.image, 'https://')}">
                                    <c:set var="detailImageUrl" value="${accessory.image}"/>
                                </c:when>
                                <c:when test="${fn:startsWith(accessory.image, '/')}">
                                    <c:set var="detailImageUrl" value="${pageContext.request.contextPath}${accessory.image}"/>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="detailImageUrl" value="${pageContext.request.contextPath}/images/accessories/${accessory.image}"/>
                                </c:otherwise>
                            </c:choose>
                        </c:if>
                        <c:if test="${empty detailImageUrl and accessory.productCode == 'PK-008'}">
                            <c:set var="detailImageUrl" value="${pageContext.request.contextPath}/images/accessories/pk-008.png"/>
                        </c:if>
                        <div class="detail-visual accessory-thumb accessory-thumb-${accessory.id % 4}" <c:if test="${not empty detailImageUrl}">style="background-image: linear-gradient(rgba(15, 23, 42, 0.12), rgba(15, 23, 42, 0.12)), url('${detailImageUrl}'); background-size: cover; background-position: center;"</c:if>>
                            <span class="accessory-tag">${accessory.category}</span>
                            <span class="featured-badge">${accessory.room}</span>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="content-card h-100">
                            <div class="mini-code mb-2">Mã sản phẩm: ${accessory.productCode}</div>
                            <h2>${accessory.name}</h2>
                            <p class="accessory-desc">${accessory.description}</p>
                            <div class="spec-grid compact-grid mt-4 mb-4">
                                <div class="spec-item"><span>Danh mục</span><strong>${accessory.category}</strong></div>
                                <div class="spec-item"><span>Khu vực dùng</span><strong>${accessory.room}</strong></div>
                                <div class="spec-item"><span>Tòa nhà gợi ý</span><strong><c:out value="${empty accessory.buildingName ? 'Nhiều dự án' : accessory.buildingName}"/></strong></div>
                                <div class="spec-item"><span>Tồn kho</span><strong>${accessory.stock}</strong></div>
                            </div>
                            <div class="price-row mb-4">
                                <strong><fmt:formatNumber value="${accessory.price}" type="number" groupingUsed="true"/> VNĐ</strong>
                                <c:if test="${not empty accessory.originalPrice}">
                                    <small><fmt:formatNumber value="${accessory.originalPrice}" type="number" groupingUsed="true"/> VNĐ</small>
                                </c:if>
                            </div>
                            <security:authorize access="isAuthenticated()">
                                <form action="<c:url value='/phu-kien/gio-hang/them'/>" method="post" class="cart-inline-form">
                                    <input type="hidden" name="accessoryId" value="${accessory.id}"/>
                                    <input type="hidden" name="redirectUrl" value="/phu-kien/${accessory.id}"/>
                                    <div class="form-row align-items-end">
                                        <div class="col-sm-4 mb-3">
                                            <label>Số lượng</label>
                                            <input type="number" min="1" max="${accessory.stock}" name="quantity" class="form-control" value="1"/>
                                        </div>
                                        <div class="col-sm-8 mb-3">
                                            <button type="submit" class="btn btn-success btn-lg btn-block" <c:if test="${accessory.stock == 0}">disabled</c:if>>
                                                <i class="fa fa-shopping-cart mr-2"></i>${accessory.stock == 0 ? 'Hết hàng' : 'Thêm vào giỏ hàng'}
                                            </button>
                                        </div>
                                    </div>
                                </form>
                            </security:authorize>
                            <security:authorize access="isAnonymous()">
                                <a class="btn btn-success btn-lg btn-block" href="<c:url value='/login?requiredPurchase'/>">
                                    <i class="fa fa-sign-in mr-2"></i>Đăng nhập để mua hàng
                                </a>
                            </security:authorize>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block section-muted">
            <div class="container">
                <div class="section-heading text-center">
                    <span class="eyebrow text-success">SẢN PHẨM LIÊN QUAN</span>
                    <h2>Gợi ý thêm để chốt gói bàn giao</h2>
                </div>
                <div class="row">
                    <c:forEach var="item" items="${relatedAccessories}">
                        <c:if test="${item.id != accessory.id}">
                            <div class="col-md-6 col-lg-3 mb-4">
                                <div class="accessory-card h-100">
                                    <div class="accessory-thumb accessory-thumb-${item.id % 4}">
                                        <span class="accessory-tag">${item.category}</span>
                                    </div>
                                    <div class="accessory-body">
                                        <h3>${item.name}</h3>
                                        <p class="accessory-desc">${item.shortDescription}</p>
                                        <div class="property-bottom mt-3">
                                            <strong><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/> VNĐ</strong>
                                            <a href="<c:url value='/phu-kien'/>/${item.id}">Xem sản phẩm</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:when>
    <c:otherwise>
        <section class="section-block bg-white">
            <div class="container">
                <div class="empty-box text-center">
                    <h3>Không tìm thấy sản phẩm</h3>
                    <a class="btn btn-success" href="<c:url value='/phu-kien'/>">Quay lại danh sách phụ kiện</a>
                </div>
            </div>
        </section>
    </c:otherwise>
</c:choose>
