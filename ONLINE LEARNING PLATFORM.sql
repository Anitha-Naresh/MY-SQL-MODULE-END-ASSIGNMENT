create database Online_Learning_Platform;
USE Online_Learning_Platform;
Create table Learners (
	learner_id int primary key,
    Full_name varchar(50) Not Null,
    Country varchar(40) Not Null
);
 create table Courses (
	Course_id int Primary Key,
    Course_name varchar(50),
    Category varchar(50),
    Unit_Price Decimal(5,2) Not Null
   );
create table Purchases (
	Purchase_id int Primary Key,
    Learner_id int Not Null,
    Course_id int Not Null,
    Quantity int Not Null,
    Purchase_date date Not Null,
    
Foreign Key (Learner_id)
References Learners(Learner_id),

Foreign Key (Course_id)
References Courses(Course_id)

);

ALTER TABLE Courses
MODIFY COLUMN Unit_Price DECIMAL(10,2) NOT NULL;

INSERT INTO Learners(learner_id , Full_name, Country)
values
(1, 'Anitha', 'India'),
(2, 'Naresh', 'Germany'),
(3, 'Sanoj', 'Poland'),
(4, 'Kalaiselvi','Finland'),
(5, 'Lathika','America');

INSERT INTO Courses(Course_id,Course_name,Category,Unit_Price)	
VALUES
(101, 'Python for Beginners', 'Beginner', 5000.00),
(102, 'SQL for Data Analysis', 'Data Analytics', 8000.00),
(103, 'Power BI Dashboard', 'Data Visualization', 12000.00),
(104, 'Advanced Python', 'Programming', 15000.00),
(105, 'Machine Learning Fundamentals', 'Artificial Intelligence', 20000.00);

INSERT INTO Purchases(Purchase_id, Learner_id, Course_id, Quantity, Purchase_date)
VALUES
(1, 1, 101, 2, '2026-01-10'),
(2, 1, 102, 1, '2026-02-15'),
(3, 2, 103, 1, '2026-01-20'),
(4, 2, 102, 2, '2026-03-05'),
(5, 3, 101, 1, '2026-02-10'),
(6, 4, 104, 1, '2026-01-25'),
(7, 5, 103, 2, '2026-02-28'),
(8, 4, 102, 1, '2026-03-10');																																																																																																																																																																																																																																																																																																																																																																							

SELECT * FROM LEARNERS;
SELECT * FROM Courses;
SELECT * FROM Purchases;

-- DATA EXPLORATION USING JOINS
-- INNER JOIN
SELECT
    l.full_name AS Learner_Name,
    c.Course_name AS course_Name,
    c.Category AS category,
    p.quantity AS Quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM purchases p
INNER JOIN learners l
    ON p.learner_id = l.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
ORDER BY (p.quantity * c.unit_price) DESC;

-- LEFT JOIN
SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM learners l
LEFT JOIN purchases p
    ON l.learner_id = p.learner_id
LEFT JOIN courses c
    ON p.course_id = c.course_id
ORDER BY (p.quantity * c.unit_price) DESC;
    
    -- RIGHT JOIN
SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM purchases p
RIGHT JOIN courses c
    ON p.course_id = c.course_id
LEFT JOIN learners l
    ON p.learner_id = l.learner_id
ORDER BY (p.quantity * c.unit_price) DESC;
    
    
    -- CORE ANALYTICAL QUERIES
    -- Display Each Learner's Total Spending With Their Country
SELECT
    l.full_name AS Learner_Name,
    l.country AS Country,
    FORMAT(SUM(p.quantity * c.unit_price), 2) AS Total_Spending
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY SUM(p.quantity * c.unit_price) DESC;    
	
   -- Show Each Category's Total Revenue and Number of Unique Learners 

SELECT
    c.category AS Category,
    FORMAT(SUM(p.quantity * c.unit_price), 2) AS Total_Revenue,
    COUNT(DISTINCT p.learner_id) AS Unique_Learners
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category
ORDER BY SUM(p.quantity * c.unit_price) DESC;   

