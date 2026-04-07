<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Danh sách khách hàng</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <ul class="breadcrumb">
                <li><i class="ace-icon fa fa-home home-icon"></i><a href="#">Trang chủ</a></li>
                <li class="active">Khách hàng</li>
            </ul>
        </div>
        <div class="page-content">
            <div class="page-header">
                <h1>Danh sách khách hàng và staff phụ trách</h1>
            </div>
            <div class="row">
                <div class="col-xs-12">
                    <div class="table-responsive">
                        <table class="table table-striped table-bordered table-hover">
                            <thead>
                            <tr>
                                <th>Tên khách hàng</th>
                                <th>SĐT</th>
                                <th>Email</th>
                                <th>Công ty</th>
                                <th>Nhu cầu</th>
                                <th>Trạng thái</th>
                                <th>Staff phụ trách</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="item" items="${customers}">
                                <tr>
                                    <td>${item.name}</td>
                                    <td>${item.customerPhone}</td>
                                    <td><c:out value="${empty item.email ? 'Chưa cập nhật' : item.email}"/></td>
                                    <td><c:out value="${empty item.companyName ? 'Chưa cập nhật' : item.companyName}"/></td>
                                    <td><c:out value="${empty item.demand ? 'Chưa cập nhật' : item.demand}"/></td>
                                    <td><c:out value="${empty item.status ? 'Đang chăm sóc' : item.status}"/></td>
                                    <td>${item.managementStaff}</td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
