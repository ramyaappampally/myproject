create database ECommerce;
CREATE TABLE customers
(
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NULL,
    phone VARCHAR(15) NULL,
    city VARCHAR(50) NULL
);

CREATE TABLE categories
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products
(
    product_id INT PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(30) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    stock_qty INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 5,

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    CHECK (list_price >= 0),
    CHECK (stock_qty >= 0),
    CHECK (reorder_level >= 0)
);

CREATE TABLE orders
(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    payment_method VARCHAR(30) NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CHECK (status IN
    ('Completed', 'Pending', 'Cancelled', 'Returned'))
);

CREATE TABLE order_items
(
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    unit_cost DECIMAL(10,2) NOT NULL,
    discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CHECK (quantity > 0),
    CHECK (unit_price >= 0),
    CHECK (unit_cost >= 0),
    CHECK (discount_pct BETWEEN 0 AND 100)
);

INSERT INTO customers
VALUES
(1, 'Anita', 'Rao', 'anita@gmail.com', '9876500001', 'Hyderabad'),
(2, 'Rahul', 'Sharma', 'rahul@gmail.com', '9876500002', 'Mumbai'),
(3, 'Priya', 'Reddy', 'priya@gmail.com', NULL, 'Hyderabad'),
(4, 'Kiran', 'Kumar', NULL, '9876500004', 'Bangalore'),
(5, 'Sneha', 'Patel', 'sneha@gmail.com', '9876500005', 'Pune'),
(6, 'Arjun', 'Mehta', 'arjun@gmail.com', NULL, 'Delhi'),
(7, '  Divya', 'Reddy', 'divya@gmail.com', '9876500007', 'hyderabad'),
(8, 'Vikram', 'Singh', NULL, '9876500008', 'Chennai'),
(9, 'Meera', 'Nair', 'meera@gmail.com', '9876500009', 'Mumbai'),
(10, 'Ravi', 'Verma', 'ravi@gmail.com', '9876500010', '  pune'),
(11, 'Pooja', 'Shah', 'pooja@gmail.com', NULL, 'Delhi'),
(12, 'Amit', 'Joshi', 'amit@gmail.com', '9876500012', 'Bangalore'),
(13, 'Neha', 'Gupta', NULL, '9876500013', 'Hyderabad'),
(14, 'Kavya', 'Das', 'kavya@gmail.com', '9876500014', 'Chennai'),
(15, 'Manoj', 'Pillai', 'manoj@gmail.com', NULL, 'Mumbai'),
(16, 'Ayesha', 'Khan', 'ayesha@gmail.com', '9876500016', 'Delhi'),
(17, 'Nikhil', 'Rao', 'nikhil@gmail.com', '9876500017', 'Pune'),
(18, 'Swathi', 'Reddy', NULL, '9876500018', 'Bangalore'),
(19, 'Gopal', 'Menon', 'gopal@gmail.com', '9876500019', 'Chennai'),
(20, 'Lakshmi', 'Devi', 'lakshmi@gmail.com', NULL, 'Hyderabad'),
(21, 'Suresh', 'Kumar', 'suresh@gmail.com', '9876500021', 'Mumbai'),
(22, 'Deepa', 'Sharma', NULL, '9876500022', 'Delhi'),
(23, 'Harish', 'Naidu', 'harish@gmail.com', '9876500023', 'Pune'),
(24, 'Sanjay', 'Kumar', 'sanjay@gmail.com', '9876500024', 'Bangalore'),
(25, '  Ramya', 'AppamPally', 'ramya@gmail.com', NULL, '  HYDERABAD');

select * from [dbo].[customers]

INSERT INTO categories
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home Appliances'),
(4, 'Books');

select * from [dbo].[categories]

INSERT INTO products
VALUES
(1, 1, 'ELEC001', 'Laptop', 55000, 20, 5),
(2, 1, 'ELEC002', 'Desktop', 55000, 15, 5),
(3, 1, 'ELEC003', 'Keyboard', 1200, 2, 5),
(4, 1, 'ELEC004', 'Mouse', 600, 30, 10),
(5, 1, 'ELEC005', 'Monitor', 12000, 10, 5),
(6, 1, 'ELEC006', 'Headphones', 2500, 25, 5),
(7, 1, 'ELEC007', 'Webcam', 3500, 8, 5),

