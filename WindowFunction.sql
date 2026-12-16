USE salesdb;
/* TASK 1:
   Calculate the Total Sales Across All Orders
*/

select 
sum(sales) as TotalSales
from orders 

* TASK 2:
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












