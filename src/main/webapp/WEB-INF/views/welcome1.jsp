<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored = "false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>User Info</h1>
	<h3>User Id: <c:out value="${user.getUserid() }"></c:out> <br />
	User name: <c:out value="${user.getUsername() }"></c:out></h3>
</body>
</html>