(8, 2, 'CLTH001', 'T-Shirt', 800, 1, 5),
(9, 2, 'CLTH002', 'Jeans', 1800, 20, 5),
(10, 2, 'CLTH003', 'Shirt', 1500, 15, 5),
(11, 2, 'CLTH004', 'Jacket', 3000, 10, 5),
(12, 2, 'CLTH005', 'Shoes', 2500, 12, 5),
(13, 2, 'CLTH006', 'Cap', 400, 30, 10),

(14, 3, 'HOME001', 'Refrigerator', 30000, 10, 3),
(15, 3, 'HOME002', 'Washing Machine', 25000, 8, 3),
(16, 3, 'HOME003', 'Microwave', 10000, 12, 4),
(17, 3, 'HOME004', 'Mixer', 3500, 15, 5),
(18, 3, 'HOME005', 'Electric Kettle', 1800, 20, 5),

-- Sold only in a non-completed order
(19, 3, 'HOME006', 'Air Fryer', 7000, 5, 2),

-- Never ordered
(20, 3, 'HOME007', 'Water Purifier', 15000, 10, 3);

select * from [dbo].[products]

WITH OrderNumbers AS
(
    SELECT TOP (60)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
),
OrderData AS
(
    SELECT
        n AS order_id,
        ((n - 1) % 24) + 1 AS customer_id,

        DATEFROMPARTS(
            2026,
            ((n - 1) / 10) + 1,
            ((n - 1) % 10) + 1
        ) AS order_date,

        CASE
            WHEN n % 10 IN (7, 8) THEN 'Pending'
            WHEN n % 10 = 9 THEN 'Cancelled'
            WHEN n % 10 = 0 THEN 'Returned'
            ELSE 'Completed'
        END AS status,

        CASE
            WHEN n % 3 = 0 THEN 'UPI'
            WHEN n % 3 = 1 THEN 'Credit Card'
            ELSE 'Cash'
        END AS payment_method

    FROM OrderNumbers
)
INSERT INTO orders
(
    order_id,
    customer_id,
    order_date,
    status,
    payment_method
)
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    payment_method
FROM OrderData;

WITH ItemData AS
(
    -- First item for all 60 orders
    SELECT
        order_id AS order_item_id,
        order_id,
        CASE
            WHEN order_id = 7 THEN 19
            ELSE ((order_id - 1) % 18) + 1
        END AS product_id,
        (order_id % 4) + 1 AS quantity,
        order_id AS item_number
    FROM orders

    UNION ALL

    -- Second item for first 40 orders
    SELECT
        60 + order_id AS order_item_id,
        order_id,
        ((order_id + 7) % 18) + 1 AS product_id,
        (order_id % 3) + 1 AS quantity,
        60 + order_id AS item_number
    FROM orders
    WHERE order_id <= 40
)
INSERT INTO order_items
(
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    unit_cost,
    discount_pct
)
SELECT
    i.order_item_id,
    i.order_id,
    i.product_id,
    i.quantity,
    p.list_price,
    CAST(p.list_price * 0.60 AS DECIMAL(10,2)),
    CAST(i.item_number % 21 AS DECIMAL(5,2))
FROM ItemData i
INNER JOIN products p
    ON i.product_id = p.product_id;

SELECT 'Customers' AS table_name, COUNT(*) AS total
FROM customers

UNION ALL

SELECT 'Categories', COUNT(*)
FROM categories

UNION ALL

SELECT 'Products', COUNT(*)
FROM products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'Order_Items', COUNT(*)
FROM order_items;

/*Add a notes column to orders. Insert a new test customer, change that customer’s city
then delete only that customer. Create a separate practice table; rename it, remove its rows using TRUNCATE, 
and drop it. Do not remove project tables.*/

ALTER TABLE Orders
ADD notes VARCHAR(255);

SELECT MAX(customer_id) AS highest_customer_id
FROM Customers;

INSERT INTO Customers
    (customer_id, first_name, last_name, email, phone, city)
VALUES
    (26, 'Test', 'Customer', 'testcustomer@gmail.com',
     '9876543210', 'Hyderabad');

UPDATE Customers
SET city = 'Bangalore'
WHERE customer_id = 26;

SELECT *
FROM Customers
WHERE customer_id = 26;

DELETE FROM Customers
WHERE customer_id = 26;

