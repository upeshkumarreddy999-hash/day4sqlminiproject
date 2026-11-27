
-- =========================================================
-- SQL MINI PROJECT
-- ONLINE SHOPPING SALES & INVENTORY MANAGEMENT
-- DBMS: MySQL
-- =========================================================


-- =========================================================
-- MODULE 1: DATABASE AND TABLE CREATION
-- =========================================================

CREATE DATABASE IF NOT EXISTS shopping_management;

USE shopping_management;

-- TABLE 1: PRODUCTS

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    supplier VARCHAR(100),
    created_date DATE
);

-- TABLE 2: CUSTOMERS

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 18),
    registration_date DATE
);

-- TABLE 3: SALES

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    payment_mode VARCHAR(30) DEFAULT 'Cash',
    sale_date DATE NOT NULL,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

-- Display databases
SHOW DATABASES;

-- Select database
USE shopping_management;

-- Display tables
SHOW TABLES;

-- Display table structures
DESC products;
DESC customers;
DESC sales;


-- =========================================================
-- MODULE 2: DATA INSERTION
-- =========================================================

-- INSERT 15 PRODUCTS

INSERT INTO products VALUES
(1,'Samsung Phone','Electronics',25000,15,'Samsung Tech','2026-01-01'),
(2,'Apple iPhone','Electronics',65000,8,'Apple Tech','2026-01-02'),
(3,'Laptop','Electronics',55000,12,'Dell Tech','2026-01-03'),
(4,'Headphones','Electronics',2500,25,'Sony Tech','2026-01-04'),
(5,'Smart Watch','Electronics',8000,7,'Boat Tech','2026-01-05'),
(6,'Office Chair','Furniture',4500,20,'Comfort Furniture','2026-01-06'),
(7,'Wooden Table','Furniture',9000,5,'Home Furniture','2026-01-07'),
(8,'Sofa','Furniture',30000,4,'Royal Furniture','2026-01-08'),
(9,'T Shirt','Clothing',800,50,'Fashion World','2026-01-09'),
(10,'Jeans','Clothing',1800,30,'Fashion Store','2026-01-10'),
(11,'Shoes','Clothing',3000,18,'Nike Store','2026-01-11'),
(12,'Washing Machine','Electronics',28000,6,'LG Tech','2026-01-12'),
(13,'Refrigerator','Electronics',35000,10,'Samsung Tech','2026-01-13'),
(14,'Bookshelf','Furniture',6500,9,'Home Furniture','2026-01-14'),
(15,'School Bag','Accessories',1200,40,'Bag World','2026-01-15');

-- INSERT 15 CUSTOMERS

INSERT INTO customers VALUES
(1,'Arun Kumar','arun@gmail.com','Bangalore',25,'2026-01-01'),
(2,'Rahul Sharma','rahul@gmail.com','Chennai',28,'2026-01-02'),
(3,'Anil Reddy','anil@gmail.com','Mysore',24,'2026-01-03'),
(4,'Priya Sharma','priya@gmail.com','Hyderabad',22,'2026-01-04'),
(5,'Sneha Rao','sneha@gmail.com','Bangalore',26,'2026-01-05'),
(6,'Kiran Kumar','kiran@gmail.com','Chennai',30,'2026-01-06'),
(7,'Ajay Kumar','ajay@gmail.com','Mysore',23,'2026-01-07'),
(8,'Divya Reddy','divya@gmail.com','Hyderabad',27,'2026-01-08'),
(9,'Suresh Babu','suresh@gmail.com','Bangalore',32,'2026-01-09'),
(10,'Akhil Verma','akhil@gmail.com','Chennai',21,'2026-01-10'),
(11,'Meena Devi','meena@gmail.com','Mysore',29,'2026-01-11'),
(12,'Ravi Teja','ravi@gmail.com','Hyderabad',25,'2026-01-12'),
(13,'Swathi Rao','swathi@gmail.com','Bangalore',24,'2026-01-13'),
(14,'Vijay Kumar','vijay@gmail.com','Chennai',35,'2026-01-14'),
(15,'Anusha Reddy','anusha@gmail.com','Hyderabad',22,'2026-01-15');

-- INSERT 25 SALES TRANSACTIONS

