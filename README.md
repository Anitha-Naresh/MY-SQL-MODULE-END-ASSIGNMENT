Project Title

Analyzing E-Learning Platform Purchases Using MySQL

Problem Statement

An online learning platform sells various digital courses to learners across different countries. Each learner can purchase multiple courses, and each course belongs to a specific category.

The purpose of this project is to analyze e-learning purchase data using MySQL and derive meaningful insights about:
Sales trends
Learner purchasing behavior
Popular courses
Course category performance
Learner spending patterns
The project uses a relational database consisting of three related tables: learners, courses, and purchases.

Project Objectives

The main objectives of this project are:

To create and manage a relational database using MySQL.
To establish relationships between learners, courses, and purchases.
To analyze purchase and revenue data using SQL queries.
To identify top-performing courses and categories.
To analyze learner spending behavior.
To use advanced SQL concepts such as Joins, Subqueries, CTEs, CASE expressions, NULL handling, and Views.
To derive meaningful business insights and recommendations from the data.

Database Details

Database Name: elearning_platform

The database contains the following three tables.

1. Learners Table

Stores information about learners.

Column Name	Description
learner_id	Primary Key – uniquely identifies each learner
full_name	Name of the learner
country	Country of residence
2. Courses Table

Stores information about the available courses.

Column Name	Description
course_id	Primary Key – uniquely identifies each course
course_name	Name of the course
category	Category of the course
unit_price	Price of one course
3. Purchases Table

Stores information about course purchases made by learners.

Column Name	Description
purchase_id	Primary Key – uniquely identifies each purchase
learner_id	Foreign Key referencing the Learners table
course_id	Foreign Key referencing the Courses table
quantity	Number of courses purchased
purchase_date	Date of purchase
Database Relationships

The database follows a relational structure:

Learners → Purchases ← Courses

One learner can make multiple purchases.
One course can appear in multiple purchase records.
The learner_id in the Purchases table is linked to the Learners table.
The course_id in the Purchases table is linked to the Courses table.
Sample Data Used

The project uses:

5 learners
5 courses from different categories
8 purchase records

One course is intentionally kept without any purchase record to demonstrate:

Identification of courses never purchased
LEFT/RIGHT JOIN operations
NULL handling using IFNULL() or COALESCE()
SQL Concepts Used

The following SQL concepts were implemented in this project:

CREATE DATABASE
USE
CREATE TABLE
PRIMARY KEY
FOREIGN KEY
NOT NULL
INSERT INTO
SELECT
INNER JOIN
LEFT JOIN
RIGHT JOIN
ORDER BY
GROUP BY
HAVING
LIMIT
Aggregate Functions:
SUM()
COUNT()
AVG()
COUNT(DISTINCT ...)
Subqueries
Correlated Subqueries
Common Table Expressions (WITH / CTE)
CASE
IFNULL()
FORMAT()
CREATE VIEW
CREATE OR REPLACE VIEW

Assignment Tasks Completed
1. Database Setup and Data Entry

A new MySQL database named elearning_platform was created.

Three tables were created:

learners
courses
purchases

Primary keys and foreign keys were used to establish relationships and maintain data integrity.

Sample learner, course, and purchase records were inserted successfully.

2. Data Exploration Using Joins

The following joins were used:

INNER JOIN

Used to combine matching records from Learners, Purchases, and Courses.

The output displays:

Learner Name
Course Name
Category
Quantity
Total Amount
Purchase Date
LEFT JOIN

Used to display all learners, including learners without matching purchase records.

RIGHT JOIN

Used to display all courses, including courses that have not been purchased.

Column aliases, currency formatting, and sorting by highest total amount were applied.

3. Core Analytical Queries

The following business questions were analyzed:

Q1. Learner Total Spending

Calculated each learner's total spending along with their country.

Q2. Top 3 Most Purchased Courses

Identified the three courses with the highest total purchase quantity.

Q3. Category Performance

Calculated:

Total revenue for each category
Number of unique learners purchasing from each category
Q4. Multi-Category Learners

Identified learners who purchased courses from more than one category.

Q5. Courses Never Purchased

Identified courses that do not have any associated purchase records.

4. Subqueries and Correlated Subqueries
Q6. Above-Average Spending

Identified learners whose total spending is above the average learner spending.

Q7. Course Price Comparison

Displayed courses whose price is higher than any course in the Beginner category.

Q8. Country-Wise Average Spending

Identified learners whose spending is greater than the average spending of learners in their respective country.

5. CTE, CASE, NULL Handling and View
Q9. Common Table Expression (CTE)

A CTE was used to calculate total spending for each learner and display learners whose spending is above ₹10,000.

Q10. CASE Expression

Learners were classified based on their total spending:

Above ₹15,000 – High Value
₹8,000 to ₹15,000 – Medium Value
Below ₹8,000 – Low Value
Q11. NULL Handling

IFNULL() was used to replace NULL purchase counts with 0 when displaying all courses.

Q12. View

A view named:

category_performance_view

was created to display:

Category
Total Revenue
Number of Purchases
Average Revenue per Purchase

This view can be reused to analyze category performance without repeatedly writing the complete query.

Key Insights

The analysis helps identify:

Learners with high total spending.
The most popular courses based on purchase quantity.
Categories generating higher revenue.
Learners interested in multiple course categories.
Courses that have not yet been purchased.
High-value, medium-value, and low-value learners.
Differences in learner spending across countries.
Business Recommendations
Focus marketing efforts on top-performing courses and categories to increase revenue.
Promote courses that have not been purchased through discounts, improved descriptions, advertisements, or free introductory lessons.
Use cross-selling strategies to recommend related courses to learners who purchase from multiple categories.
Target high-value learners with premium courses, advanced learning paths, and personalized recommendations.
Encourage additional purchases from low-value learners through bundled courses and special offers.
Analyze country-wise spending patterns to identify strong markets and develop targeted marketing strategies.
Regularly use the category_performance_view to monitor category performance and support business decision-making.
Key Learning Outcomes

Through this project, I learned:

How to design a relational database in MySQL.
How to create tables with Primary and Foreign Key relationships.
How to insert and manage data.
How to combine multiple tables using different types of Joins.
How to perform analytical queries using aggregate functions.
How to use GROUP BY, HAVING, and LIMIT.
How to work with Subqueries and Correlated Subqueries.
How to use Common Table Expressions (CTEs).
How to classify data using CASE expressions.
How to handle missing values using IFNULL().
How to create and use SQL Views.
How SQL can be used to generate meaningful business insights from purchase data.
Conclusion

This project successfully demonstrates the use of MySQL for analyzing e-learning platform purchase data. A relational database was created using the Learners, Courses, and Purchases tables, with appropriate Primary Key and Foreign Key relationships.

The analysis used a wide range of SQL concepts, including Joins, Aggregate Functions, GROUP BY, HAVING, Subqueries, CTEs, CASE expressions, NULL handling, and Views.

The results provide meaningful insights into learner behavior, course popularity, category performance, and revenue trends. These insights can help the management team make data-driven decisions regarding marketing strategies, course promotions, learner engagement, and business growth.
