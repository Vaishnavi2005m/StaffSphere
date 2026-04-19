<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.staffsphere.entity.Faculty" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StaffSphere - All Staff</title>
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
        <h2>&#128101; All Faculty Members</h2>
        <p>Complete list of registered staff members.</p>
    </div>

    <!-- Search by ID -->
    <div class="card" style="padding: 20px 28px;">
        <form action="FindFacultyServlet" method="get" class="search-bar">
            <input type="number" name="staffId" placeholder="&#128269;  Search by Staff ID..." />
            <button type="submit" class="btn btn-primary">Search</button>
            <a href="AddFacultyServlet" class="btn btn-primary" style="background: linear-gradient(135deg,#2e7d32,#43a047);">&#43; Add New</a>
        </form>
    </div>

    <!-- Staff Table -->
    <div class="card">
        <div class="table-wrapper">
        <%
            List<Faculty> list = (List<Faculty>) request.getAttribute("facultyList");
            if (list != null && list.size() > 0) {
        %>
            <table>
                <thead>
                    <tr>
                        <th>Staff ID</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Salary (&#8377;)</th>
                        <th>Contact</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Faculty f : list) { %>
                    <tr>
                        <td><strong>#<%= f.getStaffId() %></strong></td>
                        <td><%= f.getStaffname() %></td>
                        <td><span class="badge badge-dept"><%= f.getDepartment() %></span></td>
                        <td><%= f.getDesignation() %></td>
                        <td>&#8377; <%= String.format("%.2f", f.getSalary()) %></td>
                        <td><%= f.getContactno() %></td>
                        <td>
                            <div class="tbl-actions">
                                <a href="FindFacultyServlet?staffId=<%= f.getStaffId() %>" class="view-btn">&#128065; View</a>
                                <a href="UpdateFacultyServlet?staffId=<%= f.getStaffId() %>" class="edit-btn">&#9998; Edit</a>
                                <a href="DeleteFacultyServlet?staffId=<%= f.getStaffId() %>"
                                   class="del-btn"
                                   onclick="return confirm('Are you sure you want to delete <%= f.getStaffname() %>?');">
                                   &#128465; Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div style="text-align:center; padding:50px; color:#aaa;">
                <div style="font-size:48px;">&#128203;</div>
                <h3 style="margin:12px 0 6px; color:#555;">No Records Found</h3>
                <p>Start by adding a new faculty member.</p>
                <br/>
                <a href="AddFacultyServlet" class="btn btn-primary">&#43; Add First Member</a>
            </div>
        <% } %>
        </div>
    </div>

</div>

<div class="footer">
    &copy; 2026 <strong>StaffSphere</strong> &mdash; Faculty Management Portal
</div>

</body>
</html>
