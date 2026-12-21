<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View All Profiles</title>
    <link rel="stylesheet" href="style.css">

    <style>
        .container {
            max-width: 1200px;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
            color: #333;
        }

        tr:hover {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>

    <div class="container">

        <h1>All Student Profiles</h1>

        <p class="subtitle">
            List of all registered student profiles.
        </p>

        <a href="index.html">Add New Profile</a>

        <br><br>

<form action="viewProfiles.jsp" method="GET">

    <input type="text" name="keyword"
           placeholder="Enter name or student ID">

    <button type="submit">Search</button>

    <a href="viewProfiles.jsp">Reset</a>

</form>
        
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Student ID</th>
                    <th>Program</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                </tr>

                <%
                    String url = "jdbc:derby://localhost:1527/student_profiles";
                    String username = "app";
                    String password = "app";

                    String keyword = request.getParameter("keyword");

                       if (keyword == null) {
                                 keyword = "";
                    }

                           keyword = keyword.trim();

                    String sql = "SELECT * FROM profiles "
                               + "WHERE LOWER(name) LIKE LOWER(?) "
                               + "OR studentId LIKE ? "
                               + "ORDER BY id";

                    try {
                        Class.forName("org.apache.derby.jdbc.ClientDriver");

                       Connection conn = DriverManager.getConnection(url, username, password);

                    try {
                        PreparedStatement ps = conn.prepareStatement(sql);

                        ps.setString(1, "%" + keyword + "%");
                        ps.setString(2, "%" + keyword + "%");

                         ResultSet rs = ps.executeQuery();
         

                            boolean hasData = false;

                            while (rs.next()) {
                                hasData = true;

                                pageContext.setAttribute("id", rs.getInt("id"));
                                pageContext.setAttribute("name", rs.getString("name"));
                                pageContext.setAttribute("studentId", rs.getString("studentId"));
                                pageContext.setAttribute("program", rs.getString("program"));
                                pageContext.setAttribute("email", rs.getString("email"));
                                pageContext.setAttribute("hobbies", rs.getString("hobbies"));
                                pageContext.setAttribute("introduction", rs.getString("introduction"));
                %>

                <tr>
                    <td><c:out value="${id}"/></td>
                    <td><c:out value="${name}"/></td>
                    <td><c:out value="${studentId}"/></td>
                    <td><c:out value="${program}"/></td>
                    <td><c:out value="${email}"/></td>
                    <td><c:out value="${hobbies}"/></td>
                    <td><c:out value="${introduction}"/></td>
                </tr>

                <%
                            }

                            if (!hasData) {
                %>

                <tr>
                    <td colspan="7">No profiles found.</td>
                </tr>

                <%
                            }
                    } finally {
                         conn.close();
                    }
                   } catch (Exception e) {
                       application.log("Unable to retrieve profiles.", e);
                %>

                <tr>
                    <td colspan="7">
                        Unable to retrieve profiles.
                    </td>
                </tr>

                <%
                    }
                %>

            </table>
        </div>

    </div>

</body>
</html>