<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>New Account Creation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark">

<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card bg-secondary text-light p-4 shadow" style="min-width: 400px;">
        <h2 class="text-center mb-3">New Account</h2>

        <!-- Display message if any -->
        <c:if test="${not empty msg}">
            <div class="alert alert-warning text-center">${msg}</div>
        </c:if>

        <!-- Account Form -->
        <form method="post" action="accounthead">
            <div class="mb-3">
                <label for="aname" class="form-label">Account Name</label>
                <input id="aname" type="text" name="aname" class="form-control" required>
            </div>

            <div class="mb-3">
                <label for="description" class="form-label">Description</label>
                <input id="description" type="text" name="description" class="form-control">
            </div>

            <div class="mb-3">
                <label for="atype" class="form-label">Choose Account Type</label>
                <select id="atype" name="atype" class="form-select" required>
                    <option value="">-- Select Type --</option>
                    <option value="capital">CAPITAL</option>
                    <option value="revenue">REVENUE</option>
                </select>
            </div>

            <div class="mb-3">
                <label for="balance" class="form-label">Initial Balance</label>
                <input id="balance" type="number" name="balance" class="form-control" min="0" step="0.01">
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-warning">Add Account Head</button>
            </div>
        </form>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