CREATE TABLE Practice_Demo
(
    id INT,
    name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO Practice_Demo
VALUES
(1, 'Arun', 'Hyderabad'),
(2, 'Priya', 'Chennai'),
(3, 'Rahul', 'Bangalore');

SELECT *
FROM Practice_Demo;

EXEC sp_rename
    'Practice_Demo',
    'Practice_Demo_New';

truncate table Practice_Demo_New

drop table Practice_Demo_New;

/*Try inserting a duplicate customer_id, an order with a customer_id that does not exist, 
and an order item with quantity −1. Try each separately using otherwise valid values. Check the error for each.*/

SELECT *
FROM Customers
WHERE customer_id = 1;

INSERT INTO Customers
    (customer_id, first_name, last_name, email, phone, city)
VALUES
    (1, 'Test', 'Duplicate', 'duplicate@gmail.com',
     '9876543210', 'Hyderabad');
select * from [dbo].[customers]

select * from [dbo].[orders]

INSERT INTO Orders
    (order_id, customer_id, order_date, status, payment_method)
VALUES
    (1001, 999, '2026-11-30', 'Completed', 'UPI');

INSERT INTO Order_Items
    (order_item_id, order_id, product_id, quantity,
     unit_price, unit_cost, discount_pct)
VALUES
    (1001, 1, 1, -1, 5000, 3000, 0);
/*Write four separate queries: (a) list unique customer cities; (b) list orders dated 1–31 January 2026;
(c) list products priced from 500 to 5,000 inclusive; (d) show the five most expensive products, highest price first.*/

SELECT DISTINCT city
FROM Customers;

SELECT *
FROM Orders
WHERE order_date BETWEEN '2026-01-01' AND '2026-01-31';

SELECT *
FROM Products
WHERE list_price BETWEEN 500 AND 5000;

SELECT TOP 5
    product_id,
    product_name,
    list_price
FROM Products
ORDER BY list_price DESC;

/*Find product names containing “Phone” using LIKE.
Separately find customers from Hyderabad or Chennai using IN. Show the ID, name and relevant city or price.*/

SELECT
    product_id,
    product_name,
    list_price
FROM Products
WHERE product_name LIKE '%Phone%';

SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS customer_name,
    city
FROM Customers
WHERE city IN ('Hyderabad', 'Chennai');

/*Display customer_id, full name in uppercase with extra spaces removed, city in lowercase without outer 
spaces, and contact (email first, phone second, otherwise Contact NA). Do not change stored data. Use TRIM, CONCAT, UPPER, LOWER 
and COALESCE.*/
SELECT customer_id,
UPPER(CONCAT(TRIM(first_name),' ',TRIM(last_name) )) AS full_name,
LOWER(TRIM(city)) AS city,
COALESCE(email, phone, 'Contact NA') AS contact
FROM Customers;
/*For each product, display its SKU, first three characters (category prefix), 
last three characters, and character count. Use LEFT or SUBSTRING, RIGHT and CHAR_LENGTH.*/

select * from [dbo].[products]
select * from [dbo].[categories]
select * from [dbo].[customers]

select sku,left(sku,3) AS category_prefix,
right(sku,3) AS last_three_characters,
LEN(sku) AS length_count from products;

SELECT
    sku,
    SUBSTRING(sku, 1, 4) AS category_prefix,
    RIGHT(sku, 3) AS last_three_characters,
    LEN(sku) AS character_count
FROM Products;

/*Join customers, orders, order_items and products. Show one row per order item, 
including order ID, customer full name, product name, order date, quantity, net line sales and order status. Include all statuses*/
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_full_name,
    p.product_name,
    o.order_date,
    oi.quantity,
    oi.quantity * oi.unit_price AS net_line_sales,
    o.status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;
select * from [dbo].[orders]
/*For Completed orders only, return a single summary row: number of distinct orders, 
total net sales revenue, gross profit and average order value.Use page 2 formulas and count each order once even if it contains
several items.*/

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0)
        ), 2
    ) AS total_net_sales,

    ROUND(
        SUM(
            (oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0))
            - (oi.quantity * oi.unit_cost)
        ), 2
    ) AS gross_profit,

    ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0)
        ) / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS average_order_value

FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status = 'Completed';

