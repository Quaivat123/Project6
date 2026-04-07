<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Liên hệ</title>

<section class="page-banner">
    <div class="container">
        <span class="eyebrow">LIÊN HỆ</span>
        <h1>Kết nối với đội ngũ tư vấn</h1>
        <p>Để lại nhu cầu của khách hàng để được hỗ trợ chọn bất động sản phù hợp.</p>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="row">
            <div class="col-lg-5 mb-4 mb-lg-0">
                <div class="contact-box h-100">
                    <h3>Thông tin công ty</h3>
                    <p>SkyLand đồng hành cùng khách hàng trong hoạt động mua bán, cho thuê và tư vấn đầu tư bất động sản.</p>
                    <ul class="contact-list list-unstyled">
                        <li><i class="fa fa-map-marker"></i> 46 Man Thiện, TP. Thủ Đức, TP. HCM</li>
                        <li><i class="fa fa-phone"></i> 0909 123 456</li>
                        <li><i class="fa fa-envelope"></i> support@skyland.vn</li>
                        <li><i class="fa fa-clock-o"></i> 08:00 - 21:00 mỗi ngày</li>
                    </ul>
                </div>
            </div>
            <div class="col-lg-7">
                <div class="contact-box">
                    <h3>Gửi yêu cầu tư vấn</h3>
                    <form>
                        <div class="form-row">
                            <div class="form-group col-md-6">
                                <label>Họ và tên</label>
                                <input type="text" class="form-control" placeholder="Nguyễn Văn A">
                            </div>
                            <div class="form-group col-md-6">
                                <label>Email</label>
                                <input type="email" class="form-control" placeholder="email@example.com">
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group col-md-6">
                                <label>Số điện thoại</label>
                                <input type="text" class="form-control" placeholder="09xx xxx xxx">
                            </div>
                            <div class="form-group col-md-6">
                                <label>Nhu cầu</label>
                                <select class="form-control">
                                    <option>Mua bất động sản</option>
                                    <option>Thuê văn phòng</option>
                                    <option>Thuê mặt bằng</option>
                                    <option>Tư vấn đầu tư</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Nội dung</label>
                            <textarea class="form-control" rows="5" placeholder="Mô tả khu vực, diện tích, mức giá mong muốn..."></textarea>
                        </div>
                        <button class="btn btn-success" type="button">Gửi thông tin</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
