/*Exercise 1: Customer order details
Display customer_name, order_id, and order_date.*/
SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customer_3nf c
INNER JOIN order_3nf o
    ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;


/*Exercise 2: Product supplier details
Display product_name, supplier_name, and supplier_country.*/


SELECT
    p.product_name,
    s.supplier_name,
    s.supplier_country
FROM product_3nf p
INNER JOIN supplier_3nf s
    ON p.supplier_id = s.supplier_id;

/*Exercise 3 – Employee and Order
Task: Display:
1. employee_name
2. employee_dept
3. order_id
4. order_status*/

select 
e.employee_name,
e.employee_dept,
o.order_id,
o.order_status
from employee_3nf e 
inner join order_3nf o 
on e.employee_id=o.employee_id
limit 15;


-- LEFT JOIN
/*\Exercise 1 – All customers and their orders
Display:
- customer_name
- customer_email
- order_id
- order_date
Include all customers, even those who have never placed an order.

Tables: customer_3nf, order_3nf*/

SELECT 
c.customer_name,
c.customer_email,
o.order_id,
o.order_date
from customer_3nf c 
left join order_3nf o 
on c.customer_id= o.customer_id
limit 10 ;


/*Exercise 2 – All products and their suppliers

Display:
- product_name
- product_category
- supplier_name
- supplier_country
Include all products, even if a product has no matching supplier.

Tables: product_3nf, supplier_3nf*/

select 
p.product_name,
p.product_category,
s.supplier_name,
s.supplier_country
from product_3nf as p
left join supplier_3nf s
on p.supplier_id=s.supplier_id;	


/*Exercise 3 – RIGHT JOIN: All orders and customer details
Display:
- order_id
- order_date
- customer_name
- order_status
Include all orders, even if there is no matching customer.

*/

select 
o.order_id,
o.order_date,
c.customer_name,
o.order_status

from order_3nf o 
right join customer_3nf c 
on c.customer_id =o.customer_id ;

/*Exercise 4 – RIGHT JOIN: All suppliers and their products.

Display:
- supplier_name
- supplier_country
- product_name
- product_category
Include all suppliers, even those without products.*/
SELECT
    s.supplier_name,
    s.supplier_country,
    p.product_name,
    p.product_category
FROM product_3nf AS p
RIGHT JOIN supplier_3nf AS s
    ON p.supplier_id = s.supplier_id;

/*Exercise 5 – Complete Customer and Order List
Task: Display:
- customer_name
- order_id
- order_date
Requirements:
- Include all customers, even those without orders.
- Include all orders, even those without matching customers.
- Include matching customer and order records.*/



SELECT
c.customer_name,
o.order_id,
o.order_date
FROM customer_3nf AS c
LEFT JOIN order_3nf AS o
ON c.customer_id = o.customer_id

UNION ALL

SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customer_3nf AS c
RIGHT JOIN order_3nf AS o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;



-- join 4 table 

SELECT
    o.order_id,
    o.order_date,
    oi.total_amount,
    c.customer_name,
    c.customer_email,
    p.product_name,
    p.product_category,
    oi.unit_price,
    s.supplier_name,
    e.employee_name,
    e.employee_dept

FROM order_3nf AS o

LEFT JOIN customer_3nf AS c
    ON o.customer_id = c.customer_id

LEFT JOIN order_item_3nf AS oi
    ON o.order_id = oi.order_id

LEFT JOIN product_3nf AS p
    ON oi.product_id = p.product_id

LEFT JOIN supplier_3nf AS s
    ON p.supplier_id = s.supplier_id

LEFT JOIN employee_3nf AS e
    ON o.employee_id = e.employee_id;













