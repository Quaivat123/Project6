<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.javaweb.security.utils.SecurityUtils" %>
<header class="site-header shadow-sm">
    <div class="container">
        <nav class="navbar navbar-expand-lg navbar-light px-0 py-3">
            <a class="navbar-brand brand-mark" href="<c:url value='/trang-chu'/>">
                <span class="brand-logo">SL</span>
                <span>
                    <strong>SkyLand</strong>
                    <small class="d-block text-muted">Bất động sản thông minh</small>
                </span>
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#mainNav"
                    aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mainNav">
                <ul class="navbar-nav mx-auto align-items-lg-center">
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/trang-chu'/>">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/gioi-thieu'/>">Giới thiệu</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/san-pham'/>">Bất động sản</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/phu-kien'/>">Phụ kiện</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/phu-kien/lich-su-mua-hang'/>">Lịch sử</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/tin-tuc'/>">Tin tức</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/lien-he'/>">Liên hệ</a></li>
                </ul>
                <div class="header-actions d-flex align-items-center">
                    <a class="cart-pill mr-2" href="<c:url value='/phu-kien/gio-hang'/>">
                        <i class="fa fa-shopping-cart mr-1"></i> Giỏ hàng
                        <span class="cart-count">${cartCount}</span>
                    </a>
                    <security:authorize access="isAnonymous()">
                        <a class="btn btn-outline-success btn-sm mr-2" href="<c:url value='/login'/>">Đăng nhập</a>
                        <a class="btn btn-success btn-sm" href="<c:url value='/lien-he'/>">Nhận tư vấn</a>
                    </security:authorize>
                    <security:authorize access="isAuthenticated()">
                        <span class="welcome-text mr-3">Xin chào, <strong>
                        <%
                            try {
                                out.print(com.javaweb.security.utils.SecurityUtils.getPrincipal().getUsername());
                            } catch (Exception e) {
                                out.print("Error: " + e.getMessage());
                            }
                        %>
                        </strong></span>
                        <a class="btn btn-success btn-sm" href="<c:url value='/logout'/>">Thoát</a>
                    </security:authorize>
                </div>
            </div>
        </nav>
    </div>
</header>
