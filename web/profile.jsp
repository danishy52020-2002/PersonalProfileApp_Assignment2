<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile Details</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="container">

        <h1>Profile Details</h1>

        <p class="subtitle">
            Your profile has been successfully saved!
        </p>

        <p><strong>Full Name:</strong>
            <c:out value="${profile.name}"/>
        </p>

        <p><strong>Student ID:</strong>
            <c:out value="${profile.studentId}"/>
        </p>

        <p><strong>Program:</strong>
            <c:out value="${profile.program}"/>
        </p>

        <p><strong>Email:</strong>
            <c:out value="${profile.email}"/>
        </p>

        <p><strong>Hobbies:</strong>
            <c:out value="${profile.hobbies}"/>
        </p>

        <p><strong>Self-Introduction:</strong>
            <c:out value="${profile.introduction}"/>
        </p>

        <hr>

        <a href="index.html">Add Another Profile</a>

        <br><br>

        <a href="viewProfiles.jsp">View All Profiles</a>

    </div>

</body>
</html>