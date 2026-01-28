<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored = "false" %>
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
     rel="stylesheet"
     integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
     crossorigin="anonymous">
<meta charset="UTF-8">
<title>Register</title>
</head>
	<body class="bg-dark">
	<div class="container d-flex justify-content-center align-items-center vh-100">
	<form method="post" action="register"
	     class="bg-black p-4 rounded shadow-lg"
	     style="min-width: 350px;">
	<h2 class="text-light text-center mb-4">Register</h2>
	<div class="mb-3">
	<label class="form-label text-light" for="username">Username</label>
	<input id="username" type="text" name="username"
	      class="form-control form-control-lg"/>
	</div>
	<div class="mb-4">
	<label class="form-label text-light" for="password">Password</label>
	<input id="password" type="password" name="password"
	      class="form-control form-control-lg"/>
	</div>
	<div class="d-grid mb-3">
	<input type="submit" class="btn btn-secondary btn-lg"
	      value="Register"/>
	</div>
	<a class="btn btn-primary btn-lg w-100" href="login1">Login</a>
	</form>
	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	       integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	       crossorigin="anonymous"></script>
</body>
</html>