INSERT INTO sales VALUES
(1,1,1,1,25000,'UPI','2026-02-01'),
(2,2,2,1,65000,'Card','2026-02-02'),
(3,3,3,1,55000,'UPI','2026-02-03'),
(4,4,4,2,5000,'Cash','2026-02-04'),
(5,5,5,1,8000,'Card','2026-02-05'),
(6,6,6,2,9000,'UPI','2026-02-06'),
(7,7,7,1,9000,'Cash','2026-02-07'),
(8,8,8,1,30000,'Card','2026-02-08'),
(9,9,9,3,2400,'UPI','2026-02-09'),
(10,10,10,2,3600,'Cash','2026-02-10'),
(11,11,11,1,3000,'Card','2026-02-11'),
(12,12,12,1,28000,'UPI','2026-02-12'),
(13,13,13,1,35000,'Card','2026-02-13'),
(14,14,14,1,6500,'Cash','2026-02-14'),
(15,1,15,2,2400,'UPI','2026-02-15'),
(16,2,1,1,25000,'Card','2026-03-01'),
(17,3,3,1,55000,'UPI','2026-03-02'),
(18,4,4,1,2500,'Cash','2026-03-03'),
(19,5,5,2,16000,'Card','2026-03-04'),
(20,6,6,1,4500,'UPI','2026-03-05'),
(21,7,9,2,1600,'Cash','2026-03-06'),
(22,8,10,1,1800,'Card','2026-03-07'),
(23,9,11,2,6000,'UPI','2026-03-08'),
(24,10,12,1,28000,'Card','2026-03-09'),
(25,11,13,1,35000,'Cash','2026-03-10');

-- Display inserted records

SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM sales;


-- =========================================================
-- MODULE 3: PRODUCT SEARCH AND FILTERING
-- =========================================================

-- 1. Display all products
SELECT * FROM products;

-- 2. Display product names and prices
SELECT product_name, price FROM products;

-- 3. Unique categories
SELECT DISTINCT category FROM products;

-- 4. Products costing more than 5000
SELECT * FROM products WHERE price > 5000;

-- 5. Products costing less than 2000
SELECT * FROM products WHERE price < 2000;

-- 6. Electronics products
SELECT * FROM products WHERE category = 'Electronics';

-- 7. Products with stock below 10
SELECT * FROM products WHERE stock_quantity < 10;

-- 8. Electronics products with price above 10000
SELECT * FROM products
WHERE category = 'Electronics' AND price > 10000;

-- 9. Electronics or Furniture
SELECT * FROM products
WHERE category = 'Electronics' OR category = 'Furniture';

-- 10. Products not belonging to Clothing
SELECT * FROM products
WHERE NOT category = 'Clothing';


-- =========================================================
-- MODULE 4: ADVANCED SEARCHING
-- =========================================================

-- 1. Product names starting with S
SELECT * FROM products
WHERE product_name LIKE 'S%';

-- 2. Product names ending with e
SELECT * FROM products
WHERE product_name LIKE '%e';

-- 3. Product names containing Phone
SELECT * FROM products
WHERE product_name LIKE '%Phone%';

-- 4. Customer names starting with A
SELECT * FROM customers
WHERE customer_name LIKE 'A%';

-- 5. Customers from Bangalore, Chennai or Mysore
SELECT * FROM customers
WHERE city IN ('Bangalore','Chennai','Mysore');

-- 6. Products priced between 1000 and 10000
SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;

-- 7. Customers aged between 20 and 30
SELECT * FROM customers
WHERE age BETWEEN 20 AND 30;

-- 8. Supplier names containing Tech
SELECT * FROM products
WHERE supplier LIKE '%Tech%';


-- =========================================================
-- MODULE 5: SORTING AND LIMITING
-- =========================================================

-- 1. Ascending price
SELECT * FROM products
ORDER BY price ASC;

-- 2. Descending price
SELECT * FROM products
ORDER BY price DESC;

-- 3. Five most expensive products
SELECT * FROM products
ORDER BY price DESC LIMIT 5;

-- 4. Five cheapest products
SELECT * FROM products
ORDER BY price ASC LIMIT 5;

