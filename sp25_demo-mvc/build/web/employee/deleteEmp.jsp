<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Employee</title>
    <style>
         * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #fdfcfb 0%, #f5f7fa 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            color: #333;
        }

        .container {
            width: 100%;
            max-width: 550px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            color: white;
            padding: 25px 30px;
            text-align: center;
        }

        .header h2 {
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .header i {
            font-size: 36px;
            margin-bottom: 15px;
            display: block;
        }

        .content {
            padding: 30px;
        }

        .warning-message {
            background: #fff4f4;
            border-left: 4px solid #ff6b6b;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 25px;
        }

        .warning-message p {
            margin-bottom: 10px;
            line-height: 1.6;
            color: #555;
        }

        .employee-details {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            border-left: 4px solid #4a6cf7;
        }

        .detail-row {
            display: flex;
            margin-bottom: 12px;
        }

        .detail-label {
            font-weight: 600;
            width: 80px;
            color: #495057;
        }

        .detail-value {
            flex: 1;
            color: #212529;
        }

        .actions {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 14px 28px;
            border-radius: 8px;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 16px;
            min-width: 140px;
        }

        .btn i {
            margin-right: 8px;
        }

        .btn-delete {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            color: white;
        }

        .btn-delete:hover {
            background: linear-gradient(135deg, #ee5a52 0%, #e53935 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(238, 90, 82, 0.4);
        }

        .btn-cancel {
            background: #f8f9fa;
            color: #495057;
            border: 1px solid #dee2e6;
        }

        .btn-cancel:hover {
            background: #e9ecef;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(108, 117, 125, 0.1);
        }

        .footer {
            text-align: center;
            margin-top: 30px;
            color: #6c757d;
            font-size: 14px;
            padding: 20px;
            border-top: 1px solid #e9ecef;
        }
        
        /* Hiệu ứng nền toàn trang */
body {
    background: linear-gradient(135deg, #fdfcfb 0%, #f5f7fa 100%);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
    color: #333;
    animation: fadeInBg 2s ease-in-out;
}

/* Container trượt nhẹ khi load */
.container {
    width: 100%;
    max-width: 550px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    overflow: hidden;
    animation: slideUp 0.1s ease-out;
}

/* Header vào với hiệu ứng scale */
.header {
    background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
    color: white;
    padding: 25px 30px;
    text-align: center;
    animation: popIn 1s ease-in-out;
}

/* Warning rung nhẹ khi hiển thị */
.warning-message {
    background: #fff4f4;
    border-left: 4px solid #ff6b6b;
    padding: 20px;
    border-radius: 8px;
    margin-bottom: 25px;
    animation: shake 0.2s ease-in-out;
}

/* Nút delete và cancel có hiệu ứng bấm */
.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 14px 28px;
    border-radius: 8px;
    font-weight: 500;
    text-decoration: none;
    transition: all 0.3s ease;
    border: none;
    cursor: pointer;
    font-size: 16px;
    min-width: 140px;
    transform: scale(1);
}

/* Hiệu ứng khi hover */
.btn:hover {
    transform: scale(1.05);
}

/* Footer fade in */
.footer {
    text-align: center;
    margin-top: 30px;
    color: #6c757d;
    font-size: 14px;
    padding: 20px;
    border-top: 1px solid #e9ecef;
    animation: fadeIn 1.5s ease-in-out;
}

/* ========== KEYFRAMES ========== */
@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}

@keyframes fadeInBg {
    from { opacity: 0; background-position: left top; }
    to { opacity: 1; background-position: right bottom; }
}

@keyframes slideUp {
    from { transform: translateY(30px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

@keyframes popIn {
    0% { transform: scale(0.8); opacity: 0; }
    100% { transform: scale(1); opacity: 1; }
}

@keyframes shake {
    0% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    50% { transform: translateX(5px); }
    75% { transform: translateX(-5px); }
    100% { transform: translateX(0); }
}
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <i class="fas fa-exclamation-triangle"></i>
            <h2>Confirm Deletion</h2>
        </div>

        <div class="content">
            <div class="warning-message">
                <p><strong>Warning:</strong> This action cannot be undone. Deleting an employee will permanently remove all their information from the system.</p>
            </div>

            <div class="employee-details">
                <p>Are you sure you want to delete the following employee?</p>
                
                <div class="detail-row">
                    <span class="detail-label">ID:</span>
                    <span class="detail-value">${emp.id}</span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">Name:</span>
                    <span class="detail-value"><b>${emp.name}</b></span>
                </div>
                
                <div class="detail-row">
                    <span class="detail-label">Email:</span>
                    <span class="detail-value">${emp.email}</span>
                </div>

                <c:if test="${not empty emp.address}">
                <div class="detail-row">
                    <span class="detail-label">Address:</span>
                    <span class="detail-value">${emp.address}</span>
                </div>
                </c:if>

                <c:if test="${not empty emp.dob}">
                <div class="detail-row">
                    <span class="detail-label">DOB:</span>
                    <span class="detail-value">${emp.dobString}</span>
                </div>
                </c:if>
            </div>

            <form action="${pageContext.request.contextPath}/employees?action=delete" method="post">
                <input type="hidden" name="id" value="${emp.id}">
                
                <div class="actions">
                    <button type="submit" class="btn btn-delete">
                        <i class="fas fa-trash"></i> Delete
                    </button>
                    
                    <a href="${pageContext.request.contextPath}/employees" class="btn btn-cancel">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>

        <div class="footer">
            <p>&copy; 2025 Employee Management System</p>
        </div>
    </div>
</body>
</html>
