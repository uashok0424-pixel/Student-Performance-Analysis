CREATE DATABASE student_analysis;

USE student_analysis;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    os INT,
    dbms INT,
    java INT,
    attendance INT
);

INSERT INTO students VALUES
(106, 'Ashok', 85, 78, 90, 92),
(107, 'Akhil', 65, 70, 68, 80),
(108, 'Arjun', 95, 88, 91, 97),
(109, 'Siddu', 72, 75, 70, 85),
(110, 'Vaibhav', 55, 60, 58, 65);

SELECT * FROM students;

ALTER TABLE students
ADD total INT,
ADD percentage FLOAT;

UPDATE students
SET total = os + dbms + java,
percentage = (os + dbms + java)/3
WHERE student_id > 0;

SELECT * FROM students;
SELECT name, total
FROM students
ORDER BY total DESC
LIMIT 1;
SELECT *
FROM students
WHERE attendance < 75;
SELECT *
FROM students
WHERE total > (
    SELECT AVG(total)
    FROM students
);