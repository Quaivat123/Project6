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
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/tin-tuc'/>">Tin tức</a></li>
                    <li class="nav-item"><a class="nav-link" href="<c:url value='/lien-he'/>">Liên hệ</a></li>
                </ul>
                <div class="header-actions d-flex align-items-center">
                    <security:authorize access="isAnonymous()">
                        <a class="btn btn-outline-success btn-sm auth-btn auth-btn-login mr-2" href="<c:url value='/login'/>">Đăng nhập</a>
                        <a class="btn btn-success btn-sm auth-btn auth-btn-register" href="<c:url value='/register'/>">Đăng ký</a>
                    </security:authorize>
                    <security:authorize access="isAuthenticated()">
                        <div class="dropdown user-menu-dropdown">
                            <button class="btn user-menu-toggle dropdown-toggle" type="button" id="userMenuDropdown"
                                    data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                Xin chào,
                                <strong>
                                <%
                                    try {
                                        out.print(com.javaweb.security.utils.SecurityUtils.getPrincipal().getUsername());
                                    } catch (Exception e) {
                                        out.print("Error");
                                    }
                                %>
                                </strong>
                            </button>
                            <div class="dropdown-menu dropdown-menu-right user-menu-panel" aria-labelledby="userMenuDropdown">
                                <a class="dropdown-item d-flex justify-content-between align-items-center" href="<c:url value='/phu-kien/gio-hang'/>">
                                    <span><i class="fa fa-shopping-cart mr-2"></i>Giỏ hàng</span>
                                    <span class="cart-count">${cartCount}</span>
                                </a>
                                <a class="dropdown-item" href="<c:url value='/phu-kien/lich-su-mua-hang'/>">
                                    <i class="fa fa-history mr-2"></i>Lịch sử mua
                                </a>
                                <security:authorize access="hasAnyRole('STAFF','MANAGER','ADMIN')">
                                    <a class="dropdown-item" href="<c:url value='/admin/home'/>">
                                        <i class="fa fa-home mr-2"></i>Khu quản trị
                                    </a>
                                </security:authorize>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item text-danger" href="<c:url value='/logout'/>">
                                    <i class="fa fa-power-off mr-2"></i>Thoát
                                </a>
                            </div>
                        </div>
                    </security:authorize>
                </div>
            </div>
        </nav>
    </div>
</header>
