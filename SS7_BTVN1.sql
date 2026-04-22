CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    instructor_id INT,
    price DECIMAL(10, 2)
);
INSERT INTO Courses (title, instructor_id, price) 
VALUES 
('Lập trình C cơ bản', 5, 500.00),    
('Web Design Pro', 5, 800.00),        
('Python cho AI', 10, 500.00),        
('Marketing Online', 11, 800.00),
('Nấu ăn cơ bản', 12, 200.00);

SELECT 
    title, 
    price
FROM Courses
WHERE price IN (
    SELECT DISTINCT price 
    FROM Courses 
    WHERE instructor_id = 5
);