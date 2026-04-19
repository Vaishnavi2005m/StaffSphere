<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.staffsphere.entity.Faculty" %>
<%@ page import="com.staffsphere.service.FacultyServiceImpl" %>
<%
    FacultyServiceImpl svc = new FacultyServiceImpl();
    List<Faculty> allStaff = svc.findAll();
    int totalStaff = allStaff.size();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StaffSphere - Dashboard</title>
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

<!-- MAIN CONTENT -->
<div class="container">

    <!-- Page Header -->
    <div class="page-header">
        <h2>&#128196; Dashboard</h2>
        <p>Welcome to StaffSphere &mdash; Faculty Management Portal</p>
    </div>

    <!-- Stats Cards -->
    <div class="stats-grid">
        <div class="stat-card blue">
            <div class="stat-icon">&#128101;</div>
            <div class="stat-info">
                <h3><%= totalStaff %></h3>
                <p>Total Faculty Members</p>
            </div>
        </div>
        <div class="stat-card orange">
            <div class="stat-icon">&#127979;</div>
            <div class="stat-info">
                <h3>Active</h3>
                <p>System Status</p>
            </div>
        </div>
        <div class="stat-card green">
            <div class="stat-icon">&#9989;</div>
            <div class="stat-info">
                <h3>Ready</h3>
                <p>Database Connected</p>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="card">
        <div class="page-header" style="margin-bottom:20px;">
            <h2 style="font-size:18px;">&#9889; Quick Actions</h2>
        </div>
        <div class="actions-grid">
            <a href="ViewAllServlet" class="action-btn primary">
                <div class="btn-icon">&#128203;</div>
                <div>
                    <div>View All Staff</div>
                    <div style="font-size:11px; opacity:0.8; font-weight:400;">See complete faculty list</div>
                </div>
            </a>
            <a href="AddFacultyServlet" class="action-btn success">
                <div class="btn-icon">&#10133;</div>
                <div>
                    <div>Add New Staff</div>
                    <div style="font-size:11px; opacity:0.8; font-weight:400;">Register a new faculty member</div>
                </div>
            </a>
            <a href="viewAll.jsp" class="action-btn warning">
                <div class="btn-icon">&#128269;</div>
                <div>
                    <div>Search Staff</div>
                    <div style="font-size:11px; opacity:0.8; font-weight:400;">Find by ID or browse</div>
                </div>
            </a>
            <a href="ViewAllServlet" class="action-btn danger">
                <div class="btn-icon">&#128204;</div>
                <div>
                    <div>Manage Records</div>
                    <div style="font-size:11px; opacity:0.8; font-weight:400;">Edit or remove staff records</div>
                </div>
            </a>
        </div>
    </div>

    <!-- Recent Staff Preview -->
    <div class="card">
        <div class="page-header" style="margin-bottom:20px;">
            <h2 style="font-size:18px;">&#128203; Recent Staff</h2>
        </div>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <% 
                    int count = 0;
                    for (Faculty f : allStaff) {
                        if (count >= 5) break;
                %>
                    <tr>
                        <td><strong>#<%= f.getStaffId() %></strong></td>
                        <td><%= f.getStaffname() %></td>
                        <td><span class="badge badge-dept"><%= f.getDepartment() %></span></td>
                        <td><%= f.getDesignation() %></td>
                        <td>
                            <div class="tbl-actions">
                                <a href="FindFacultyServlet?staffId=<%= f.getStaffId() %>" class="view-btn">View</a>
                                <a href="UpdateFacultyServlet?staffId=<%= f.getStaffId() %>" class="edit-btn">Edit</a>
                            </div>
                        </td>
                    </tr>
                <% count++; } %>
                <% if (totalStaff == 0) { %>
                    <tr>
                        <td colspan="5" style="text-align:center; padding:30px; color:#aaa;">
                            No staff records found. <a href="AddFacultyServlet" style="color:#3949ab;">Add one now!</a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% if (totalStaff > 5) { %>
        <div style="margin-top:16px; text-align:right;">
            <a href="ViewAllServlet" class="btn btn-secondary">View All <%= totalStaff %> Records &rarr;</a>
        </div>
        <% } %>
    </div>

</div>

<!-- FOOTER -->
<div class="footer">
    &copy; 2026 <strong>StaffSphere</strong> &mdash; Faculty Management Portal &mdash; Made with <span>&#10084;</span>
</div>

</body>
</html>
