<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark text-light">
<div class="text-left p-2 mt-4">
    <a href="home" class="btn btn-outline-light">Back</a>
</div>

<div class="container mt-5">
    <h2 class="text-center mb-4">Reports</h2>

  
    <form method="post" action="reportsFilter" class="mb-4 text-center">
        <select name="filter" class="form-select w-25 d-inline" required>
            <option value="ALL" ${selected == 'ALL' ? 'selected' : ''}>All</option>
            <option value="capital" ${selected == 'capital' ? 'selected' : ''}>Capital</option>
            <option value="revenue" ${selected == 'revenue' ? 'selected' : ''}>Revenue</option>
        </select>
        <button type="submit" class="btn btn-outline-light ms-2">Show</button>
    </form>

    <table class="table table-dark table-hover table-striped">
        <thead>
            <tr>
                <th>Account No</th>
                <th>Name</th>
                <th>Type</th>
                <th>Description</th>
                <th>Current Balance</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="acc" items="${accounts}">
                <tr>
                    <td>${acc.getAccno()}</td>
                    <td>${acc.getAccname()}</td>
                    <td>${acc.getAtype()}</td>
                    <td>${acc.getDescription()}</td>
                    <td>${acc.getCurrentbalance()}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
