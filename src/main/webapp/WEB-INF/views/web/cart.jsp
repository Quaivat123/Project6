<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Giỏ hàng phụ kiện</title>

<section class="page-banner cart-banner">
    <div class="container">
        <span class="eyebrow">GIỎ HÀNG</span>
        <h1>Hoàn tất đơn phụ kiện bàn giao</h1>
        <p>Kiểm tra số lượng, chọn tòa nhà liên quan và tạo đơn đặt mua trực tiếp từ hệ thống.</p>
    </div>
</section>

<section class="section-block bg-white pt-4">
    <div class="container">
        <c:if test="${not empty cartMessage}">
            <div class="alert alert-success">${cartMessage}</div>
        </c:if>
        <c:choose>
            <c:when test="${not empty cartItems}">
                <div class="row">
                    <div class="col-lg-8 mb-4 mb-lg-0">
                        <div class="content-card mb-4">
                            <div class="section-title-row">
                                <h2>Sản phẩm trong giỏ</h2>
                                <form action="<c:url value='/phu-kien/gio-hang/xoa-tat-ca'/>" method="post">
                                    <button class="btn btn-link text-danger p-0" type="submit">Xóa toàn bộ</button>
                                </form>
                            </div>
                            <form action="<c:url value='/phu-kien/gio-hang/cap-nhat'/>" method="post">
                                <div class="table-responsive">
                                    <table class="table cart-table">
                                        <thead>
                                        <tr>
                                            <th>Sản phẩm</th>
                                            <th>Đơn giá</th>
                                            <th>Số lượng</th>
                                            <th>Thành tiền</th>
                                            <th></th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="item" items="${cartItems}">
                                            <tr>
                                                <td>
                                                    <input type="hidden" name="accessoryId" value="${item.accessoryId}"/>
                                                    <div class="cart-product-title">${item.name}</div>
                                                    <small class="text-muted d-block">${item.category} - ${item.room}</small>
                                                    <small class="text-muted d-block"><c:out value="${empty item.buildingName ? 'Nhiều dự án' : item.buildingName}"/></small>
                                                </td>
                                                <td><fmt:formatNumber value="${item.unitPrice}" type="number" groupingUsed="true"/> VNĐ</td>
                                                <td><input class="form-control quantity-input" type="number" name="quantity" min="1" max="${item.availableStock}" value="${item.quantity}"/></td>
                                                <td><fmt:formatNumber value="${item.lineTotal}" type="number" groupingUsed="true"/> VNĐ</td>
                                                <td>
                                                    <button type="submit"
                                                            class="btn btn-sm btn-outline-danger"
                                                            formaction="<c:url value='/phu-kien/gio-hang/xoa'/>"
                                                            formmethod="post"
                                                            name="removeAccessoryId"
                                                            value="${item.accessoryId}">
                                                        <i class="fa fa-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                                <button class="btn btn-outline-success" type="submit">Cập nhật giỏ hàng</button>
                            </form>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="content-card mb-4">
                            <h2>Tóm tắt thanh toán</h2>
                            <div class="summary-row"><span>Tạm tính</span><strong><fmt:formatNumber value="${cartSubtotal}" type="number" groupingUsed="true"/> VNĐ</strong></div>
                            <div class="summary-row"><span>Phí giao/lắp đặt</span><strong><fmt:formatNumber value="${shippingFee}" type="number" groupingUsed="true"/> VNĐ</strong></div>
                            <div class="summary-row total-row"><span>Tổng cộng</span><strong><fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/> VNĐ</strong></div>
                        </div>
                        <div class="content-card">
                            <h2>Thông tin đặt hàng</h2>
                            <form action="<c:url value='/phu-kien/dat-hang'/>" method="post">
                                <div class="form-group">
                                    <label>Họ tên khách hàng</label>
                                    <input type="text" name="customerName" class="form-control" required/>
                                </div>
                                <div class="form-group">
                                    <label>Số điện thoại</label>
                                    <input type="text" name="customerPhone" class="form-control" required/>
                                </div>
                                <div class="form-group">
                                    <label>Email</label>
                                    <input type="email" name="customerEmail" class="form-control"/>
                                </div>
                                <div class="form-group">
                                    <label>Tòa nhà / dự án liên quan</label>
                                    <select name="buildingId" class="form-control">
                                        <option value="">Không gắn tòa nhà cụ thể</option>
                                        <c:forEach var="item" items="${buildingOptions}">
                                            <option value="${item.key}">${item.value}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label>Địa chỉ giao / lắp đặt</label>
                                    <input type="text" name="deliveryAddress" class="form-control" required/>
                                </div>
                                <div class="form-group">
                                    <label>Ghi chú</label>
                                    <textarea name="note" class="form-control" rows="4" placeholder="Ví dụ: ưu tiên lắp đặt cuối tuần, cần gói decor theo màu trung tính"></textarea>
                                </div>
                                <button class="btn btn-success btn-block btn-lg" type="submit">Tạo đơn hàng</button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-box text-center">
                    <h3>Giỏ hàng đang trống</h3>
                    <p>Hãy quay lại trang phụ kiện để thêm sản phẩm rồi tiếp tục đặt hàng.</p>
                    <a class="btn btn-success" href="<c:url value='/phu-kien'/>">Mở trang phụ kiện</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>
