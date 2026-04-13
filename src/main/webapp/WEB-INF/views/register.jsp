<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>

<title>Đăng ký tài khoản</title>

<section class="login-shell">
    <div class="login-surface">
        <div class="login-brand">
            <span class="logo-dot">SL</span>
            <div>
                <h1>Tạo tài khoản</h1>
                <p>Đăng ký tài khoản người dùng để truy cập các chức năng cá nhân</p>
            </div>
        </div>

        <c:if test="${param.error == 'missing'}">
            <div class="alert alert-danger">Vui lòng nhập đầy đủ thông tin.</div>
        </c:if>
        <c:if test="${param.error == 'confirm'}">
            <div class="alert alert-danger">Mật khẩu xác nhận không khớp.</div>
        </c:if>
        <c:if test="${param.error == 'weak'}">
            <div class="alert alert-danger">Mật khẩu phải có ít nhất 6 ký tự.</div>
        </c:if>
        <c:if test="${param.error == 'exists'}">
            <div class="alert alert-danger">Tên đăng nhập đã tồn tại, vui lòng chọn tên khác.</div>
        </c:if>
        <c:if test="${param.error == 'system'}">
            <div class="alert alert-danger">Có lỗi hệ thống, vui lòng thử lại sau.</div>
        </c:if>

        <form action="<c:url value='/register'/>" method="post" class="login-form">
            <div class="form-group mb-3">
                <label for="userName">Tên đăng nhập</label>
                <input type="text" class="form-control" id="userName" name="userName" placeholder="Nhập tên đăng nhập" required>
            </div>
            <div class="form-group mb-3">
                <label for="fullName">Họ và tên</label>
                <input type="text" class="form-control" id="fullName" name="fullName" placeholder="Nhập họ và tên" required>
            </div>
            <div class="form-group mb-3">
                <label for="password">Mật khẩu</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Tối thiểu 6 ký tự" required>
            </div>
            <div class="form-group mb-4">
                <label for="confirmPassword">Xác nhận mật khẩu</label>
                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Nhập lại mật khẩu" required>
            </div>
            <button type="submit" class="btn btn-success btn-lg btn-block">Đăng ký</button>
        </form>

        <div class="login-links">
            <a href="<c:url value='/login'/>">Đã có tài khoản? Đăng nhập</a>
            <span> | </span>
            <a href="<c:url value='/trang-chu'/>">Quay về trang chủ</a>
        </div>
    </div>
</section>
