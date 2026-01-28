<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark">

<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card bg-secondary text-light p-4 shadow" style="min-width: 350px;">
        <h2 class="text-center mb-3">Register</h2>

        
        <c:if test="${not empty msg}">
            <div class="alert alert-warning text-center">${msg}</div>
        </c:if>

       
        <form method="post" action="register">
            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input id="username" type="text" name="username" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input id="password" type="password" name="password" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="pan" class="form-label">PAN</label>
                <input id="pan" type="text" name="pan" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="aadhar" class="form-label">Aadhar</label>
                <input id="aadhar" type="text" name="aadhar" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">E-Mail</label>
                <input id="email" type="email" name="email" class="form-control" required>
            </div>

            <div class="d-grid mb-2">
                <button type="submit" class="btn btn-danger">Register</button>
            </div>
        </form>

     
        <div class="text-center mt-2">
            <span class="text-light">Already registered?</span>
            <a href="login1" class="btn btn-outline-light btn-sm ms-2">Login</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
