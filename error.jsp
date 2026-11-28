<%@ page language="java" isErrorPage="true"
         contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
    Topic 9: Error Handling
    - isErrorPage="true" gives access to implicit 'exception' object
    - Used as errorPage="error.jsp" target from other pages
    - Also mapped in web.xml as 404 and Exception handler
--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Application Error</title>
    <style>
        body  { font-family: Arial, sans-serif; background: #fdf2f2;
                display: flex; justify-content: center; align-items: center;
                min-height: 100vh; margin: 0; }
        .box  { background: #fff; padding: 30px; border-radius: 8px;
                border-left: 6px solid #e74c3c;
                box-shadow: 0 4px 12px rgba(0,0,0,.1); max-width: 550px; width: 90%; }
        h2    { color: #c0392b; margin-top: 0; }
        .msg  { background: #fbeee6; color: #a93226; padding: 12px;
                border-radius: 4px; font-weight: bold; margin-bottom: 18px; }
        .btn  { display: inline-block; padding: 10px 18px; background: #2c3e50;
                color: white; text-decoration: none; border-radius: 4px; margin-right: 8px; }
        .meta { margin-top: 15px; font-size: 12px; color: #95a5a6;
                border-top: 1px solid #eee; padding-top: 10px; }
    </style>
</head>
<body>
<div class="box">
    <h2>&#9888; Something Went Wrong</h2>
    <%
        // Case 1: Forwarded with a human-readable reason (e.g. from loginCheck.jsp)
        String reason = request.getParameter("reason");
        if (reason != null && !reason.trim().isEmpty()) {
    %>
        <div class="msg"><%= reason %></div>
        <a href="login.html" class="btn">Back to Login</a>
    <%
        // Case 2: Uncaught exception routed here via errorPage or web.xml
        } else if (exception != null) {
    %>
        <div class="msg">
            <%= exception.getMessage() != null ? exception.getMessage() : "Unknown error" %>
        </div>
        <div class="meta">
            <strong>Exception type:</strong> <%= exception.getClass().getName() %>
        </div>
        <br>
        <a href="viewStudents.jsp" class="btn">Return to Directory</a>
        <a href="login.html" class="btn" style="background:#7f8c8d">Login Page</a>
    <%
        // Case 3: Generic fallback
        } else {
    %>
        <div class="msg">An unexpected error occurred while processing your request.</div>
        <a href="login.html" class="btn">Back to Login</a>
    <%  } %>
</div>
</body>
</html>
