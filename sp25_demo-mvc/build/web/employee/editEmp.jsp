<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/editEmp.css">
</head>
<body>
    <div class="edit-container">
        <div class="edit-header">
            <i class="fas fa-user-edit"></i>
            <h2>Edit Employee</h2>
        </div>

        <div class="edit-content">
            <form action="${pageContext.request.contextPath}/employees?action=update" method="post">
                <input type="hidden" name="id" value="${emp.id}">

                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" value="${emp.name}" class="form-input" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="${emp.email}" class="form-input" required>
                </div>

                <div class="form-group">
                    <label for="address">Address:</label>
                    <input type="text" id="address" name="address" value="${emp.address}" class="form-input">
                </div>

                <div class="form-group">
                    <label for="dob">Date of Birth:</label>
                    <input type="date" id="dob" name="dob" value="${emp.dobString}" class="form-input" required>
                </div>

                <div class="edit-actions">
                    <button type="submit" class="btn-edit-page btn-edit-update">
                        <i class="fas fa-save"></i> Update
                    </button>
                    
                    <a href="${pageContext.request.contextPath}/employees" class="btn-edit-page btn-edit-cancel">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>

        <div class="edit-footer">
            <p>&copy; 2025 Employee Management System</p>
        </div>
    </div>
</body>
</html>
