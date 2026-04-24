CREATE DATABASE CoursePricing;
USE CoursePricing;

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

INSERT INTO Courses (title, price) VALUES
('SQL Cơ bản', 500000),
('SQL Nâng cao', 800000),
('Python Data', 1200000),
('Machine Learning', 2000000),
('Deep Learning', 2500000);

SELECT title,price,price - (
	SELECT AVG(price) 
    FROM Courses
) AS Price_Difference
FROM Courses;

-- cách dùng scalar subquery này sẽ giúp giữ nguyên dòng dữ liệu và tính toán không cần GROUP BY