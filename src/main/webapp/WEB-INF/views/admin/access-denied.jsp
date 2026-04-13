<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Không có quyền truy cập</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <ul class="breadcrumb">
                <li><i class="ace-icon fa fa-home home-icon"></i><a href="<c:url value='/admin/home'/>">Trang chủ</a></li>
                <li class="active">Không có quyền truy cập</li>
            </ul>
        </div>

        <div class="page-content">
            <div class="row">
                <div class="col-xs-12">
                    <div class="alert alert-warning" style="margin-top: 16px;">
                        <strong>Không được phép truy cập.</strong><br/>
                        Tài khoản hiện tại không có quyền sử dụng chức năng này.
                    </div>
                    <a class="btn btn-primary" href="<c:url value='/admin/home'/>">
                        <i class="ace-icon fa fa-arrow-left"></i> Quay về trang quản trị
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
