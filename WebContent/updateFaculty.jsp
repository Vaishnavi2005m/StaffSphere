<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.staffsphere.entity.Faculty" %>
<%
    Faculty f = (Faculty) request.getAttribute("faculty");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StaffSphere - Update Faculty</title>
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

    <div class="page-header">
        <h2>&#9998; Update Faculty Member</h2>
        <p>Modify the details and click Save to update.</p>
    </div>

    <% String error = (String) request.getAttribute("error");
       if (error != null && !error.isEmpty()) { %>
    <div class="alert alert-danger">&#9888; <%= error %></div>
    <% } %>

    <div class="card">
        <% if (f != null) { %>
        <form action="UpdateFacultyServlet" method="post">

            <input type="hidden" name="staffId" value="<%= f.getStaffId() %>" />

            <div class="form-row">
                <div class="form-group">
                    <label>Staff ID</label>
                    <input type="text" value="#<%= f.getStaffId() %>" disabled
                           style="background:#f5f5f5; color:#999; cursor:not-allowed;" />
                </div>
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="staffName"
                           value="<%= f.getStaffname() %>" required />
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Department *</label>
                    <input type="text" name="department"
                           value="<%= f.getDepartment() %>" required />
                </div>
                <div class="form-group">
                    <label>Designation *</label>
                    <input type="text" name="designation"
                           value="<%= f.getDesignation() %>" required />
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Salary (&#8377;) *</label>
                    <input type="number" name="salary" step="0.01"
                           value="<%= f.getSalary() %>" required />
                </div>
                <div class="form-group">
                    <label>Contact Number * (10 digits)</label>
                    <input type="text" name="contactNo" maxlength="10"
                           value="<%= f.getContactno() %>" required />
                </div>
            </div>

            <div style="display:flex; gap:12px; margin-top:10px;">
                <button type="submit" class="btn btn-primary">&#10003; Save Changes</button>
                <a href="ViewAllServlet" class="btn btn-secondary">&#8592; Cancel</a>
            </div>

        </form>
        <% } else { %>
        <p style="color:#aaa; text-align:center;">Staff data not found.</p>
        <a href="ViewAllServlet" class="btn btn-secondary" style="margin-top:16px;">&#8592; Back</a>
        <% } %>
    </div>

</div>

<div class="footer">
    &copy; 2026 <strong>StaffSphere</strong> &mdash; Faculty Management Portal
</div>

</body>
</html>
