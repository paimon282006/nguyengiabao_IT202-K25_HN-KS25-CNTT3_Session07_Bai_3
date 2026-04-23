CREATE DATABASE Bai3_Subquery;
USE Bai3_Subquery;

CREATE TABLE Students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255)
);

CREATE TABLE Payments (
    student_id INT,
    payment_date DATE
);

INSERT INTO Students (email) VALUES ('bao@gmail.com'), ('tung@gmail.com'), ('hoa@gmail.com');
INSERT INTO Payments VALUES (1, '2024-01-10'), (3, '2023-12-15');

SELECT email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments p 
    WHERE p.student_id = s.id 
    AND YEAR(p.payment_date) = 2024
);