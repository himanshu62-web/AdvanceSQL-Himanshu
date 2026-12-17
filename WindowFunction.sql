USE salesdb;
/* TASK 1:
   Calculate the Total Sales Across All Orders
*/

select 
sum(sales) as TotalSales
from orders 

/* TASK 2:
   Calculate the Total Sales for Each Product
*/

SELECT
    productid,
    SUM(sales) AS Total_Sales
FROM orders
GROUP BY productid;

-- OVER CLAUSE
/* TASK 3:
   Find the total sales across all orders,
   additionally providing details such as OrderID and OrderDate
*/

select 
orderid,
orderdate,
productid,
sum(sales) over() TotalSales
from orders 

-- PARTITION CLAUSE
/* TASK 4:
   Find the total sales across all orders and for each product,
   additionally providing details such as OrderID and OrderDate
*/
select 
orderid,
orderdate,
productid,
sales 
sum(sales) as totalsales 
sum(sales) over (partition by productid) as TotalSalesByProductid
from orders

/* TASK 5:
   Find the total sales across all orders, for each product,
   and for each combination of product and order status,
   additionally providing details such as OrderID and OrderDate
*/

SELECT 
orderid,
orderdate,
productid,
sales,
orderstatus,
SUM(sales) over() as totalsales,
sum(sales) over(partition by productid) as  TotalSalesById,
sum(sales) over(partition by productid,orderstatus) as SalesByproductAndStatus 
from orders

-- ORDER CLAUSE

/*
 TASK 6:
   Rank each order by Sales from highest to lowest 
   additionally providing details such as OrderID and OrderDate
   
*/

select 
orderid,
orderdate,
sales,
rank() over(order by sales desc) as RankSales
from orders



/*
   Find the Percentage Contribution of Each Product's Sales to the Total Sales
*/
SELECT
orderid,
productid,
sales,
SUM(sales) OVER ()                                        AS TotalSales,
ROUND(CAST(sales AS FLOAT) / SUM(sales) OVER () * 100, 2) AS PercentageOfTotal
FROM orders

/* TASK 7:
   Find the Average Scores of Customers
*/
SELECT
Customerid,
lastname,
score,
COALESCE(score,0) AS CustomerScore, -- If Score has a value, return that value. If Score is NULL, return 0.
AVG(score) OVER () AS AvgScore,
AVG(COALESCE(score, 0)) OVER () AS AvgScoreWithoutNull
FROM customers

/* 
   Show the employees who have the highest salaries
*/
SELECT *
FROM (
SELECT *,
MAX(salary) OVER() AS HighestSalary
 FROM employees
) t
WHERE salary = HighestSalary -- we cannot use where clause in window function so we need to make subquery for this 


/* TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/
SELECT 
orderid,
productid,
sales,
ROW_NUMBER() over(order by sales desc) as salesRankRow,
RANK() over(order by sales desc) as sales_rank,
DENSE_RANK() over(order by sales desc) as salesRank_DENSE 
from orders; 

-- TOP N ANALYSIS 

/* TASK 2:
   Find the top highest sales for each product
*/

select *
from (
select 
orderid,
productid,
sales, 

row_number() over(partition by productid order by sales) as RankByProduct
from orders 
) t where RankByProduct=1;


-- BOTTON N ANALYSIS 

/* TASK 3:
   Find the 2 lowest customer based on there total sales */
select * from (
select 
customerid,
sum(sales) as totalSales,
row_number() over(order by sum(sales)) as RankCustomer
from orders 
group by customerid
)T  where RankCustomer<=2  

/* identify duplicates rows in a table OrderArcive and return the clean result without any duplicate
 
 */

select * from (
select 
row_number() over(partition by orderid order by creationtime desc) as rowNo,
    orders_archive .* -- select all column 
from orders_archive
) t where rowNo  = 1 


SELECT
    productid,
    product,
    price,
    CONCAT(ROUND(
 PERCENT_RANK() OVER (ORDER BY price ASC) * 100 ,2), '%') AS PercentRank
FROM products;

-- in order to export data, dicide the order into 2 groups 

select *,  
NTILE(2) OVER (ORDER BY orderid) as Buckets -- divide the row in 2 groups 
/*NTILE(4) OVER(ORDER BY orderid) as Busketsfour -- divide the rows in 4 groups*/
from orders;	 	

/*Exercise 1: LAG() — Previous order sales

Task: Write a query to display:
1. orderid
2. orderdate
3. sales
4. Previous order's sales using LAG().
Requirements:
- Use the orders table.
- Use ORDER BY orderdate.
- Give the calculated column the alias PreviousSales.
- Do not use PARTITION BY yet.*/

select 
orderid,
orderdate,
sales,
LAG(sales) over(order by orderdate) as PreviousSales 
from orders


select 
orderid,
orderdate,
sales,
LEAD(sales) over(order by orderdate) as NextSales
from orders


/*Exercise 3: Compare previous and next order sales
Task: Display the following columns:
1. orderid
2. orderdate
3. productid
4. sales
5. Difference between current sales and previous sales.

*/
select 
orderid,
orderdate,
productid,
sales,
lag(sales) over(partition by productid order by orderdate) as Prevsales,
lead(sales) over (partition by productid order by orderdate) as NextSales,
sales- lag(sales) over(partition by productid order by orderdate) as salesdifference 
from orders

SELECT
orderid,
orderdate,
productid,
sales,

 FIRST_VALUE(sales) OVER(
 PARTITION BY productid
ORDER BY sales DESC
) AS HighestSales,

LAST_VALUE(sales) OVER(
PARTITION BY productid
ORDER BY sales DESC
ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
) AS LowestSales

FROM orders;
