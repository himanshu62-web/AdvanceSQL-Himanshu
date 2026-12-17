CREATE DATABASE indexing_db
USE indexing_db

-- before indexing 


SELECT * FROM customers
-- 500000 row(s) fetched - 2.374s (1.391s fetch), on 2026-12-17 at 15:19:09
 
SELECT 
CONCAT(firstname,' ', lastname) AS fullname
FROM customers 
/*500000 row(s) fetched - 0.71s (0.185s fetch), on 2026-12-17 at 15:22:55*/

SELECT 
firstname
FROM customers
-- 500000 row(s) fetched - 0.522s (0.084s fetch), on 2026-12-17 at 15:24:11

SELECT lastname FROM customers 
-- 500000 row(s) fetched - 0.56s (0.179s fetch), on 2026-12-17 at 15:25:02

SELECT * FROM customers
WHERE country = 'Bangladesh' AND city = 'Port Heidi' ;
-- 1 row(s) fetched - 0.596s, on 2026-12-17 at 15:29:12



-- after indexing 

CREATE INDEX himCustomers ON customers(FirstName); 
CREATE INDEX bistCustomer ON customers(LastName);

SELECT * FROM customers;


SELECT 
CONCAT(firstname,' ', lastname) AS fullname
FROM customers 
/*100000 row(s) fetched - 0.136s (0.029s fetch), on 2026-12-17 at 16:21:56*/	

SELECT 
firstname
FROM customers
-- 100000 row(s) fetched - 0.092s (0.014s fetch), on 2026-12-17 at 16:22:43

SELECT lastname FROM customers 

-- 100000 row(s) fetched - 0.112s (0.022s fetch), on 2026-12-17 at 16:23:20

SELECT * FROM customers
WHERE country = 'Bangladesh' AND city = 'Port Heidi' ;
-- 2 row(s) fetched - 0.134s, on 2026-12-17 at 16:25:22



