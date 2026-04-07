<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Trang chủ</title>

<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 mb-4 mb-lg-0">
                <span class="eyebrow">NỀN TẢNG BẤT ĐỘNG SẢN</span>
                <h1 class="hero-title">Tìm bất động sản phù hợp nhanh hơn, rõ thông tin hơn</h1>
                <p class="hero-desc">Khám phá danh sách tòa nhà, văn phòng và mặt bằng cho thuê với dữ liệu được lấy trực tiếp từ hệ thống backend em đã xây dựng.</p>
                <div class="hero-actions">
                    <a class="btn btn-success btn-lg mr-3" href="<c:url value='/san-pham'/>">Xem danh sách</a>
                    <a class="btn btn-outline-light btn-lg" href="<c:url value='/lien-he'/>">Nhận tư vấn</a>
                </div>
                <div class="hero-stats row mt-4">
                    <div class="col-4">
                        <strong>100+</strong>
                        <span>Tin đăng</span>
                    </div>
                    <div class="col-4">
                        <strong>24/7</strong>
                        <span>Hỗ trợ</span>
                    </div>
                    <div class="col-4">
                        <strong>Top</strong>
                        <span>Khu vực đẹp</span>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="hero-card">
                    <h3 class="section-card-title">Tìm kiếm nhanh</h3>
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
                            <a class="btn btn-outline-secondary mb-2" href="<c:url value='/san-pham'/>">Xem toàn bộ</a>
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
            <h2>Dữ liệu đang có trong hệ thống</h2>
            <p>Danh sách dưới đây được render từ backend hiện tại, giúp giao diện bám sát dữ liệu em đã xây dựng.</p>
        </div>
        <div class="row">
            <c:forEach var="item" items="${featuredBuildings}">
                <div class="col-md-6 col-lg-4 mb-4">
                    <div class="property-card h-100">
                        <div class="property-thumb property-thumb-${item.id % 3}">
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
                            <div class="property-bottom">
                                <strong><fmt:formatNumber value="${item.rentPrice}" type="number" groupingUsed="true"/> VNĐ</strong>
                                <a href="<c:url value='/san-pham'/>">Xem thêm</a>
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
        <div class="row align-items-center">
            <div class="col-lg-5 mb-4 mb-lg-0">
                <span class="eyebrow text-success">VÌ SAO CHỌN SKYLAND</span>
                <h2>Giao diện được làm lại theo đúng flow của website bất động sản</h2>
                <p>Thầy ưu tiên bố cục dễ nhìn, hợp đề tài, có form tìm kiếm, danh sách sản phẩm và các khối giới thiệu rõ ràng để em dễ phát triển tiếp.</p>
            </div>
            <div class="col-lg-7">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-search"></i>
                            <h4>Tìm kiếm rõ ràng</h4>
                            <p>Form lọc bám đúng tên field từ backend như name, district, areaFrom, rentPriceTo, typeCode.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-database"></i>
                            <h4>Khớp dữ liệu</h4>
                            <p>Card sản phẩm đang hiển thị trực tiếp từ service và response của hệ thống hiện tại.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-mobile"></i>
                            <h4>Responsive</h4>
                            <p>Layout dùng Bootstrap nên xem tốt trên laptop, máy tính bảng và điện thoại.</p>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="feature-box">
                            <i class="fa fa-pencil"></i>
                            <h4>Dễ chỉnh tiếp</h4>
                            <p>Cấu trúc JSP gọn lại để em hoặc thầy chỉnh thêm trang chi tiết, lọc nâng cao hay form liên hệ sau này.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
