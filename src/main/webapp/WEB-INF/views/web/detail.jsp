<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>${buildingDetail.name}</title>

<section class="page-banner detail-banner">
    <div class="container">
        <span class="eyebrow">CHI TIẾT TÒA NHÀ</span>
        <h1>${buildingDetail.name}</h1>
        <p>${buildingDetail.address}</p>
        <div class="detail-banner-actions mt-3">
            <a class="btn btn-success mr-2" href="<c:url value='/phu-kien'/>?buildingId=${buildingDetail.id}">Xem phụ kiện phù hợp</a>
            <a class="btn btn-outline-light" href="tel:${buildingDetail.managerPhone}">Gọi quản lý</a>
        </div>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="row">
            <div class="col-lg-8 mb-4 mb-lg-0">
                <div class="content-card mb-4">
                    <div class="section-title-row">
                        <h2>Tổng quan bất động sản</h2>
                        <span class="pill-muted">${buildingDetail.typeDisplay}</span>
                    </div>
                    <div class="spec-grid">
                        <div class="spec-item"><span>Diện tích sàn</span><strong>${buildingDetail.floorArea} m²</strong></div>
                        <div class="spec-item"><span>Diện tích thuê</span><strong>${buildingDetail.rentArea}</strong></div>
                        <div class="spec-item"><span>Số tầng hầm</span><strong>${buildingDetail.numberOfBasement}</strong></div>
                        <div class="spec-item"><span>Giá thuê</span><strong><fmt:formatNumber value="${buildingDetail.rentPrice}" type="number" groupingUsed="true"/> VNĐ</strong></div>
                        <div class="spec-item"><span>Phí dịch vụ</span><strong><c:out value="${empty buildingDetail.serviceFee ? 'Liên hệ' : buildingDetail.serviceFee}"/></strong></div>
                        <div class="spec-item"><span>Phí môi giới</span><strong>${buildingDetail.brokerageFee}%</strong></div>
                        <div class="spec-item"><span>Hướng</span><strong><c:out value="${empty buildingDetail.direction ? 'Đang cập nhật' : buildingDetail.direction}"/></strong></div>
                        <div class="spec-item"><span>Hạng</span><strong><c:out value="${empty buildingDetail.level ? 'Đang cập nhật' : buildingDetail.level}"/></strong></div>
                    </div>
                </div>
                <div class="content-card mb-4">
                    <h2>Điều kiện bàn giao và vận hành</h2>
                    <ul class="detail-list detail-list-spaced list-unstyled">
                        <li><strong>Phí ô tô:</strong> <c:out value="${empty buildingDetail.carFee ? 'Đang cập nhật' : buildingDetail.carFee}"/></li>
                        <li><strong>Phí nước:</strong> <c:out value="${empty buildingDetail.waterFee ? 'Đang cập nhật' : buildingDetail.waterFee}"/></li>
                        <li><strong>Phí điện:</strong> <c:out value="${empty buildingDetail.electricityFee ? 'Đang cập nhật' : buildingDetail.electricityFee}"/></li>
                        <li><strong>Phí ngoài giờ:</strong> <c:out value="${empty buildingDetail.overtimeFee ? 'Đang cập nhật' : buildingDetail.overtimeFee}"/></li>
                        <li><strong>Đặt cọc:</strong> <c:out value="${empty buildingDetail.deposit ? 'Đang cập nhật' : buildingDetail.deposit}"/></li>
                        <li><strong>Thanh toán:</strong> <c:out value="${empty buildingDetail.payment ? 'Đang cập nhật' : buildingDetail.payment}"/></li>
                        <li><strong>Thời gian thuê:</strong> <c:out value="${empty buildingDetail.rentTime ? 'Đang cập nhật' : buildingDetail.rentTime}"/></li>
                        <li><strong>Thời gian decor:</strong> <c:out value="${empty buildingDetail.decorationTime ? 'Đang cập nhật' : buildingDetail.decorationTime}"/></li>
                    </ul>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="content-card sticky-card mb-4">
                    <h3>Người phụ trách</h3>
                    <p class="manager-name">${buildingDetail.managerName}</p>
                    <a class="btn btn-success btn-block mb-3" href="tel:${buildingDetail.managerPhone}"><i class="fa fa-phone mr-2"></i>${buildingDetail.managerPhone}</a>
                    <div class="staff-chip-list">
                        <c:choose>
                            <c:when test="${not empty buildingDetail.assignedStaffNames}">
                                <c:forEach var="staff" items="${buildingDetail.assignedStaffNames}">
                                    <span class="staff-chip"><i class="fa fa-user-circle-o mr-1"></i>${staff}</span>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <span class="staff-chip muted-chip">Chưa gán staff trong hệ thống</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="content-card">
                    <h3>Luồng bán kèm phù hợp</h3>
                    <p>Khi khách chốt căn/tòa nhà này, có thể upsell thêm phụ kiện và gói decor tương ứng.</p>
                    <a class="btn btn-outline-success btn-block" href="<c:url value='/phu-kien'/>?buildingId=${buildingDetail.id}">Mở danh sách phụ kiện phù hợp</a>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section-block section-muted">
    <div class="container">
        <div class="section-heading text-center">
            <span class="eyebrow text-success">PHỤ KIỆN ĐỀ XUẤT</span>
            <h2>Phù hợp khi bàn giao ${buildingDetail.name}</h2>
            <p>Các gói dưới đây giúp mô phỏng đúng flow bán thêm trong bài toán bất động sản.</p>
        </div>
        <div class="row">
            <c:forEach var="item" items="${relatedAccessories}">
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
            </c:forEach>
        </div>
    </div>
</section>
