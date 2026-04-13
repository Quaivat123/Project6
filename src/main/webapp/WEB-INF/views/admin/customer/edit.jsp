<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="customerApi" value="/api/customer"/>
<html>
<head>
    <title>Chỉnh sửa khách hàng</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <ul class="breadcrumb">
                <li><i class="ace-icon fa fa-home home-icon"></i><a href="<c:url value='/admin/home'/>">Trang chủ</a></li>
                <li><a href="<c:url value='/admin/customer-list'/>">Khách hàng</a></li>
                <li class="active">Chỉnh sửa khách hàng</li>
            </ul>
        </div>

        <div class="page-content">
            <div class="row">
                <div class="col-xs-12">
                    <form:form id="formEditCustomer" class="form-horizontal" modelAttribute="model">
                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Tên khách hàng</label>
                            <div class="col-sm-9">
                                <form:input path="name" id="name" cssClass="form-control"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Số điện thoại</label>
                            <div class="col-sm-9">
                                <form:input path="customerPhone" id="customerPhone" cssClass="form-control"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Email</label>
                            <div class="col-sm-9">
                                <form:input path="email" id="email" cssClass="form-control"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Công ty</label>
                            <div class="col-sm-9">
                                <form:input path="companyName" id="companyName" cssClass="form-control"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Nhu cầu</label>
                            <div class="col-sm-9">
                                <form:textarea path="demand" id="demand" cssClass="form-control" rows="3"/>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-3 control-label no-padding-right">Trạng thái</label>
                            <div class="col-sm-9">
                                <form:input path="status" id="status" cssClass="form-control"/>
                            </div>
                        </div>

                        <div class="col-sm-12">
                            <label class="col-sm-3 control-label no-padding-right"></label>
                            <c:if test="${not empty model.id}">
                                <input type="button" class="btn btn-white btn-warning btn-bold" value="Cập nhật khách hàng" id="btnSaveCustomer"/>
                            </c:if>
                            <c:if test="${empty model.id}">
                                <input type="button" class="btn btn-white btn-warning btn-bold" value="Thêm mới khách hàng" id="btnSaveCustomer"/>
                            </c:if>
                            <a class="btn btn-default" href="<c:url value='/admin/customer-list'/>">Quay lại</a>
                        </div>

                        <form:hidden path="id" id="customerId"/>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $('#btnSaveCustomer').click(function (event) {
        event.preventDefault();
        var formData = $('#formEditCustomer').serializeArray();
        var data = {};
        $.each(formData, function (i, v) {
            data[v.name] = v.value;
        });

        if (!data.name || !data.customerPhone) {
            alert('Vui long nhap ten khach hang va so dien thoai');
            return;
        }

        if ($('#customerId').val() !== '') {
            updateCustomer(data, $('#customerId').val());
        } else {
            createCustomer(data);
        }
    });

    function createCustomer(data) {
        $.ajax({
            url: '${customerApi}',
            type: 'POST',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function () {
                window.location.href = "<c:url value='/admin/customer-list'/>";
            },
            error: function (res) {
                console.log(res);
                alert('Khong the tao khach hang');
            }
        });
    }

    function updateCustomer(data, id) {
        $.ajax({
            url: '${customerApi}/' + id,
            type: 'PUT',
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data),
            success: function () {
                window.location.href = "<c:url value='/admin/customer-list'/>";
            },
            error: function (res) {
                console.log(res);
                alert('Khong the cap nhat khach hang');
            }
        });
    }
</script>
</body>
</html>