/*For each customer city, calculate revenue from Completed orders and count distinct customers with Completed orders.
Sort highest revenue first. Clean city names consistently before grouping.*/
SELECT
    UPPER(LTRIM(RTRIM(c.city))) AS customer_city,

    ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0)
        ), 2
    ) AS total_revenue,

    COUNT(DISTINCT c.customer_id) AS total_customers

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status = 'Completed'

GROUP BY
    UPPER(LTRIM(RTRIM(c.city)))

ORDER BY total_revenue DESC;
/*Create one row per payment_method. Use CASE WHEN with COUNT 
or SUM to display separate counts of Completed, Pending, Cancelled and Returned orders. Count orders, not order items.*/

SELECT
    payment_method,

    COUNT(DISTINCT CASE
        WHEN status = 'Completed'
        THEN order_id
    END) AS completed_orders,

    COUNT(DISTINCT CASE
        WHEN status = 'Pending'
        THEN order_id
    END) AS pending_orders,

    COUNT(DISTINCT CASE
        WHEN status = 'Cancelled'
        THEN order_id
    END) AS cancelled_orders,

    COUNT(DISTINCT CASE
        WHEN status = 'Returned'
        THEN order_id
    END) AS returned_orders

FROM orders

GROUP BY payment_method

ORDER BY payment_method;
/*For products sold on Completed orders, group by category and product. Display category name, 
product name, total units sold, net sales and gross profit.*/

SELECT
    p.category_id,
    p.product_name,

    SUM(oi.quantity) AS total_units_sold,

    ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0)
        ), 2
    ) AS net_sales,

    ROUND(
        SUM(
            (oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0))
            - (oi.quantity * oi.unit_cost)
        ), 2
    ) AS gross_profit

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

INNER JOIN products p
    ON oi.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    p.category_id,
    p.product_name

ORDER BY
    p.category_id,
    net_sales DESC;
select * from [dbo].[categories]
/*Find customers who placed at least two distinct Completed orders. Display customer ID, full name and completed order count.
Use GROUP BY and HAVING. Do not count multiple items as separate orders.*/

SELECT
    c.customer_id,

    CONCAT(c.first_name, ' ', c.last_name) AS full_name,

    COUNT(DISTINCT o.order_id) AS completed_order_count

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

HAVING COUNT(DISTINCT o.order_id) >= 2

ORDER BY completed_order_count DESC;
/*Find products where stock_qty is less than reorder_level. Show product ID, name, current stock, 
reorder level and additional units required (reorder level minus stock).*/

SELECT
    product_id,
    product_name,
    stock_qty,
    reorder_level,

    (reorder_level - stock_qty) AS additional_units_required

FROM products

WHERE stock_qty < reorder_level;

/*(a) Use LEFT JOIN to find customers who have never placed any order, regardless of status. Show customer ID and name.
(b) Use RIGHT JOIN to list every category with its products, even if a category has none.*/

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_id IS NULL;

SELECT
    c.category_id,
    c.category_name,
    p.product_id,
    p.product_name

FROM products p

RIGHT JOIN categories c
    ON p.category_id = c.category_id

ORDER BY c.category_name;

select * from [dbo].[customers]

/*Display category, product, list price, ROW_NUMBER, RANK and DENSE_RANK. 
Rank from highest to lowest price within each category. Use product_id to break ties only for ROW_NUMBER.*/

SELECT
    category_id,
    product_name,
    list_price,

    ROW_NUMBER() OVER (
        PARTITION BY category_id
        ORDER BY list_price DESC, product_id ASC
    ) AS row_num,

    RANK() OVER (
        PARTITION BY category_id
        ORDER BY list_price DESC
    ) AS product_rank,

    DENSE_RANK() OVER (
        PARTITION BY category_id
        ORDER BY list_price DESC
    ) AS dense_product_rank

FROM products

ORDER BY category_id, list_price DESC;
/*For Jan–Jun 2026, display one row per month: Completed revenue,previous month’s revenue (LAG),
next month’s revenue (LEAD). Sort chronologically. Use LEFT(order_date, 7) to group the date text.*/

WITH MonthlyRevenue AS
(
    SELECT
        LEFT(o.order_date, 7) AS order_month,

        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100.0)
        ) AS completed_revenue

    FROM orders o

    INNER JOIN order_items oi
        ON o.order_id = oi.order_id

    WHERE o.status = 'Completed'
      AND LEFT(o.order_date, 7)
          BETWEEN '2026-01' AND '2026-06'

    GROUP BY LEFT(o.order_date, 7)
)

