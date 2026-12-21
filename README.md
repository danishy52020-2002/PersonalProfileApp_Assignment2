# CSC584 Individual Assignment 2

## Personal Profile Management System

This project is an enhancement of the Personal Profile Application developed in Assignment 1. It allows users to create, save, view and search student profiles using Java EE and a database.

## Features

- Create and submit student profiles.
- Store profile information in a database using JDBC.
- Display submitted profile details.
- View all registered student profiles.
- Search profiles by name or student ID.
- Reset search results.

## Technologies Used

- NetBeans IDE 8.2
- Java JDK 8
- GlassFish Server 4.1.1
- Apache Derby (Java DB)
- JavaBean
- Java Servlet
- JSP and JSTL
- HTML and CSS
- JDBC

## Database Configuration

- Database Name: student_profiles
- Table Name: profiles
- Database URL: jdbc:derby://localhost:1527/student_profiles
- Username: app
- Password: app (local development only)

## How to Run

1. Open the project in NetBeans IDE 8.2.
2. Configure GlassFish Server 4.1.1 and JDK 8.
3. Start the Java DB Server.
4. Create a database named student_profiles with the local development credentials above.
5. Connect to the database and execute database.sql.
6. Add the Java DB Driver library if required.
7. Clean and Build the project.
8. Run the application.

## Unique Feature

The search function allows users to find student profiles by entering a full or partial name or student ID. The name search is case-insensitive.

## Conclusion

This project demonstrates the integration of JavaBean, Servlet, JSP and JDBC in developing a functional web-based Profile Management System.
