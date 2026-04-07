<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Bảng staff phụ trách</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <ul class="breadcrumb">
                <li><i class="ace-icon fa fa-home home-icon"></i><a href="#">Trang chủ</a></li>
                <li class="active">Bảng staff phụ trách</li>
            </ul>
        </div>
        <div class="page-content">
            <div class="page-header">
                <h1>Bảng staff phụ trách tòa nhà và khách hàng</h1>
            </div>
            <div class="row">
                <div class="col-xs-12">
                    <div class="table-responsive">
                        <table class="table table-striped table-bordered table-hover">
                            <thead>
                            <tr>
                                <th>Staff</th>
                                <th>Tài khoản</th>
                                <th>Email</th>
                                <th>Số tòa nhà</th>
                                <th>Số khách hàng</th>
                                <th>Tòa nhà đang phụ trách</th>
                                <th>Khách hàng đang chăm sóc</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="item" items="${staffAssignments}">
                                <tr>
                                    <td>${item.fullName}</td>
                                    <td>${item.userName}</td>
                                    <td><c:out value="${empty item.email ? 'Chưa cập nhật' : item.email}"/></td>
                                    <td>${item.buildingCount}</td>
                                    <td>${item.customerCount}</td>
                                    <td><c:out value="${empty item.buildingNames ? 'Chưa phân công' : item.buildingNames}"/></td>
                                    <td><c:out value="${empty item.customerNames ? 'Chưa phân công' : item.customerNames}"/></td>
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
