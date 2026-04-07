<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><dec:title default="SkyLand - Bất động sản"/></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<c:url value='/web/vendor/bootstrap/css/bootstrap.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/admin/assets/css/font-awesome.min.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/site.css'/>">
</head>
<body>
    <%@ include file="/common/web/header.jsp" %>
    <main class="web-shell">
        <dec:body/>
    </main>
    <%@ include file="/common/web/footer.jsp" %>
    <script src="<c:url value='/web/vendor/jquery/jquery.min.js'/>"></script>
    <script src="<c:url value='/web/vendor/bootstrap/js/bootstrap.bundle.min.js'/>"></script>
</body>
</html>
