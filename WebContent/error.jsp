<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StaffSphere - Error</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">
        <div class="logo-icon">S</div>
        <div>
            <div class="brand-name">StaffSphere</div>
            <div class="brand-tagline">Your Faculty, Your Control</div>
        </div>
    </a>
    <ul class="nav-links">
        <li><a href="index.jsp">&#8962; Dashboard</a></li>
        <li><a href="ViewAllServlet">&#9776; All Staff</a></li>
        <li><a href="AddFacultyServlet">&#43; Add Staff</a></li>
    </ul>
</nav>

<div class="container">
    <div class="card">
        <div class="error-page">
            <div class="error-code">&#9888;</div>
            <h3>Something Went Wrong</h3>
            <p>
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null && !error.isEmpty()) {
                        out.print(error);
                    } else {
                        out.print("An unexpected error occurred. Please try again.");
                    }
                %>
            </p>
            <a href="index.jsp" class="btn btn-primary">&#8962; Go to Dashboard</a>
            &nbsp;
            <a href="ViewAllServlet" class="btn btn-secondary">&#9776; View All Staff</a>
        </div>
    </div>
</div>

<div class="footer">
    &copy; 2024 <strong>StaffSphere</strong> &mdash; Faculty Management Portal
</div>

</body>
</html>
