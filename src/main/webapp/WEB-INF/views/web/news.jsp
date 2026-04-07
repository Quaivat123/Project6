<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<title>Tin tức</title>

<section class="page-banner">
    <div class="container">
        <span class="eyebrow">TIN TỨC & CHIA SẺ</span>
        <h1>Góc nhìn thị trường bất động sản</h1>
        <p>Trang tin mẫu giúp website đầy đủ nội dung và tạo cảm giác hoàn chỉnh hơn khi trình bày đồ án.</p>
    </div>
</section>

<section class="section-block bg-white">
    <div class="container">
        <div class="row">
            <div class="col-lg-8">
                <div class="news-card mb-4">
                    <span class="news-tag">Xu hướng</span>
                    <h3>3 tiêu chí khách hàng quan tâm nhất khi thuê văn phòng</h3>
                    <p>Khách thuê hiện nay ưu tiên vị trí thuận tiện, chi phí rõ ràng và hạ tầng ổn định. Vì vậy giao diện hiển thị địa chỉ, giá thuê và diện tích ngay trên card là rất cần thiết.</p>
                </div>
                <div class="news-card mb-4">
                    <span class="news-tag">Kinh nghiệm</span>
                    <h3>Làm website bất động sản cần những trang nào?</h3>
                    <p>Một website cơ bản nên có: trang chủ, danh sách bất động sản, giới thiệu doanh nghiệp, trang tin tức và liên hệ. Bộ giao diện thầy chỉnh lần này đã đi theo đúng cấu trúc đó.</p>
                </div>
                <div class="news-card">
                    <span class="news-tag">Tư vấn</span>
                    <h3>Cách tăng độ thuyết phục cho đồ án Java Web</h3>
                    <p>Thay vì chỉ có CRUD admin, em nên có thêm giao diện web cho người dùng cuối, form lọc, thẻ hiển thị bất động sản và phần mô tả dịch vụ để bài làm trông thực tế hơn.</p>
                </div>
            </div>
            <div class="col-lg-4 mt-4 mt-lg-0">
                <div class="sidebar-panel">
                    <h4>Tòa nhà đang nổi bật</h4>
                    <c:forEach var="item" items="${featuredBuildings}">
                        <div class="mini-property">
                            <strong>${item.name}</strong>
                            <span>${item.address}</span>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</section>