-- 5. Customers alphabetically
SELECT * FROM customers
ORDER BY customer_name ASC;

-- 6. Latest ten sales
SELECT * FROM sales
ORDER BY sale_date DESC, sale_id DESC LIMIT 10;

-- 7. Products sorted by stock
SELECT * FROM products
ORDER BY stock_quantity ASC;


-- =========================================================
-- MODULE 6: UPDATING AND DELETING RECORDS
-- =========================================================

-- 1. Update a particular product price
UPDATE products
SET price = 27000
WHERE product_id = 1;

-- 2. Increase Electronics prices by 10%
UPDATE products
SET price = price * 1.10
WHERE category = 'Electronics';

-- 3. Update product stock
UPDATE products
SET stock_quantity = 25
WHERE product_id = 3;

-- 4. Change customer city
UPDATE customers
SET city = 'Hyderabad'
WHERE customer_id = 1;

-- 5. Update customer email
UPDATE customers
SET email = 'newarun@gmail.com'
WHERE customer_id = 1;

-- 6. Change payment mode
UPDATE sales
SET payment_mode = 'UPI'
WHERE sale_id = 1;

-- 7. Delete a particular product
-- Product 15 is referenced by sale 15.
-- Delete its sales record first, then the product.
DELETE FROM sales WHERE product_id = 15;
DELETE FROM products WHERE product_id = 15;

-- 8. Check customer sales before deletion
SELECT * FROM sales WHERE customer_id = 15;

-- Delete customer only if no associated sales exist
DELETE FROM customers
WHERE customer_id = 15
AND NOT EXISTS (
    SELECT 1 FROM sales
    WHERE sales.customer_id = customers.customer_id
);

-- 9. Delete sales before a specified date
DELETE FROM sales
WHERE sale_date < '2026-02-01';


-- =========================================================
-- MODULE 7: TABLE MODIFICATION
-- =========================================================

-- 1. Add discount percentage
ALTER TABLE products
ADD discount_percentage DECIMAL(5,2) DEFAULT 0.00;

-- 2. Add mobile number
ALTER TABLE customers
ADD mobile_number VARCHAR(15);

-- 3. Modify supplier datatype
ALTER TABLE products
MODIFY supplier VARCHAR(150);

-- 4. Rename created_date
ALTER TABLE products
RENAME COLUMN created_date TO product_added_date;

-- 5. Add product status
ALTER TABLE products
ADD product_status VARCHAR(30) DEFAULT 'Available';

-- 6. Drop unnecessary column
ALTER TABLE customers
DROP COLUMN mobile_number;

-- 7. Display modified table structures
DESC products;
DESC customers;
DESC sales;


-- =========================================================
-- MODULE 8: SALES CALCULATIONS
-- =========================================================

-- 1. Total products
SELECT COUNT(*) AS total_products
FROM products;

-- 2. Total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 3. Total sales
SELECT COUNT(*) AS total_sales
FROM sales;

-- 4. Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM sales;

-- 5. Average product price
SELECT AVG(price) AS average_price
FROM products;

-- 6. Most expensive product
SELECT MAX(price) AS highest_price
FROM products;

-- 7. Cheapest product
SELECT MIN(price) AS lowest_price
FROM products;

-- 8. Highest sales transaction
SELECT MAX(total_amount) AS highest_sale
FROM sales;

-- 9. Total quantity sold
SELECT SUM(quantity) AS total_quantity_sold
FROM sales;

-- 10. Average transaction value
SELECT AVG(total_amount) AS average_sales_value
FROM sales;


-- =========================================================
-- MODULE 9: CATEGORY-WISE SALES REPORTS
-- =========================================================

-- 1. Product count by category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- 2. Average price by category
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

-- 3. Total stock by category
SELECT category, SUM(stock_quantity) AS total_stock
FROM products
GROUP BY category;

-- 4. Total revenue by category
SELECT p.category, SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.category;

-- 5. Transactions by payment mode
SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode;

-- 6. Total sales quantity for each product
SELECT p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;

-- 7. Categories having more than 3 products
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

-- 8. Products with sold quantity greater than 5
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.quantity) > 5;

-- 9. Payment modes with more than 5 transactions
SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode
HAVING COUNT(*) > 5;