SELECT
    order_month,

    ROUND(completed_revenue, 2) AS completed_revenue,

    ROUND(
        LAG(completed_revenue) OVER (
            ORDER BY order_month
        ), 2
    ) AS previous_month_revenue,

    ROUND(
        LEAD(completed_revenue) OVER (
            ORDER BY order_month
        ), 2
    ) AS next_month_revenue

FROM MonthlyRevenue

ORDER BY order_month;

/*Show customer ID, order ID, order date and sequence number using ROW_NUMBER with PARTITION BY customer_id. 
Sort by date then order_id; include all statuses.*/
SELECT
    customer_id,
    order_id,
    order_date,

    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS sequence_number

FROM orders

ORDER BY customer_id, order_date, order_id;

/*For each product, display its category, name, price, highest and lowest list price within that category. Use 
FIRST_VALUE and LAST_VALUE ordered by price descending,with the full partition frame for LAST_VALUE.*/

SELECT
    category_id,
    product_name,
    list_price,

    FIRST_VALUE(list_price) OVER (
        PARTITION BY category_id
        ORDER BY list_price DESC
    ) AS highest_price,

    LAST_VALUE(list_price) OVER (
        PARTITION BY category_id
        ORDER BY list_price DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
                 AND UNBOUNDED FOLLOWING
    ) AS lowest_price

FROM products

ORDER BY category_id, list_price DESC;
/*(a) Use a WHERE subquery to find products whose list price is greater than the average across all products.
(b) Use a SELECT subquery to display every product’s price and the same overall average.*/

SELECT
    product_id,
    product_name,
    category_id,
    list_price
FROM products
WHERE list_price > (
    SELECT AVG(list_price)
    FROM products
);

/*Use nested subqueries to find the second-highest distinct list price. Display all product names and prices matching it,
including ties.*/

SELECT
    product_name,
    list_price
FROM products
WHERE list_price = 
(
    SELECT MAX(list_price)
    FROM products
    WHERE list_price < 
    (
        SELECT MAX(list_price)
        FROM products
    )
);
/*Write three queries: (a) IN: customers with at least one Completed order; (b) NOT IN: products never appearing 
in order_items, regardless of status; (c) EXISTS: show “Replenishment needed” only if any product has stock below reorder level.*/

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id IN
(
    SELECT customer_id
    FROM orders
    WHERE status = 'Completed'
);

SELECT
    product_id,
    product_name,
    list_price
FROM products
WHERE product_id NOT IN
(
    SELECT product_id
    FROM order_items
);

SELECT
    'Replenishment needed' AS message
WHERE EXISTS
(
    SELECT 1
    FROM products
    WHERE stock_qty < reorder_level
);

/*Choose a category with products. Compare every product’s list price against that category’s prices.
Write separate queries for greater than ANY and greater than ALL. Explain why the results differ.*/

SELECT
    product_name,
    category_id,
    list_price
FROM products
WHERE list_price > ANY
(
    SELECT list_price
    FROM products
    WHERE category_id = 1
);

/*(a) Return COUNT(*), COUNT(email) and COUNT(DISTINCT city) from customers. (b) Calculate cancellation rate from all orders. 
(c) Select one completed order item and manually verify revenue against the query result.*/

SELECT
    COUNT(*) AS total_customers,
    COUNT(email) AS customers_with_email,
    COUNT(DISTINCT city) AS unique_cities
FROM customers;

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE
            WHEN status = 'Cancelled' THEN 1
            ELSE 0
        END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE
                        WHEN status = 'Cancelled' THEN 1
                        ELSE 0
                    END) / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_rate_percentage
FROM orders;

SELECT TOP 1
    o.order_id,
    oi.order_item_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.discount_pct,
    oi.quantity * oi.unit_price *
        (1 - oi.discount_pct / 100.0) AS net_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
ORDER BY o.order_id, oi.order_item_id;

/*Use CROSS JOIN to display every customer ID and category name combination, even if the customer never purchased from that category.
Verify the row count.*/

SELECT
    c.customer_id,
    cat.category_name
FROM customers c
CROSS JOIN categories cat
ORDER BY c.customer_id, cat.category_name;

SELECT COUNT(*) AS total_combinations
FROM customers
CROSS JOIN categories;

