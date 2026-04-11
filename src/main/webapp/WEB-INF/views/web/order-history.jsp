<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Lịch sử mua hàng</title>

<section class="page-banner cart-banner">
    <div class="container">
        <span class="eyebrow">LỊCH SỬ MUA HÀNG</span>
        <h1>Xem lại đơn hàng phụ kiện</h1>
        <p>Nhập email đã dùng khi đặt hàng để tìm lại đơn hàng. Nếu để trống, hệ thống sẽ hiển thị toàn bộ đơn hàng.</p>
    </div>
</section>

<section class="section-block bg-white pt-4">
    <div class="container">
        <div class="content-card mb-4">
            <form action="<c:url value='/phu-kien/lich-su-mua-hang'/>" method="get" class="form-inline">
                <div class="form-group mr-2 mb-2">
                    <label class="sr-only" for="email">Email</label>
                    <input id="email" name="email" type="email" class="form-control" placeholder="Email khách hàng" value="${email}" />
                </div>
                <button type="submit" class="btn btn-success mb-2">Tìm kiếm</button>
            </form>
        </div>

        <c:if test="${not empty orders}">
            <div class="content-card">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover">
                        <thead class="thead-light">
                        <tr>
                            <th>Mã đơn</th>
                            <th>Ngày đặt</th>
                            <th>Khách hàng</th>
                            <th>Email</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td>${order.orderCode}</td>
                                <td><fmt:formatDate value="${order.createdDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                <td>${order.customerName}</td>
                                <td><c:out value="${order.customerEmail}"/></td>
                                <td><fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true"/> VNĐ</td>
                                <td><c:out value="${order.status}"/></td>
                            </tr>
                            <tr class="order-items-row">
                                <td colspan="6">
                                    <strong>Chi tiết sản phẩm:</strong>
                                    <div class="table-responsive mt-2">
                                        <table class="table table-sm table-bordered mb-0">
                                            <thead>
                                            <tr>
                                                <th>Phụ kiện</th>
                                                <th>Loại</th>
                                                <th>Đơn giá</th>
                                                <th>Số lượng</th>
                                                <th>Thành tiền</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach var="item" items="${order.items}">
                                                <tr>
                                                    <td>${item.accessoryName}</td>
                                                    <td><c:out value="${item.category}"/></td>
                                                    <td><fmt:formatNumber value="${item.unitPrice}" type="number" groupingUsed="true"/> VNĐ</td>
                                                    <td>${item.quantity}</td>
                                                    <td><fmt:formatNumber value="${item.lineTotal}" type="number" groupingUsed="true"/> VNĐ</td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>

        <c:if test="${empty orders}">
            <div class="content-card text-center">
                <h3>Chưa tìm thấy đơn hàng</h3>
                <p>Vui lòng kiểm tra lại email hoặc tạo đơn hàng mới.</p>
            </div>
        </c:if>
    </div>
</section>
