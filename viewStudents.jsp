<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" import="java.sql.*" errorPage="error.jsp" %>
<%--
    Topic 5: Implicit Objects (request, session, out)
    Topic 8: JSP with Database (JDBC SELECT + DELETE link)
    Exercise 8.2: Search by name keyword (WHERE name LIKE ?)
    Exercise 8.3: Delete links calling deleteStudent.jsp?id=...
--%>
<html>
<head>
    <title>Student Directory</title>
    <style>
        body  { font-family: Arial, sans-serif; margin: 0; background: #f8f9fa; }
        .c    { max-width: 950px; margin: 30px auto; background: #fff;
                padding: 25px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.08); }
        .top  { display: flex; justify-content: space-between; align-items: center; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th,td { padding: 12px 14px; text-align: left; border-bottom: 1px solid #e1e8ed; }
        th    { background: #2c3e50; color: #fff; }
        tr:hover { background: #f1f5f9; }
        .del  { color: #e74c3c; text-decoration: none; font-weight: bold; }
        .add  { background: #27ae60; color: #fff; padding: 9px 16px;
                text-decoration: none; border-radius: 4px; font-weight: bold; }
        .badge { padding: 4px 9px; border-radius: 4px; color: #fff;
                 font-size: 12px; font-weight: bold; }
        .A { background: #27ae60; } .B { background: #2980b9; }
        .C { background: #f39c12; } .F { background: #c0392b; }
        .search input[type=text]   { padding: 8px 12px; border: 1px solid #ccc;
                                     border-radius: 4px; width: 220px; }
        .search input[type=submit] { padding: 8px 14px; background: #2980b9;
                                     color: #fff; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
<jsp:include page="header.jsp" />

<div class="c">
    <div class="top">
        <h2>Student Directory</h2>
        <a href="addStudent.html" class="add">+ Register Student</a>
    </div>

    <%-- Exercise 8.2: Keyword search --%>
    <div class="search" style="margin:16px 0">
        <form action="viewStudents.jsp" method="get">
            <input type="text" name="keyword" placeholder="Search by student name..."
                   value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
            <input type="submit" value="Search">
            <% if (request.getParameter("keyword") != null &&
                   !request.getParameter("keyword").isEmpty()) { %>
                <a href="viewStudents.jsp" style="font-size:13px;margin-left:10px;color:#7f8c8d">Clear</a>
            <% } %>
        </form>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th><th>Full Name</th><th>Course</th>
                <th>Marks</th><th>Grade</th><th>Action</th>
            </tr>
        </thead>
        <tbody>
<%
    // ---- DB Configuration ----
    String dbUrl  = "jdbc:mysql://localhost:3306/college?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "yt600uiop46";   // <-- CHANGE THIS

    Class.forName("com.mysql.cj.jdbc.Driver");
    String  kw    = request.getParameter("keyword");
    boolean hasKw = (kw != null && !kw.trim().isEmpty());
    String  sql   = hasKw
        ? "SELECT * FROM students WHERE name LIKE ? ORDER BY id DESC"
        : "SELECT * FROM students ORDER BY id DESC";

    try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
         PreparedStatement ps = con.prepareStatement(sql)) {

        if (hasKw) ps.setString(1, "%" + kw.trim() + "%");

        try (ResultSet rs = ps.executeQuery()) {
            boolean found = false;
            while (rs.next()) {
                found = true;
                int    id     = rs.getInt("id");
                String name   = rs.getString("name");
                String course = rs.getString("course");
                double marks  = rs.getDouble("marks");
                String grade  = marks >= 75 ? "A"
                              : marks >= 60 ? "B"
                              : marks >= 40 ? "C" : "F";
%>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= course %></td>
                <td><%= String.format("%.2f", marks) %></td>
                <td><span class="badge <%= grade %>"><%= grade %></span></td>
                <td>
                    <%-- Exercise 8.3: Delete link with confirmation --%>
                    <a class="del" href="deleteStudent.jsp?id=<%= id %>"
                       onclick="return confirm('Delete student: <%= name %>?')">Delete</a>
                </td>
            </tr>
<%
            }
            if (!found) {
%>
            <tr>
                <td colspan="6" style="text-align:center;color:#7f8c8d;padding:25px">
                    No student records found.
                </td>
            </tr>
<%          }
        }
    }
%>
        </tbody>
    </table>
</div>

<jsp:include page="footer.jsp" />
</body>
</html>
