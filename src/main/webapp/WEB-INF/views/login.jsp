<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@include file="/common/taglib.jsp" %>

        <title>Đăng nhập</title>

        <section class="login-shell">
            <div class="login-surface">
                <div class="login-brand">
                    <span class="logo-dot">SL</span>
                    <div>
                        <h1>SkyLand</h1>
                        <p>Đăng nhập để vào hệ thống quản trị bất động sản</p>
                    </div>
                </div>

                <c:if test="${param.incorrectAccount != null}">
                    <div class="alert alert-danger">Sai tên đăng nhập hoặc mật khẩu.</div>
                </c:if>
                <c:if test="${param.accessDenied != null}">
                    <div class="alert alert-danger">Bạn không có quyền truy cập chức năng này.</div>
                </c:if>
                <c:if test="${param.sessionTimeout != null}">
                    <div class="alert alert-warning">Phiên đăng nhập đã hết hạn, vui lòng đăng nhập lại.</div>
                </c:if>
                <c:if test="${param.registered != null}">
                    <div class="alert alert-success">Đăng ký thành công, bạn có thể đăng nhập ngay.</div>
                </c:if>
                <c:if test="${param.requiredPurchase != null}">
                    <div class="alert alert-warning">Bạn cần đăng nhập trước khi mua hàng hoặc thanh toán.</div>
                </c:if>

                <form action="<c:url value='/j_spring_security_check'/>" id="formLogin" method="post"
                    class="login-form">
                    <div class="form-group mb-3">
                        <label for="userName">Tên đăng nhập</label>
                        <input type="text" class="form-control" id="userName" name="j_username"
                            placeholder="Nhập tài khoản" required>
                    </div>
                    <div class="form-group mb-4">
                        <label for="password">Mật khẩu</label>
                        <input type="password" class="form-control" id="password" name="j_password"
                            placeholder="Nhập mật khẩu" required>
                    </div>
                    <button type="submit" class="btn btn-success btn-lg btn-block">Đăng nhập</button>
                </form>

                <div class="login-links">
                    <a href="<c:url value='/register'/>">Chưa có tài khoản? Đăng ký</a>
                    <span> | </span>
                    <a href="<c:url value='/trang-chu'/>">Quay về trang chủ</a>
                </div>
            </div>
        </section>