<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
    Topic 10: Session Tracking
    logout.jsp - Invalidates the user session and redirects to login
--%>
<%
    if (session != null) {
        session.invalidate(); // Destroy session and all stored attributes
    }
    response.sendRedirect("login.html");
%>