-- List learners who purchased from more than one category.
SELECT
    l.full_name AS Learner_Name,
    COUNT(DISTINCT c.category) AS Number_of_Categories
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1;

-- Identify courses never purchased.

SELECT
    c.course_id,
    c.course_name,
    c.category
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;

  -- Subqueries & Correlated Subqueries

-- Find learners whose total spending is above the average learner spending.

SELECT
    l.full_name AS Learner_Name,
    SUM(p.quantity * c.unit_price) AS Total_Spending
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING SUM(p.quantity * c.unit_price) >
(
    SELECT AVG(learner_total)
    FROM
    (
        SELECT
            SUM(p2.quantity * c2.unit_price) AS learner_total
        FROM purchases p2
        INNER JOIN courses c2
            ON p2.course_id = c2.course_id
        GROUP BY p2.learner_id
    ) AS average_spending
);

-- Display courses whose price is higher than any course in the ‘Beginner’ category.

SELECT
    course_id,
    course_name,
    category,
    unit_price
FROM courses
WHERE unit_price > ANY
(
    SELECT unit_price
    FROM courses
    WHERE category = 'Beginner'
);

-- Find Learners Who Spent More Than the Average Spending in Their Country

SELECT
    l.full_name AS Learner_Name,
    l.country AS Country,
    SUM(p.quantity * c.unit_price) AS Total_Spending
FROM learners l
INNER JOIN purchases p
    ON l.learner_id = p.learner_id
INNER JOIN courses c
    ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
HAVING SUM(p.quantity * c.unit_price) >
(
    SELECT AVG(country_total)
    FROM
    (
        SELECT
            SUM(p2.quantity * c2.unit_price) AS country_total
        FROM learners l2
        INNER JOIN purchases p2
            ON l2.learner_id = p2.learner_id
        INNER JOIN courses c2
            ON p2.course_id = c2.course_id
        WHERE l2.country = l.country
        GROUP BY l2.learner_id
    ) AS country_average
);

-- CTE, CASE, View, and NULL Handling

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        SUM(p.quantity * c.unit_price) AS Total_Spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT
    learner_id,
    full_name,
    FORMAT(Total_Spending, 2) AS Total_Spending
FROM learner_spending
WHERE Total_Spending > 10000
ORDER BY Total_Spending DESC;


-- CASE Expression

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name,
        SUM(p.quantity * c.unit_price) AS Total_Spending
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT
    full_name AS Learner_Name,
    FORMAT(Total_Spending, 2) AS Total_Spending,
    CASE
        WHEN Total_Spending > 15000 THEN 'High Value'
        WHEN Total_Spending BETWEEN 8000 AND 15000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Learner_Category
FROM learner_spending
ORDER BY Total_Spending DESC;

-- NULL Handling
SELECT
    c.course_name AS Course_Name,
    c.category AS Category,
    IFNULL(COUNT(p.purchase_id), 0) AS Purchase_Count
FROM courses c
LEFT JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.course_id, c.course_name, c.category
ORDER BY Purchase_Count DESC;

-- Create a View – category_performance_view

CREATE OR REPLACE VIEW category_performance_view AS
SELECT
    c.category AS Category,
    SUM(p.quantity * c.unit_price) AS Total_Revenue,
    COUNT(p.purchase_id) AS Number_of_Purchases,
    AVG(p.quantity * c.unit_price) AS Average_Revenue_Per_Purchase
FROM courses c
INNER JOIN purchases p
    ON c.course_id = p.course_id
GROUP BY c.category;

-- Display the View

SELECT
    Category,
    FORMAT(Total_Revenue, 2) AS Total_Revenue,Course_id
    Number_of_Purchases,
    FORMAT(Average_Revenue_Per_Purchase, 2) AS Average_Revenue_Per_Purchase
FROM category_performance_view
ORDER BY Total_Revenue DESC;