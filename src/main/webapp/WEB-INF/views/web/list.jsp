<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Danh sách bất động sản</title>

<section class="page-banner">
    <div class="container">
        <span class="eyebrow">DANH SÁCH BẤT ĐỘNG SẢN</span>
        <h1>Kho dữ liệu tòa nhà và mặt bằng</h1>
        <p>Tìm nhanh theo khu vực, diện tích, giá thuê và đi tiếp sang trang chi tiết hoặc phụ kiện đi kèm.</p>
    </div>
</section>

<section class="section-block bg-white pt-4">
    <div class="container">
        <div class="filter-panel mb-4">
            <form action="<c:url value='/san-pham'/>" method="get" class="row">
                <div class="col-md-3 mb-3">
                    <label>Tên tòa nhà</label>
                    <input name="name" value="${modelSearch.name}" class="form-control" placeholder="Nhập tên cần tìm"/>
                </div>
                <div class="col-md-2 mb-3">
                    <label>Khu vực</label>
                    <select name="district" class="form-control">
                        <option value="">Tất cả khu vực</option>
                        <c:forEach var="item" items="${districts}">
                            <option value="${item.key}" <c:if test="${modelSearch.district == item.key}">selected</c:if>>${item.value}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-2 mb-3">
                    <label>Diện tích từ</label>
                    <input name="areaFrom" value="${modelSearch.areaFrom}" class="form-control" placeholder="m2"/>
                </div>
                <div class="col-md-2 mb-3">
                    <label>Giá từ</label>
                    <input name="rentPriceFrom" value="${modelSearch.rentPriceFrom}" class="form-control" placeholder="VNĐ"/>
                </div>
                <div class="col-md-2 mb-3">
                    <label>Giá đến</label>
                    <input name="rentPriceTo" value="${modelSearch.rentPriceTo}" class="form-control" placeholder="VNĐ"/>
                </div>
                <div class="col-md-1 mb-3 d-flex align-items-end">
                    <button class="btn btn-success btn-block" type="submit">Lọc</button>
                </div>
                <div class="col-12 mt-2">
                    <div class="checkbox-group light-checkbox-group">
                        <c:forEach var="item" items="${typeCodes}">
                            <label class="checkbox-pill checkbox-light">
                                <input type="checkbox" name="typeCode" value="${item.key}"/>
                                <span>${item.value}</span>
                            </label>
                        </c:forEach>
                    </div>
                </div>
            </form>
        </div>
        <div class="d-flex justify-content-between align-items-center flex-wrap mb-3">
            <h2 class="mb-2 mb-md-0">Kết quả phù hợp</h2>
            <span class="result-count">Tìm thấy <strong>${resultCount}</strong> bất động sản</span>
        </div>
        <div class="row">
            <c:choose>
                <c:when test="${not empty buildingResults}">
                    <c:forEach var="item" items="${buildingResults}">
                        <div class="col-md-6 col-xl-4 mb-4">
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
                                    <span class="property-badge">${empty item.serviceFee ? 'Đang mở bán' : 'Sẵn sàng giao dịch'}</span>
                                </div>
                                <div class="property-body">
                                    <h3>${item.name}</h3>
                                    <p class="property-address"><i class="fa fa-map-marker"></i> ${item.address}</p>
                                    <div class="property-meta mb-3">
                                        <span><i class="fa fa-building"></i> ${item.numberOfBasement} hầm</span>
                                        <span><i class="fa fa-expand"></i> ${item.floorArea} m²</span>
                                        <span><i class="fa fa-user"></i> ${item.managerName}</span>
                                    </div>
                                    <ul class="detail-list list-unstyled">
                                        <li><strong>Diện tích thuê:</strong> ${item.rentArea}</li>
                                        <li><strong>Giá thuê:</strong> <fmt:formatNumber value="${item.rentPrice}" type="number" groupingUsed="true"/> VNĐ</li>
                                        <li><strong>Phí dịch vụ:</strong> <c:out value="${empty item.serviceFee ? 'Liên hệ để biết thêm' : item.serviceFee}"/></li>
                                        <li><strong>Môi giới:</strong> ${item.brokerageFee}%</li>
                                    </ul>
                                    <div class="property-actions mt-3">
                                        <a class="btn btn-success btn-sm mr-2 mb-2" href="<c:url value='/san-pham'/>/${item.id}">Xem chi tiết</a>
                                        <a class="btn btn-outline-success btn-sm mr-2 mb-2" href="<c:url value='/phu-kien'/>?buildingId=${item.id}">Xem phụ kiện</a>
                                        <a class="phone-link mb-2" href="tel:${item.managerPhone}"><i class="fa fa-phone"></i> ${item.managerPhone}</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12">
                        <div class="empty-box text-center">
                            <h3>Chưa có dữ liệu phù hợp</h3>
                            <p>Em có thể thử đổi điều kiện lọc hoặc kiểm tra lại dữ liệu trong database.</p>
                            <a class="btn btn-success" href="<c:url value='/san-pham'/>">Xem lại toàn bộ</a>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>
