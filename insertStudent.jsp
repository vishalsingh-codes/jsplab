<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" import="java.sql.*" errorPage="error.jsp" %>
<%--
    Topic 7: JSP with Beans (useBean, setProperty, getProperty)
    Topic 8: JSP with Database (JDBC PreparedStatement + INSERT)
    Topic 9: Error Handling (errorPage="error.jsp")
--%>

<%-- Populate bean from form fields automatically using property="*" --%>
<jsp:useBean id="stu" class="com.lab.Student" scope="request" />
<jsp:setProperty name="stu" property="*" />

<html>
<head>
    <title>Insert Student</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background: #f8f9fa; }
        .c   { max-width: 580px; margin: 30px auto; background: #fff;
               padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.08);
               text-align: center; }
        .ok  { color: #27ae60; font-size: 22px; font-weight: bold; }
        table { margin: 20px auto; width: 90%; border-collapse: collapse; }
        td   { padding: 10px 14px; border: 1px solid #e1e8ed; }
        td:first-child { font-weight: bold; background: #f8f9fa; width: 35%; }
        .btn { display: inline-block; margin-top: 20px; padding: 10px 18px;
               background: #2c3e50; color: white; text-decoration: none;
               border-radius: 4px; margin-right: 8px; }
    </style>
</head>
<body>
<jsp:include page="header.jsp" />

<div class="c">
<%
    // ---- DB Configuration ----
    // Change 'your_password' to your MySQL root password
    String dbUrl  = "jdbc:mysql://localhost:3306/college?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "yt600uiop46";   // <-- CHANGE THIS

    Class.forName("com.mysql.cj.jdbc.Driver");
    try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
         PreparedStatement ps = con.prepareStatement(
             "INSERT INTO students (name, course, marks) VALUES (?, ?, ?)",
             Statement.RETURN_GENERATED_KEYS)) {

        ps.setString(1, stu.getName());
        ps.setString(2, stu.getCourse());
        ps.setDouble(3, stu.getMarks());
        int rows = ps.executeUpdate();

        if (rows > 0) {
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) stu.setId(keys.getInt(1));
            }
%>
    <div class="ok">&#10004; Student Registered Successfully!</div>
    <table>
        <tr><td>Generated ID</td><td><jsp:getProperty name="stu" property="id" /></td></tr>
        <tr><td>Name</td>        <td><jsp:getProperty name="stu" property="name" /></td></tr>
        <tr><td>Course</td>      <td><jsp:getProperty name="stu" property="course" /></td></tr>
        <tr><td>Marks</td>       <td><jsp:getProperty name="stu" property="marks" /></td></tr>
        <tr><td>Grade</td>       <td><b><jsp:getProperty name="stu" property="grade" /></b></td></tr>
    </table>
    <a href="viewStudents.jsp" class="btn">View All Students</a>
    <a href="addStudent.html"  class="btn" style="background:#7f8c8d">Add Another</a>
<%
        }
    }
%>
</div>

<jsp:include page="footer.jsp" />
</body>
</html>
