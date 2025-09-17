<%-- 
    Document   : listEmp
    Created on : Sep 12, 2025, 8:08:11 AM
    Author     : ADMIN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listEmp.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h1>Employee List</h1>
                <p>Manage your organization's employees</p>
            </div>
            <div class="employee-count">
                <i class="fas fa-users"></i> 
                <span>${employees.size()} Employees</span>
            </div>
        </div>

        <div class="content">
            <div class="actions">
                <a href="${pageContext.request.contextPath}/employee/createEmp.jsp" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Add New Employee
                </a>
                
                <form action="${pageContext.request.contextPath}/employees" method="get" class="search-box">
                    <input type="hidden" name="action" value="search">
                    <input type="text" class="search-input" name="query" placeholder="Search employees...">
                    <button type="submit" class="search-btn"><i class="fas fa-search"></i></button>
                </form>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Address</th>
                            <th>DOB</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty employees}">
                                <c:forEach var="emp" items="${employees}">
                                    <tr>
                                        <td>${emp.id}</td>
                                        <td>${emp.name}</td>
                                        <td>${emp.email}</td>
                                        <td>${emp.address}</td>
                                        <td>${emp.dobString}</td>
                                        <td>
                                            <div class="action-cell">
                                                <!-- Edit Button -->
                                                <form action="${pageContext.request.contextPath}/employees" method="get" style="display:inline;">
                                                    <input type="hidden" name="action" value="editForm">
                                                    <input type="hidden" name="id" value="${emp.id}">
                                                    <button type="submit" class="btn-action btn-edit">
                                                        <i class="fas fa-edit"></i> Edit
                                                    </button>
                                                </form>

                                                <!-- Delete Button -->
                                                <form action="${pageContext.request.contextPath}/employees" method="get" style="display:inline;">
                                                    <input type="hidden" name="action" value="deleteForm">
                                                    <input type="hidden" name="id" value="${emp.id}">
                                                    <button type="submit" class="btn-action btn-delete">
                                                        <i class="fas fa-trash"></i> Delete
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="6" class="no-data">
                                        <i class="fas fa-info-circle" style="font-size: 48px; margin-bottom: 15px;"></i>
                                        <h3>No employees found</h3>
                                        <p>Add your first employee using the "Add New Employee" button</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2025 Employee Management System | Developed by Your Company</p>
    </div>
</body>
</html>
