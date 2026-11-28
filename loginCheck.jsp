<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
    Topic 10: Session Tracking with HttpSession
    loginCheck.jsp - Validates credentials and creates session
--%>
<%
    String user = request.getParameter("user");
    String pass = request.getParameter("pass");

    if ("admin".equals(user) && "1234".equals(pass)) {
        session.setAttribute("loggedUser", user);
        session.setMaxInactiveInterval(10 * 60); // 10 minutes timeout
        response.sendRedirect("viewStudents.jsp");
        return; // Important: stop further processing
    } else {
%>
<jsp:forward page="error.jsp">
    <jsp:param name="reason" value="Invalid username or password. Please try again." />
</jsp:forward>
<%
    }
%>
