<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
    Topic 3: JSP Directives (include)
    Topic 6: JSP Actions (jsp:include)
    Topic 10: Session guard - redirect if not logged in
    Shared navigation bar included in all protected pages.
--%>
<%
    String currentUser = (String) session.getAttribute("loggedUser");
    if (currentUser == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<div style="background:#2c3e50;color:#ecf0f1;padding:14px 24px;
            display:flex;justify-content:space-between;align-items:center;
            font-family:Arial,sans-serif;">
    <div style="font-size:20px;font-weight:bold;">&#127979; Student Management Portal</div>
    <div>
        <a href="viewStudents.jsp" style="color:#ecf0f1;text-decoration:none;margin-right:18px;">View Students</a>
        <a href="addStudent.html" style="color:#ecf0f1;text-decoration:none;margin-right:18px;">+ Add Student</a>
        <span style="color:#bdc3c7;margin-right:18px;">Welcome, <strong><%= currentUser %></strong></span>
        <a href="logout.jsp" style="color:#e74c3c;background:#fff;
           padding:5px 12px;border-radius:4px;text-decoration:none;font-weight:bold;">Logout</a>
    </div>
</div>
