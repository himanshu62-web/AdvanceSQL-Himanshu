-- SQL Stored Procedures

USE salesdb;	
-- Define the Stored Procedure
-- 1. BASIC STORED PROCEDURES (WITHOUT PARAMETERS)
-- get customer summary
CREATE PROCEDURE GetCustomerSummary()
BEGIN
    SELECT
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = 'USA';
END;
CALL GetCustomerSummary();

/* Task 2: Get All Employees
 Retrieves all records from the employees table.*/
CREATE PROCEDURE GetAllEmployee()
BEGIN 
	SELECT * 
	FROM employees;
END

CALL GetAllEmployee();


-- 2. STORED PROCEDURES WITH IN PARAMETERS
-- Task 3: Get Customer by ID
-- Retrieves customer details using a customer ID.
CREATE PROCEDURE GetCustomerByID(IN p_customerid int)
BEGIN 
	SELECT * FROM customers 
	WHERE customerid = p_customerid; 
END;

CALL GetCustomerByID(2);

-- Task 4: Get Products by Category
-- Retrieves all products belonging to a specified category.
CREATE PROCEDURE GetProductsByCategory
(IN p_category varchar (100))
BEGIN 
	SELECT * FROM products
	WHERE category = p_category;
END;
DROP PROCEDURE GetProductsByCategory; 

CALL GetProductsByCategory('Clothing');
SELECT * FROM products

-- Task 4: Get Products by Category
-- Retrieves all products belonging to a specified category.
-- multiple parameters 
CREATE PROCEDURE GetCustomerByCountryAndName(
IN P_country VARCHAR(100),
IN P_name VARCHAR(100)
)
BEGIN
SELECT *
FROM customers c
WHERE c.country = P_country
 AND c.firstname = P_name;
END;
CALL GetCustomerByCountryAndName('USA', 'Kevin');


-- 3. VARIABLES AND IF / ELSE CONDITIONS
CREATE PROCEDURE CheckProductPrice (IN p_productid int)
BEGIN
	DECLARE v_price decimal(10,2);
SELECT price INTO v_price -- It stores a query result inside your declared variable.
FROM products
 WHERE productid=p_productid;
	IF v_price IS NULL 
	THEN SELECT 'price not available' AS remarks; 
ELSEIF v_price>= 25 
THEN SELECT 'Expensive' AS remarks;
ELSEIF v_price>= 20
THEN SELECT 'Moderate' AS remarks;
ELSEIF v_price>= 15 THEN SELECT 'Affordable' AS remarks;
ELSE
SELECT  'cheap' AS remarks; 
END IF;
END;
CALL CheckProductPrice(102);
































