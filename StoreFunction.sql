CREATE DATABASE library_practice;
USE library_practice;


CREATE TABLE books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(100),
    author VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2),
    available_copies INT,
    published_year INT
);
INSERT INTO books VALUES
(101, 'The Alchemist', 'Paulo Coelho', 'Fiction', 18.50, 5, 1988),
(102, 'Atomic Habits', 'James Clear', 'Self-Help', 25.00, 3, 2018),
(103, 'Clean Code', 'Robert Martin', 'Technology', 30.00, 2, 2008),
(104, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 20.00, 0, 1997),
(105, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 15.00, 4, 1937),
(106, 'Deep Work', 'Cal Newport', 'Self-Help', 22.00, 6, 2016),
(107, 'Python Crash Course', 'Eric Matthes', 'Technology', 28.00, 0, 2015),
(108, 'Think and Grow Rich', 'Napoleon Hill', 'Finance', 12.50, 7, 1937),
(109, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 19.00, 2, 2019),
(110, 'Ikigai', 'Hector Garcia', 'Self-Help', 16.50, 1, 2016);
SELECT * FROM books;

-- simple stored function 
-- Task 1: Simple function – Calculate Discount

CREATE FUNCTION get_discount(b_price decimal(10,2))
RETURNS decimal(10,2)
DETERMINISTIC 
BEGIN 
	RETURN b_price *0.10;
END

SELECT
    book_title,
    price,
    get_discount(price) AS discount
FROM books; -- used to returns result


/*Task 2 – Book Availability
Create a function named book_status.
Parameter: p_copies INT
Use these conditions:
Available copies	Return value
0	Out of Stock
1–2	Limited Stock
3–5	Available
Above 5	Plenty Available
Use IF, ELSEIF, ELSE, and RETURN.*/
CREATE FUNCTION book_status(p_copies INT)
RETURNS VARCHAR(50)
DETERMINISTIC 
BEGIN 
	IF p_copies = 0 THEN RETURN 'out of stock';
	ELSEIF p_copies >= 1 AND p_copies <=2 THEN RETURN  'limited stock';
ELSEIF p_copies>= 3 AND p_copies <= 5 THEN RETURN  'Available';
ELSE RETURN 'Plenty Available';
END IF;
END;


SELECT
book_title,
available_copies,
book_status(available_copies) AS status
FROM books;



/*Task 1 – Category Average Price*/
/*Requirements:
- Use READS SQL DATA.
- Declare variable v_average.
- Calculate average book price using AVG(price).
- Store the result using SELECT INTO.
- Return the average price.
Then write queries to:
1. Find the average price of Technology and Self-Help books.
2. Display books whose price is greater than their category's average price.*/

CREATE FUNCTION category_average_price(p_category VARCHAR(30))
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_average DECIMAL(10,2);

    SELECT AVG(price) INTO v_average
    FROM books
    WHERE category = p_category;

    RETURN v_average;
END
SELECT category_average_price('Technology') AS average_price;
SELECT category_average_price('Self-Help') AS average_price;


CREATE FUNCTION category_average_price1(p_category VARCHAR(30))
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_average DECIMAL(10,2);

 SELECT AVG(price) INTO v_average
    FROM books
    WHERE category = p_category;

    RETURN v_average;
END


SELECT *
FROM books
WHERE price > category_average_price1(category);

/*Task 2 – Category Book Count
Requirements:
- Count books in a given category.
- Use COUNT(*).
- Store the result in a variable.
- Return the count.
Then:
1. Find the number of books in Fiction, Finance and Technology.
2. Display categories that contain more than 2 books.*/

CREATE FUNCTION category_book_count(p_category VARCHAR(30))
	RETURNS int 
	READS SQL DATA
BEGIN 
	DECLARE total_books int;
	SELECT count(*) INTO total_books 
	FROM books 
	WHERE category = p_category;
	RETURN total_books;
END
get category_book_count('Fiction');

SELECT category_book_count('Fiction');
SELECT category_book_count('Finance');
SELECT category_book_count('Technology');

/*
Task 3 – Highest Book Price
Requirements:
- Find the highest price in a category.
- Use MAX(price).
- Store the result in a variable.
- Return the maximum price.
Then:
1. Find the highest price in Technology and Finance.
2. Display books whose price equals their category's maximum price.
*/

CREATE FUNCTION category_max_price(p_category VARCHAR(30)
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
DECLARE max_price DECIMAL(10,2);
SELECT MAX(price)
INTO max_price
FROM books
WHERE category = p_category;
    RETURN max_price;
END
SELECT * FROM books


-- 1
SELECT category_max_price('Technology');
SELECT category_max_price('Finance');
-- 2 
SELECT
    book_id,
    book_title,
    category,
    price
FROM books
WHERE price = category_max_price(category);








