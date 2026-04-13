<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Trang chủ</title>

<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 mb-4 mb-lg-0">
                <span class="eyebrow">NỀN TẢNG BẤT ĐỘNG SẢN</span>
                <h1 class="hero-title">Chốt bất động sản nhanh hơn với dữ liệu rõ ràng và phụ kiện đi kèm</h1>
                <p class="hero-desc">Bản nâng cấp này không chỉ hiển thị danh sách tòa nhà từ backend hiện có mà còn thêm trang Phụ kiện, giỏ hàng và luồng đặt mua các gói bàn giao nội thất/decor cho từng dự án.</p>
                <div class="hero-actions">
                    <a class="btn btn-success btn-lg mr-3" href="<c:url value='/san-pham'/>">Xem bất động sản</a>
                    <a class="btn btn-outline-light btn-lg" href="<c:url value='/phu-kien'/>">Xem phụ kiện</a>
                </div>
                <div class="hero-stats row mt-4">
                    <div class="col-4">
                        <strong>${fn:length(featuredBuildings)}+</strong>
                        <span>Tòa nhà nổi bật</span>
                    </div>
                    <div class="col-4">
                        <strong>${fn:length(featuredAccessories)}+</strong>
                        <span>Gói bàn giao</span>
                    </div>
                    <div class="col-4">
                        <strong>24/7</strong>
                        <span>Tư vấn</span>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="hero-card">
                    <h3 class="section-card-title">Tìm kiếm nhanh bất động sản</h3>
                    <form action="<c:url value='/san-pham'/>" method="get" class="search-form-grid">
                        <div class="form-group mb-3">
                            <label>Tên tòa nhà / dự án</label>
                            <input name="name" value="${modelSearch.name}" class="form-control" placeholder="Ví dụ: Sky Center"/>
                        </div>
                        <div class="form-group mb-3">
                            <label>Quận / khu vực</label>
                            <select name="district" class="form-control">
                                <option value="">Chọn khu vực</option>
                                <c:forEach var="item" items="${districts}">
                                    <option value="${item.key}" <c:if test="${modelSearch.district == item.key}">selected</c:if>>${item.value}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group mb-3">
                            <label>Diện tích từ</label>
                            <input name="areaFrom" value="${modelSearch.areaFrom}" class="form-control" placeholder="m2"/>
                        </div>
                        <div class="form-group mb-3">
                            <label>Giá thuê đến</label>
                            <input name="rentPriceTo" value="${modelSearch.rentPriceTo}" class="form-control" placeholder="VNĐ"/>
                        </div>
                        <div class="form-group mb-3 search-full">
                            <label>Loại hình</label>
                            <div class="checkbox-group">
                                <c:forEach var="item" items="${typeCodes}">
                                    <label class="checkbox-pill">
                                        <input type="checkbox" name="typeCode" value="${item.key}">
                                        <span>${item.value}</span>
                                    </label>
                                </c:forEach>
                            </div>
                        </div>
                        <div class="search-full d-flex flex-wrap">
                            <button class="btn btn-success mr-2 mb-2" type="submit">Tìm bất động sản</button>
                            <a class="btn btn-outline-secondary mb-2" href="<c:url value='/phu-kien'/>">Khám phá phụ kiện</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="section-heading text-center">
            <span class="eyebrow text-success">NỔI BẬT</span>
            <h2>Tòa nhà đang có trong hệ thống</h2>
            <p>Danh sách dưới đây được render trực tiếp từ backend hiện tại, đồng thời đã thêm link sang trang chi tiết để xem sâu hơn.</p>
        </div>
        <div class="row">
            <c:forEach var="item" items="${featuredBuildings}">
                <div class="col-md-6 col-lg-4 mb-4">
                    <div class="property-card h-100">
                        <c:set var="buildingImageUrl" value=""/>
                        <c:if test="${not empty item.avatar}">
                            <c:choose>
                                <c:when test="${fn:startsWith(item.avatar, 'http://') || fn:startsWith(item.avatar, 'https://')}">
                                    <c:set var="buildingImageUrl" value="${item.avatar}"/>
                                </c:when>
                                <c:when test="${fn:startsWith(item.avatar, '/')}">
                                    <c:set var="buildingImageUrl" value="${pageContext.request.contextPath}${item.avatar}"/>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="buildingImageUrl" value="${pageContext.request.contextPath}/images/buildings/${item.avatar}"/>
                                </c:otherwise>
                            </c:choose>
                        </c:if>
                        <div class="property-thumb property-thumb-${item.id % 3}" <c:if test="${not empty buildingImageUrl}">style="background-image: linear-gradient(rgba(15, 23, 42, 0.14), rgba(15, 23, 42, 0.14)), url('${buildingImageUrl}'); background-size: cover; background-position: center;"</c:if>>
                            <span class="property-badge">Nổi bật</span>
                        </div>
                        <div class="property-body">
                            <h3>${item.name}</h3>
                            <p class="property-address"><i class="fa fa-map-marker"></i> ${item.address}</p>
                            <div class="property-meta">
                                <span><i class="fa fa-building"></i> ${item.numberOfBasement} tầng hầm</span>
                                <span><i class="fa fa-expand"></i> ${item.floorArea} m²</span>
                                <span><i class="fa fa-th-large"></i> ${item.rentArea}</span>
                            </div>
                            <div class="property-bottom property-bottom-stack">
                                <strong><fmt:formatNumber value="${item.rentPrice}" type="number" groupingUsed="true"/> VNĐ</strong>
                                <div class="d-flex flex-wrap mt-2">
                                    <a class="btn btn-outline-success btn-sm mr-2 mb-2" href="<c:url value='/san-pham'/>/${item.id}">Xem chi tiết</a>
                                    <a class="btn btn-light btn-sm mb-2" href="<c:url value='/phu-kien'/>?buildingId=${item.id}">Phụ kiện đi kèm</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<section class="section-block section-muted">
    <div class="container">
        <div class="section-heading text-center">
            <span class="eyebrow text-success">PHỤ KIỆN BÀN GIAO</span>
            <h2>Gợi ý phụ kiện để upsell theo từng tòa nhà</h2>
            <p>Trang mới cho phép xem sản phẩm, thêm vào giỏ hàng và đặt mua như một website bán hàng thực tế.</p>
        </div>
        <div class="row">
            <c:forEach var="item" items="${featuredAccessories}">
                <div class="col-md-6 col-lg-3 mb-4">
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
                        </div>
                        <div class="accessory-body">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <span class="mini-code">${item.productCode}</span>
                                <span class="stock-chip">Còn ${item.stock}</span>
                            </div>
                            <h3>${item.name}</h3>
                            <p class="accessory-desc">${item.shortDescription}</p>
                            <div class="accessory-meta">
                                <span><i class="fa fa-home"></i> ${empty item.buildingName ? 'Nhiều dự án' : item.buildingName}</span>
                                <span><i class="fa fa-tags"></i> ${item.room}</span>
                            </div>
                            <div class="property-bottom mt-3">
                                <strong><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/> VNĐ</strong>
                                <a href="<c:url value='/phu-kien'/>/${item.id}">Xem sản phẩm</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="text-center mt-3">
            <a class="btn btn-success btn-lg" href="<c:url value='/phu-kien'/>">Mở trang phụ kiện đầy đủ</a>
        </div>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-5 mb-4 mb-lg-0">
                <span class="eyebrow text-success">VÌ SAO BẢN NÂNG CẤP NÀY HỢP ĐỀ TÀI</span>
                <h2>Frontend đã khớp hơn với flow bán bất động sản thực tế</h2>
                <p>Không chỉ có danh sách tòa nhà, bản này còn có trang chi tiết, gợi ý phụ kiện phù hợp theo tòa nhà, giỏ hàng và bảng staff để theo dõi vận hành.</p>
            </div>
            <div class="col-lg-7">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-search"></i>
                            <h4>Trang chi tiết rõ ràng</h4>
                            <p>Mỗi tòa nhà có trang riêng, hiển thị thông tin cho thuê, người phụ trách và gợi ý phụ kiện liên quan.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-shopping-cart"></i>
                            <h4>Flow mua hàng hoàn chỉnh</h4>
                            <p>Danh sách sản phẩm, chi tiết sản phẩm, giỏ hàng, cập nhật số lượng và tạo đơn hàng đã khép kín.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-users"></i>
                            <h4>Theo dõi staff</h4>
                            <p>Admin có thêm bảng staff để biết ai đang phụ trách tòa nhà nào và khách hàng nào.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-database"></i>
                            <h4>Rõ thay đổi BE/DB</h4>
                            <p>Đã tách rõ phần cần thêm ở backend và database để em dễ trình bày khi báo cáo bài.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
