<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Create Employee</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/createEmp.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>Create New Employee</h2>
            <p>Add employee information to the system</p>
        </div>

        <c:if test="${not empty error}">
            <p style="color:red; font-weight:bold;">${error}</p>
        </c:if>

        <form action="${pageContext.request.contextPath}/employees?action=create" method="post">
            <div class="form-group">
                <label for="id">Employee ID:</label>
                <input type="number" id="id" name="id" class="form-input" required>
            </div>
            
            <div class="form-group">
                <label for="name">Full Name:</label>
                <input type="text" id="name" name="name" class="form-input" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" class="form-input" required>
            </div>
            
            <div class="form-group">
                <label for="address">Address:</label>
                <input type="text" id="address" name="address" class="form-input" required>
            </div>

            <div class="form-group">
                <label for="dob">Date of Birth:</label>
                <input type="date" id="dob" name="dob" class="form-input" required>
            </div>
            
            <button type="submit" class="submit-btn">Create Employee</button>
        </form>
    </div>
    
    <div class="footer">
        &copy; 2025 Employee Management System
    </div>
</body>
</html>
