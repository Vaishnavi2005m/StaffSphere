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
    <title>StaffSphere - Staff Detail</title>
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
        <h2>&#128065; Staff Detail</h2>
        <p>Full information for the selected faculty member.</p>
    </div>

    <% if (f != null) { %>
    <div class="card">

        <!-- Avatar + Name Header -->
        <div style="display:flex; align-items:center; gap:20px; margin-bottom:28px; padding-bottom:22px; border-bottom:1px solid #eee;">
            <div class="avatar-circle">
                <%= f.getStaffname().substring(0, 1).toUpperCase() %>
            </div>
            <div>
                <h2 style="font-size:22px; color:#1a237e;"><%= f.getStaffname() %></h2>
                <p style="color:#888; margin-top:4px;"><%= f.getDesignation() %> &bull; <span class="badge badge-dept"><%= f.getDepartment() %></span></p>
            </div>
        </div>

        <!-- Detail Grid -->
        <div class="detail-grid">
            <div class="detail-item">
                <label>Staff ID</label>
                <p>#<%= f.getStaffId() %></p>
            </div>
            <div class="detail-item">
                <label>Full Name</label>
                <p><%= f.getStaffname() %></p>
            </div>
            <div class="detail-item">
                <label>Department</label>
                <p><%= f.getDepartment() %></p>
            </div>
            <div class="detail-item">
                <label>Designation</label>
                <p><%= f.getDesignation() %></p>
            </div>
            <div class="detail-item">
                <label>Salary</label>
                <p>&#8377; <%= String.format("%.2f", f.getSalary()) %></p>
            </div>
            <div class="detail-item">
                <label>Contact Number</label>
                <p>&#128222; <%= f.getContactno() %></p>
            </div>
        </div>

        <!-- Action Buttons -->
        <div style="display:flex; gap:12px; margin-top:30px; padding-top:20px; border-top:1px solid #eee;">
            <a href="UpdateFacultyServlet?staffId=<%= f.getStaffId() %>" class="btn btn-primary">&#9998; Edit This Record</a>
            <a href="DeleteFacultyServlet?staffId=<%= f.getStaffId() %>"
               class="btn"
               style="background:linear-gradient(135deg,#b71c1c,#e53935); color:#fff;"
               onclick="return confirm('Are you sure you want to delete this staff member?');">
               &#128465; Delete
            </a>
            <a href="ViewAllServlet" class="btn btn-secondary">&#8592; Back to List</a>
        </div>

    </div>
    <% } else { %>
    <div class="card" style="text-align:center; padding:50px;">
        <p style="color:#aaa;">No staff data found.</p>
        <a href="ViewAllServlet" class="btn btn-primary" style="margin-top:16px;">&#8592; Back to List</a>
    </div>
    <% } %>

</div>

<div class="footer">
    &copy; 2026 <strong>StaffSphere</strong> &mdash; Faculty Management Portal
</div>

</body>
</html>
