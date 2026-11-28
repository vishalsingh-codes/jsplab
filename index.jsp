<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Entry point: redirect based on session state
    if (session.getAttribute("loggedUser") != null) {
        response.sendRedirect("viewStudents.jsp");
    } else {
        response.sendRedirect("login.html");
    }
%>
