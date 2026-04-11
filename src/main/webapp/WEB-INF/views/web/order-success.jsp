<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Đặt hàng thành công</title>

<section class="section-block bg-white success-shell">
    <div class="container">
        <div class="success-card text-center">
            <div class="success-icon"><i class="fa fa-check"></i></div>
            <span class="eyebrow text-success">ĐẶT HÀNG THÀNH CÔNG</span>
            <h1>Đơn phụ kiện đã được tạo</h1>
            <p>Mã đơn của khách là <strong>${orderCode}</strong>. Dữ liệu đã được lưu vào bảng accessory_order và accessory_order_item.</p>
            <div class="d-flex justify-content-center flex-wrap mt-4">
                <a class="btn btn-success mr-2 mb-2" href="<c:url value='/phu-kien'/>">Tiếp tục mua phụ kiện</a>
                <a class="btn btn-outline-success mr-2 mb-2" href="<c:url value='/phu-kien/lich-su-mua-hang'/>">Xem lịch sử đơn hàng</a>
                <a class="btn btn-outline-success mb-2" href="<c:url value='/san-pham'/>">Quay lại bất động sản</a>
            </div>
        </div>
    </div>
</section>
