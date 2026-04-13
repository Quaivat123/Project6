<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>${buildingDetail.name}</title>

<c:set var="buildingImageUrl" value=""/>
<c:if test="${not empty buildingDetail.avatar}">
    <c:choose>
        <c:when test="${fn:startsWith(buildingDetail.avatar, 'http://') || fn:startsWith(buildingDetail.avatar, 'https://')}">
            <c:set var="buildingImageUrl" value="${buildingDetail.avatar}"/>
        </c:when>
        <c:when test="${fn:startsWith(buildingDetail.avatar, '/')}">
            <c:set var="buildingImageUrl" value="${pageContext.request.contextPath}${buildingDetail.avatar}"/>
        </c:when>
        <c:otherwise>
            <c:set var="buildingImageUrl" value="${pageContext.request.contextPath}/images/buildings/${buildingDetail.avatar}"/>
        </c:otherwise>
    </c:choose>
</c:if>

<section class="page-banner detail-banner" <c:if test="${not empty buildingImageUrl}">style="background-image: linear-gradient(rgba(15, 23, 42, 0.58), rgba(15, 23, 42, 0.58)), url('${buildingImageUrl}'); background-size: cover; background-position: center;"</c:if>>
    <div class="container">
        <span class="eyebrow">CHI TIET TOA NHA</span>
        <h1>${buildingDetail.name}</h1>
        <p>${buildingDetail.address}</p>
        <div class="detail-banner-actions mt-3">
            <a class="btn btn-success mr-2 mb-2" href="<c:url value='/phu-kien'/>?buildingId=${buildingDetail.id}">Xem phu kien phu hop</a>
            <a class="btn btn-outline-light mr-2 mb-2" href="#consultation-form">Dang ky tu van</a>
            <a class="btn btn-outline-light mb-2" href="tel:${buildingDetail.managerPhone}">Goi quan ly</a>
        </div>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="row">
            <div class="col-lg-8 mb-4 mb-lg-0">
                <div class="content-card mb-4">
                    <div class="section-title-row">
                        <h2>Tong quan bat dong san</h2>
                        <span class="pill-muted">${buildingDetail.typeDisplay}</span>
                    </div>
                    <div class="spec-grid">
                        <div class="spec-item"><span>Dien tich san</span><strong>${buildingDetail.floorArea} m²</strong></div>
                        <div class="spec-item"><span>Dien tich thue</span><strong>${buildingDetail.rentArea}</strong></div>
                        <div class="spec-item"><span>So tang ham</span><strong>${buildingDetail.numberOfBasement}</strong></div>
                        <div class="spec-item"><span>Gia thue</span><strong><fmt:formatNumber value="${buildingDetail.rentPrice}" type="number" groupingUsed="true"/> VND</strong></div>
                        <div class="spec-item"><span>Phi dich vu</span><strong><c:out value="${empty buildingDetail.serviceFee ? 'Lien he' : buildingDetail.serviceFee}"/></strong></div>
                        <div class="spec-item"><span>Phi moi gioi</span><strong>${buildingDetail.brokerageFee}%</strong></div>
                        <div class="spec-item"><span>Huong</span><strong><c:out value="${empty buildingDetail.direction ? 'Dang cap nhat' : buildingDetail.direction}"/></strong></div>
                        <div class="spec-item"><span>Hang</span><strong><c:out value="${empty buildingDetail.level ? 'Dang cap nhat' : buildingDetail.level}"/></strong></div>
                    </div>
                </div>

                <div class="content-card mb-4">
                    <h2>Dieu kien ban giao va van hanh</h2>
                    <ul class="detail-list detail-list-spaced list-unstyled">
                        <li><strong>Phi o to:</strong> <c:out value="${empty buildingDetail.carFee ? 'Dang cap nhat' : buildingDetail.carFee}"/></li>
                        <li><strong>Phi nuoc:</strong> <c:out value="${empty buildingDetail.waterFee ? 'Dang cap nhat' : buildingDetail.waterFee}"/></li>
                        <li><strong>Phi dien:</strong> <c:out value="${empty buildingDetail.electricityFee ? 'Dang cap nhat' : buildingDetail.electricityFee}"/></li>
                        <li><strong>Phi ngoai gio:</strong> <c:out value="${empty buildingDetail.overtimeFee ? 'Dang cap nhat' : buildingDetail.overtimeFee}"/></li>
                        <li><strong>Dat coc:</strong> <c:out value="${empty buildingDetail.deposit ? 'Dang cap nhat' : buildingDetail.deposit}"/></li>
                        <li><strong>Thanh toan:</strong> <c:out value="${empty buildingDetail.payment ? 'Dang cap nhat' : buildingDetail.payment}"/></li>
                        <li><strong>Thoi gian thue:</strong> <c:out value="${empty buildingDetail.rentTime ? 'Dang cap nhat' : buildingDetail.rentTime}"/></li>
                        <li><strong>Thoi gian decor:</strong> <c:out value="${empty buildingDetail.decorationTime ? 'Dang cap nhat' : buildingDetail.decorationTime}"/></li>
                    </ul>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="content-card sticky-card mb-4">
                    <h3>Nguoi phu trach</h3>
                    <p class="manager-name">${buildingDetail.managerName}</p>
                    <a class="btn btn-success btn-block mb-3" href="tel:${buildingDetail.managerPhone}">
                        <i class="fa fa-phone mr-2"></i>${buildingDetail.managerPhone}
                    </a>
                    <div class="staff-chip-list">
                        <c:choose>
                            <c:when test="${not empty buildingDetail.assignedStaffNames}">
                                <c:forEach var="staff" items="${buildingDetail.assignedStaffNames}">
                                    <span class="staff-chip"><i class="fa fa-user-circle-o mr-1"></i>${staff}</span>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <span class="staff-chip muted-chip">Chua gan staff trong he thong</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="content-card mb-4" id="consultation-form">
                    <h3>Dang ky tu van toa nha</h3>
                    <p>Gui thong tin de doi ngu tu van lien he va dong bo khach vao danh sach CRM trong admin.</p>

                    <c:if test="${not empty consultationSuccess}">
                        <div class="alert alert-success">${consultationSuccess}</div>
                    </c:if>
                    <c:if test="${not empty consultationError}">
                        <div class="alert alert-danger">${consultationError}</div>
                    </c:if>

                    <form action="<c:url value='/san-pham'/>/${buildingDetail.id}/tu-van" method="post">
                        <div class="form-group">
                            <label>Ho va ten</label>
                            <input type="text" name="name" class="form-control" required value="<c:out value='${consultationForm.name}'/>"/>
                        </div>
                        <div class="form-group">
                            <label>So dien thoai</label>
                            <input type="text" name="customerPhone" class="form-control" required value="<c:out value='${consultationForm.customerPhone}'/>"/>
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" class="form-control" value="<c:out value='${consultationForm.email}'/>"/>
                        </div>
                        <div class="form-group">
                            <label>Nhu cau can tu van</label>
                            <textarea name="demand" class="form-control" rows="4" placeholder="Vi du: can 250m2, muon xem mat bang trong tuan nay"><c:out value="${consultationForm.demand}"/></textarea>
                        </div>
                        <button class="btn btn-success btn-block" type="submit">Gui yeu cau tu van</button>
                    </form>
                </div>

                <div class="content-card">
                    <h3>Luong ban kem phu hop</h3>
                    <p>Khi khach chot can/toa nha nay, co the upsell them phu kien va goi decor tuong ung.</p>
                    <a class="btn btn-outline-success btn-block" href="<c:url value='/phu-kien'/>?buildingId=${buildingDetail.id}">Mo danh sach phu kien phu hop</a>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section-block section-muted">
    <div class="container">
        <div class="section-heading text-center">
            <span class="eyebrow text-success">PHU KIEN DE XUAT</span>
            <h2>Phu hop khi ban giao ${buildingDetail.name}</h2>
            <p>Cac goi duoi day giup mo phong dung flow ban them trong bai toan bat dong san.</p>
        </div>
        <div class="row">
            <c:forEach var="item" items="${relatedAccessories}">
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
                            <h3>${item.name}</h3>
                            <p class="accessory-desc">${item.shortDescription}</p>
                            <div class="property-bottom mt-3">
                                <strong><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true"/> VND</strong>
                                <a href="<c:url value='/phu-kien'/>/${item.id}">Xem san pham</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>