-- =========================================================
-- MODULE 10: CUSTOMER AND SALES REPORTS
-- =========================================================

-- 1. Customer names with sales details
SELECT c.customer_name, s.*
FROM customers c
INNER JOIN sales s
ON c.customer_id = s.customer_id;

-- 2. Product names with sales quantities
SELECT p.product_name, s.quantity
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id;

-- 3. Customer names, product names and total amounts
SELECT c.customer_name, p.product_name, s.total_amount
FROM sales s
INNER JOIN customers c
ON s.customer_id = c.customer_id
INNER JOIN products p
ON s.product_id = p.product_id;

-- 4. Customer names with purchased products
SELECT c.customer_name, p.product_name
FROM sales s
INNER JOIN customers c
ON s.customer_id = c.customer_id
INNER JOIN products p
ON s.product_id = p.product_id;

-- 5. All customers including those who never purchased
SELECT c.customer_id, c.customer_name, s.sale_id
FROM customers c
LEFT JOIN sales s
ON c.customer_id = s.customer_id;

-- 6. All products including those never sold
SELECT p.product_id, p.product_name, s.sale_id
FROM products p
LEFT JOIN sales s
ON p.product_id = s.product_id;

-- 7. Sales details with customer information using RIGHT JOIN
SELECT c.customer_name, s.*
FROM sales s
RIGHT JOIN customers c
ON s.customer_id = c.customer_id;

-- 8. Complete sales report
SELECT
    c.customer_name,
    p.product_name,
    p.category,
    s.quantity,
    s.payment_mode,
    s.total_amount,
    s.sale_date
FROM sales s
INNER JOIN customers c
ON s.customer_id = c.customer_id
INNER JOIN products p
ON s.product_id = p.product_id;


-- =========================================================
-- FINAL BUSINESS REPORTS
-- =========================================================

-- 1. Product Inventory Report
SELECT product_id, product_name, category, stock_quantity
FROM products;

-- 2. Low Stock Report
SELECT * FROM products
WHERE stock_quantity < 10;

-- 3. Category Report
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category;

-- 4. Product Price Report
SELECT product_name, price
FROM products
ORDER BY price DESC;

-- 5. Customer Report
SELECT * FROM customers;

-- 6. Sales Report
SELECT * FROM sales;

-- 7. Revenue Report
SELECT SUM(total_amount) AS total_revenue
FROM sales;

-- 8. Payment Report
SELECT payment_mode, SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

-- 9. Best-Selling Products
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;

-- 10. Customer Purchase Report
SELECT c.customer_name,
       SUM(s.total_amount) AS total_purchase
FROM customers c
INNER JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_purchase DESC;


-- =========================================================
-- FINAL CHALLENGE QUESTIONS
-- =========================================================

-- 1. Product generating highest total revenue
SELECT p.product_name,
       SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 1;

-- 2. Customer who made the highest-value purchase
SELECT c.customer_name, s.total_amount
FROM customers c
INNER JOIN sales s
ON c.customer_id = s.customer_id
ORDER BY s.total_amount DESC
LIMIT 1;

-- 3. Products never sold
SELECT p.*
FROM products p
LEFT JOIN sales s
ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;

-- 4. Customers who never purchased
SELECT c.*
FROM customers c
LEFT JOIN sales s
ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

-- 5. Category generating highest revenue
SELECT p.category,
       SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 1;

-- 6. Products with stock below 5
SELECT * FROM products
WHERE stock_quantity < 5;

-- 7. Revenue through each payment mode
SELECT payment_mode,
       SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

-- 8. Top five products by quantity sold
SELECT p.product_name,
       SUM(s.quantity) AS total_quantity
FROM products p
INNER JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 5;

-- 9. Customers who purchased more than one type of product
SELECT c.customer_name,
       COUNT(DISTINCT s.product_id) AS different_products
FROM customers c
INNER JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT s.product_id) > 1;

-- 10. Monthly sales summary
SELECT
    YEAR(sale_date) AS sales_year,
    MONTH(sale_date) AS sales_month,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS monthly_revenue
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sales_year, sales_month;


-- =========================================================
-- PROJECT COMPLETED
-- =========================================================
