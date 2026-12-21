package com.personalprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        // Get data from HTML form
        profile.setName(request.getParameter("name"));
        profile.setStudentId(request.getParameter("studentId"));
        profile.setProgram(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        // Database connection
        String url = "jdbc:derby://localhost:1527/student_profiles";
        String username = "app";
        String password = "app";

        String sql = "INSERT INTO profiles "
                + "(name, studentId, program, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            try (Connection conn = DriverManager.getConnection(
                    url, username, password);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, profile.getName());
                ps.setString(2, profile.getStudentId());
                ps.setString(3, profile.getProgram());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());

                ps.executeUpdate();
            }

            // Send ProfileBean object to JSP
            request.setAttribute("profile", profile);

            request.getRequestDispatcher("/profile.jsp")
                   .forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException("Unable to save profile.", e);
        }
    }
}