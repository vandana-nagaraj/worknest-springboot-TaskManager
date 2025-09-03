<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - WorkNest</title>
    <%@ include file="_head.jspf" %>
    <style>
        .error-container {
            text-align: center;
            padding: 40px 0;
        }
        .error-code {
            font-size: 120px;
            font-weight: 700;
            color: #f44336;
            margin-bottom: 0;
        }
        .error-message {
            font-size: 24px;
            margin: 20px 0;
        }
        .error-details {
            margin: 30px 0;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
            text-align: left;
        }
    </style>
</head>
<body>
    <%@ include file="_header.jspf" %>
    
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card border-0 shadow-sm">
                    <div class="card-body error-container">
                        <h1 class="error-code">${status}</h1>
                        <h2 class="error-message">
                            <% 
                            Object statusCode = request.getAttribute("javax.servlet.error.status_code");
                            String errorMessage = (String) request.getAttribute("errorMessage");
                            
                            if (errorMessage != null) {
                                out.print(errorMessage);
                            } else if (statusCode != null) {
                                if (statusCode.equals(404)) { %>
                                    Page Not Found
                                <% } else if (statusCode.equals(500)) { %>
                                    Internal Server Error
                                <% } else { %>
                                    An Error Occurred
                                <% }
                            } else { %>
                                An Error Occurred
                            <% } %>
                        </h2>
                        <p class="text-muted">
                            ${message != null ? message : (param.message != null ? param.message : 'No message available')}
                        </p>
                        
                        <div class="error-details">
                            <p><strong>Error Details:</strong></p>
                            <p>Status Code: ${status != null ? status : 'Unknown'}</p>
                            <p>Error Type: ${type != null ? type : 'Unknown'}</p>
                            <p>Timestamp: <%= new java.util.Date() %></p>
                        </div>
                        
                        <div class="mt-4">
                            <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-primary">
                                <i class="bi bi-house-door me-2"></i>Return to Dashboard
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="_footer.jspf" %>
</body>
</html>