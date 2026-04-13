<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="customerApi" value="/api/customer"/>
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
            <security:authorize access="hasAnyRole('MANAGER','ADMIN')">
                <div class="table-btn-controls" style="margin-bottom: 12px;">
                    <div class="pull-right tableTools-container">
                        <div class="dt-buttons btn-overlap btn-group">
                            <a class="dt-button buttons-colvis btn btn-white btn-primary btn-bold"
                               title="Thêm khách hàng"
                               href="<c:url value='/admin/customer-edit'/>">
                                <span><i class="fa fa-plus-circle bigger-110 purple"></i></span>
                            </a>
                            <button id="btnDelete" type="button" disabled
                                    class="dt-button buttons-html5 btn btn-white btn-primary btn-bold"
                                    title="Xóa khách hàng" onclick="warningBeforeDelete()">
                                <span><i class="fa fa-trash-o bigger-110 pink"></i></span>
                            </button>
                        </div>
                    </div>
                </div>
            </security:authorize>
            <div class="row">
                <div class="col-xs-12">
                    <div class="table-responsive">
                        <table class="table table-striped table-bordered table-hover">
                            <thead>
                            <tr>
                                <security:authorize access="hasAnyRole('MANAGER','ADMIN')">
                                    <th style="width: 40px;"><input type="checkbox" id="checkAll" class="check-box-element"/></th>
                                </security:authorize>
                                <th>Tên khách hàng</th>
                                <th>SĐT</th>
                                <th>Email</th>
                                <th>Công ty</th>
                                <th>Nhu cầu</th>
                                <th>Trạng thái</th>
                                <th>Staff phụ trách</th>
                                <security:authorize access="hasAnyRole('MANAGER','ADMIN')">
                                    <th style="width: 90px;">Thao tác</th>
                                </security:authorize>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="item" items="${customers}">
                                <tr>
                                    <security:authorize access="hasAnyRole('MANAGER','ADMIN')">
                                        <td><input type="checkbox" name="checkList" value="${item.id}" class="check-box-element"/></td>
                                    </security:authorize>
                                    <td>${item.name}</td>
                                    <td>${item.customerPhone}</td>
                                    <td><c:out value="${empty item.email ? 'Chưa cập nhật' : item.email}"/></td>
                                    <td><c:out value="${empty item.companyName ? 'Chưa cập nhật' : item.companyName}"/></td>
                                    <td><c:out value="${empty item.demand ? 'Chưa cập nhật' : item.demand}"/></td>
                                    <td><c:out value="${empty item.status ? 'Đang chăm sóc' : item.status}"/></td>
                                    <td>${item.managementStaff}</td>
                                    <security:authorize access="hasAnyRole('MANAGER','ADMIN')">
                                        <td>
                                            <a class="btn btn-sm btn-primary" title="Sửa khách hàng"
                                               href="<c:url value='/admin/customer-edit-${item.id}'/>">
                                                <i class="fa fa-pencil-square-o" aria-hidden="true"></i>
                                            </a>
                                        </td>
                                    </security:authorize>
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
<script type="text/javascript">
    $(document).ready(function () {
        $('#checkAll').change(function () {
            $('tbody input.check-box-element').prop('checked', $(this).prop('checked')).trigger('change');
        });

        $('tbody').on('change', 'input.check-box-element', function () {
            var selected = $('tbody input.check-box-element:checked').length > 0;
            $('#btnDelete').prop('disabled', !selected);
        });
    });

    function warningBeforeDelete() {
        showAlertBeforeDelete(function () {
            event.preventDefault();
            var dataArray = $('tbody input.check-box-element:checked').map(function () {
                return $(this).val();
            }).get();
            deleteCustomers(dataArray);
        });
    }

    function deleteCustomers(data) {
        $.ajax({
            url: '${customerApi}',
            type: 'DELETE',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function () {
                window.location.href = "<c:url value='/admin/customer-list'/>";
            },
            error: function (res) {
                console.log(res);
                window.location.href = "<c:url value='/admin/customer-list'/>";
            }
        });
    }
</script>
</body>
</html>
