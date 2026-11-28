<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" import="java.sql.*" errorPage="error.jsp" %>
<%--
    Topic 8: JSP with Database (DELETE using PreparedStatement)
    Topic 10: Session guard - only logged-in users can delete
--%>
<%
    // Session guard
    if (session.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.html");
        return;
    }

    String idStr = request.getParameter("id");
    if (idStr != null && !idStr.trim().isEmpty()) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(
                 "jdbc:mysql://localhost:3306/college?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                 "root", "yt600uiop46");   // <-- CHANGE THIS
             PreparedStatement ps = con.prepareStatement(
                 "DELETE FROM students WHERE id = ?")) {
            ps.setInt(1, Integer.parseInt(idStr.trim()));
            ps.executeUpdate();
        }
    }
    response.sendRedirect("viewStudents.jsp");
%>
