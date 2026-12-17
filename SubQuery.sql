USE SalesDB;

--    1. RESULT TYPES
/* Scalar Query */ -- only one row and column single value
SELECT
 AVG(sales)
FROM orders;

/* Row Query */ -- return only one row 
SELECT
customerid
FROM orders;

/* Table Query */ -- returns in table format 
SELECT
    orderid,
    orderdate
FROM orders;
 --    2. FROM CLAUSE

/* TASK 1:
   Find the products that have a price higher than the average price of all products.
*/

-- Main Query
SELECT
*
FROM (
    -- Subquery
	   SELECT
	    ProductID,
	    Price,
	    AVG(Price) OVER () AS AvgPrice
	    FROM products
) AS t
WHERE Price > AvgPrice;

/* TASK 2:
   Rank Customers based on their total amount of sales.
*/

SELECT *,
RANK() OVER(ORDER BY Totalsales DESC) AS CustomerRank
FROM(
	SELECT  
	CustomerID,
	sum(sales)  AS TotalSales
	FROM orders 
	GROUP BY CustomerID 
)t;


   -- 3. SELECT CLAUSE

/* TASK 3:
   Show the product IDs, product names, prices, and the total number of orders.
*/

SELECT 
ProductId, 
Product,
Price,
(SELECT count(*) FROM orders) AS TotalOrder -- subquery 
FROM products 


 -- 4. JOIN CLAUSE


/* TASK 4:
   Show all customer details and the total orders of each customer.
*/

SELECT 
c.*,
o.TotalSales
FROM customers c 
LEFT JOIN(
SELECT 
customerid,
count(*) AS TotalSales
FROM orders o 
GROUP BY customerid
) o
ON c.customerid = o.customerid 	

/* TASK 5:
   Show customer details along with their total sales.
*/

-- Main Query
SELECT
    c.*,
    t.TotalSales
FROM customers AS c
LEFT JOIN (
  -- Subquery
  SELECT
      customerid,
      SUM(sales) AS TotalSales
    FROM orders
    GROUP BY customerid
) AS t
    ON c.customerid = t.customerid;

  -- 5. COMPARISON OPERATORS USING WHERE CLAUSE 

/* TASK 6:
   Find the products that have a price higher than the average price of all products.
*/
-- Main Query
SELECT
    ProductID,
    Price,
		(SELECT AVG(Price) FROM products) AS AvgPrice -- Subquery
FROM products
WHERE Price > (SELECT AVG(Price) FROM products); -- Subquery


  -- 6. IN OPERATOR

/* TASK 7:
   Show the details of orders made by customers in Germany.
*/
-- main query 
SELECT * 
FROM orders
WHERE customerid  IN (
-- sub query 
SELECT -- returns the customers in germany 
customerid
FROM customers
WHERE country = 'Germany'  
);

/* TASK 7:
   Show the details of orders made by customers not in Germany.
*/

SELECT * 
FROM orders
WHERE customerid NOT IN (
SELECT -- returns customer not in gemany (doesnot live there)
customerid
FROM customers
WHERE country = 'Germany'
);

/*   7. ANY OPERATOR*/

/* TASK 9:
   Find female employees whose salaries are greater than the salaries of any male employees.
*/
SELECT 
EmployeeID,
FirstName,
Salary
FROM employees
WHERE Gender = 'F'
  AND Salary > ANY (SELECT Salary FROM employees
  WHERE Gender = 'M'
  );

/* TASK 10:
   Find female employees whose salaries are greater than the salaries of all male employees.
*/
SELECT 
EmployeeID,
FirstName,
Salary
FROM employees
WHERE Gender = 'F'
  AND Salary > ALL (SELECT Salary FROM employees
  WHERE Gender = 'M'
  );

/* Correlated subquery= A Correlated Subquery is a subquery that depends on the outer query to execute.*/
-- depends on main query and cannot be executed on its own 

SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);



/*   9. EXISTS OPERATOR*/

/* TASK 11:
   Show the details of orders made by customers in Germany.
*/
SELECT
    *
FROM orders AS o
WHERE EXISTS (SELECT 4 FROM customers AS c -- 1 doenot matter any we can assign any value all result are same 
    WHERE Country = 'Germany'
      AND o.CustomerID = c.CustomerID
);
/* TASK:
   Show the details of orders made by customers not in Germany.
*/


SELECT
    *
FROM orders AS o
WHERE NOT EXISTS (SELECT 4 FROM customers AS c -- 1 doenot matter any we can assign any value all result are same 
    WHERE Country = 'Germany'
      AND o.CustomerID = c.CustomerID
);




