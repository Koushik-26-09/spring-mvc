<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%
    // Session validation
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home - Accounting System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">


    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Accounting System</a>
            <div class="d-flex">
                <span class="navbar-text text-white me-3">
                    Welcome, <c:out value="${username}" />
                </span>
                <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
            </div>
        </div>
    </nav>


    <div class="container mt-5">
        <div class="row g-4">


            <div class="col-md-3">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">Create Account</h5>
                        <p class="card-text">Add Capital or Revenue accounts.</p>
                        <a href="createAccount" class="stretched-link"></a>
                    </div>
                </div>
            </div>


            <div class="col-md-3">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">Debits & Credits</h5>
                        <p class="card-text">Record financial transactions.</p>
                        <a href="transaction.jsp" class="stretched-link"></a>
                    </div>
                </div>
            </div>


            <div class="col-md-3">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">Reports</h5>
                        <p class="card-text">View daily expenses and income.</p>
                        <a href="reports" class="stretched-link"></a>
                    </div>
                </div>
            </div>


            <div class="col-md-3">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">Ledger</h5>
                        <p class="card-text">Check balances and transactions.</p>
                        <a href="ledger.jsp" class="stretched-link"></a>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <c:if test="${msg eq 'success'}">
    	<script>alert('Account successfully added!');</script>
	</c:if>

<c:if test="${msg ne null && msg ne 'success'}">
    <script>alert('${msg}');</script>
</c:if>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
