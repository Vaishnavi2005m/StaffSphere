<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StaffSphere - Add Faculty</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- NAVBAR -->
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

    <div class="page-header">
        <h2>&#10133; Add New Faculty Member</h2>
        <p>Fill in the details below to register a new staff member.</p>
    </div>

    <!-- Error Alert -->
    <% String error = (String) request.getAttribute("error");
       if (error != null && !error.isEmpty()) { %>
    <div class="alert alert-danger">&#9888; <%= error %></div>
    <% } %>

    <div class="card">
        <form action="AddFacultyServlet" method="post">

            <div class="form-row">
                <div class="form-group">
                    <label>Staff ID *</label>
                    <input type="number" name="staffId" placeholder="e.g. 101" required />
                </div>
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="staffName" placeholder="e.g. Dr. Priya Sharma" required />
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Department *</label>
                    <input type="text" name="department" placeholder="e.g. Computer Science" required />
                </div>
                <div class="form-group">
                    <label>Designation *</label>
                    <input type="text" name="designation" placeholder="e.g. Associate Professor" required />
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Salary (&#8377;) *</label>
                    <input type="number" name="salary" step="0.01" placeholder="e.g. 75000" required />
                </div>
                <div class="form-group">
                    <label>Contact Number * (10 digits)</label>
                    <input type="text" name="contactNo" maxlength="10" placeholder="e.g. 9876543210" required />
                </div>
            </div>

            <div style="display:flex; gap:12px; margin-top:8px;">
                <button type="submit" class="btn btn-primary">&#10003; Save Staff Member</button>
                <a href="index.jsp" class="btn btn-secondary">&#8592; Cancel</a>
            </div>

        </form>
    </div>

</div>

<div class="footer">
    &copy; 2026 <strong>StaffSphere</strong> &mdash; Faculty Management Portal
</div>

</body>
</html>
