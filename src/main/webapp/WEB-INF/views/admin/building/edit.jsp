<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="buildingAPI" value="/api/building"/>
<c:url var="buildingList" value="/admin/building-list"/>
<html>
<head>
    <title>Building Edit</title>
</head>
<body>

<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <script type="text/javascript">
                try {
                    ace.settings.check("breadcrumbs", "fixed");
                } catch (e) {
                }
            </script>

            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Home</a>
                </li>
                <li class="active">Building</li>
            </ul>
        </div>

        <div class="page-content">
            <div class="page-header">
                <h1>
                    Building Form
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        create or update
                    </small>
                </h1>
            </div>

            <form:form modelAttribute="buildingEdit" id="listForm" method="GET">
                <div class="row">
                    <div class="col-xs-12">
                        <div class="form-horizontal" role="form">
                            <div class="form-group">
                                <label class="col-xs-3">Ten toa nha</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="name"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Quan</label>
                                <div class="col-xs-9">
                                    <form:select class="form-control" path="district">
                                        <form:option value="">---Chon Quan---</form:option>
                                        <form:options items="${districts}"/>
                                    </form:select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Phuong</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="ward"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Duong</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="street"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Ket cau</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="structure"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">So tang ham</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" type="number" path="numberOfBasement"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Dien tich san</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" type="number" path="floorArea"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Huong</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="direction"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Hang</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="level"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Dien tich thue</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="rentArea" placeholder="Vi du: 100, 200, 300"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Gia thue</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" type="number" path="rentPrice"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Mo ta gia</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="rentPriceDescription"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Phi dich vu</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="serviceFee"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Phi o to</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="carFee"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Phi ngoai gio</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="overtimeFee"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Tien dien</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="electricityFee"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Dat coc</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="deposit"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Thanh toan</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="payment"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Thoi han thue</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="rentTime"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Thoi gian trang tri</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="decorationTime"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Ten quan ly</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="managerName"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">SDT quan ly</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="managerPhone"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Phi moi gioi</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="brokerageFee"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <span class="col-xs-3">Loai toa nha</span>
                                <div class="col-xs-9">
                                    <form:checkboxes items="${typeCodes}" path="typeCode"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Ghi chu</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="note"/>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3">Hinh dai dien</label>
                                <div class="col-xs-9">
                                    <form:input class="form-control" path="image"
                                                placeholder="Vi du: building-1.png hoac /images/buildings/building-1.png"/>
                                    <small class="help-block">Chep file anh vao <code>src/main/resources/static/images/buildings</code> truoc khi luu.</small>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-3"></label>
                                <div class="col-xs-9">
                                    <c:if test="${not empty buildingEdit.id}">
                                        <button type="button" class="btn btn-primary" id="btnAddOrUpdateBuilding">Cap nhat toa nha</button>
                                    </c:if>
                                    <c:if test="${empty buildingEdit.id}">
                                        <button type="button" class="btn btn-primary" id="btnAddOrUpdateBuilding">Them toa nha</button>
                                    </c:if>
                                    <button type="button" class="btn btn-default" id="btnCancel">Huy thao tac</button>
                                </div>
                            </div>
                            <form:hidden path="id" id="buildingId"/>
                        </div>
                    </div>
                </div>
            </form:form>
        </div>
    </div>
</div>

<script>
    $('#btnAddOrUpdateBuilding').click(function () {
        var data = {};
        var typeCode = [];
        var numberFields = ['id', 'numberOfBasement', 'floorArea', 'rentPrice'];
        var decimalFields = ['brokerageFee'];
        var formData = $('#listForm').serializeArray();

        $.each(formData, function (i, v) {
            if (v.name === 'typeCode') {
                typeCode.push(v.value);
                return;
            }

            if (numberFields.indexOf(v.name) !== -1) {
                data[v.name] = v.value === '' ? null : Number(v.value);
                return;
            }

            if (decimalFields.indexOf(v.name) !== -1) {
                data[v.name] = v.value === '' ? null : parseFloat(v.value);
                return;
            }

            data[v.name] = v.value;
        });

        data.typeCode = typeCode;

        if (typeCode.length === 0) {
            window.location.href = "<c:url value='/admin/building-edit?typeCode=require'/>";
            return;
        }

        addOrUpdateBuilding(data);
    });

    function addOrUpdateBuilding(data) {
        $.ajax({
            type: "POST",
            url: "${buildingAPI}",
            data: JSON.stringify(data),
            contentType: "application/json",
            dataType: "JSON",
            success: function () {
                window.location.href = "<c:url value='/admin/building-list?message=success'/>";
            },
            error: function () {
                window.location.href = "<c:url value='/admin/building-edit?message=error'/>";
            }
        });
    }

    $('#btnCancel').click(function () {
        window.location.href = "${buildingList}";
    });
</script>
</body>
</html>
