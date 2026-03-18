CREATE DATABASE customer_etl_db;

USE customer_etl_db;

CREATE TABLE customers (
    Customer_ID INT,
    Name VARCHAR(50),
    City VARCHAR(50),
    Monthly_Sales INT,
    Income INT,
    Region VARCHAR(50)
);

INSERT INTO customers VALUES
(101, 'Rahul Mehta', 'Mumbai', 12000, 65000, 'West'),
(104, 'Neha Singh', 'Delhi', NULL, NULL, 'North'),
(102, 'Anjali Rao', 'Bengaluru', NULL, NULL, 'South'),
(105, 'Amit Verma', 'Pune', 18000, 58000, NULL),
(107, 'Pooja Das', 'Kolkata', 14000, NULL, 'East'),
(103, 'Suresh Iyer', 'Chennai', 15000, 72000, 'South'),
(106, 'Karan Shah', 'Ahmedabad', NULL, 61000, 'West'),
(108, 'Riya Kapoor', 'Jaipur', 16000, 69000, 'North');

SELECT * FROM customers;

#Q8. Listwise Deletion - Remove all rows where Region is missing. 
#Tasks: 

#1) Identify affected rows
SELECT * FROM customers
WHERE Region IS NULL;

SELECT COUNT(*) FROM customers;

#2) Show the dataset after deletion
DELETE FROM customers
WHERE Region IS NULL;

SELECT COUNT(*) FROM customers;

#3) Mention how many records were lost
# One record was lost because it had missing values in the Region column and was removed using listwise deletion.



#Q9. Imputation - Handle missing values in Monthly_Sales using: Forward Fill
#Tasks:
#1) Apply forward fill
#2)Show before vs after values
#3)Explain why forward fill is suitable here

SELECT 
    Customer_ID,
    Name,
    Monthly_Sales AS Before_Value,
    COALESCE(
        Monthly_Sales,
        LAG(Monthly_Sales) OVER (ORDER BY Customer_ID)
    ) AS After_Forward_Fill
FROM customers;

#NOTE: “This method works for single missing values but may not fully handle multiple consecutive NULL values, which is a limitation of SQL.”


#Q10. Flagging Missing Data - Create a flag column for missing Income.
#Tasks:
#1)Create Income_Missing_Flag (0 = present, 1 = missing)

SELECT *,
    CASE 
        WHEN Income IS NULL THEN 1
        ELSE 0
    END AS Income_Missing_Flag
FROM customers;

#3) Count how many customers have missing income
SELECT COUNT(*) AS Missing_Income_Count
FROM customers
WHERE Income IS NULL;