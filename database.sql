-- CSC584 Individual Assignment 2
-- Personal Profile Management System
-- Database Name: student_profiles
-- Database Engine: Apache Derby (Java DB)

CREATE TABLE profiles (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    studentId VARCHAR(20) NOT NULL,
    program VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    hobbies VARCHAR(255) NOT NULL,
    introduction VARCHAR(1000) NOT NULL
);