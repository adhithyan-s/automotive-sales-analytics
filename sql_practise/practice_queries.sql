/*
========================================================
SQL PRACTICE FILE
--------------------------------------------------------
Purpose:
- Learning joins, group by, window functions
- Contains exploratory & practice queries
- Not optimized for production use

========================================================
*/

-- ======================================================
-- JOIN PRACTICE - BASICS
-- ======================================================

-- Q1: Show each sale with customer name and car model
SELECT 
    s.sale_id,
    c.customer_name,
    v.model
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
JOIN vehicles v
 ON s.vehicle_id = v.vehicle_id;

-- Q2: Show customer name, car model, and total money spent by each customer
SELECT c.customer_name, v.model, SUM(s.sale_price) as total_spent
FROM sales s
JOIN customers c
    on s.customer_id = c.customer_id
JOIN vehicles v
    on s.vehicle_id = v.vehicle_id
GROUP BY c.customer_id, v.model
ORDER BY total_spent DESC;

/* Q3: 
For each customer show:
    - vehicle model
    - sale_price
    - rank of that purchase price within the customer's purchases
*/
SELECT
    c.customer_name,
    v.model,
    s.sale_price,
    RANK() OVER (
        PARTITION BY c.customer_id
        ORDER BY s.sale_price DESC
    ) AS price_rank
FROM sales s
JOIN customers c
    on s.customer_id = c.customer_id
JOIN vehicles v
    on s.vehicle_id = v.vehicle_id;

------
SELECT 
    c.customer_name,
    v.model,
    s.sale_price,
    ROW_NUMBER() OVER (
        PARTITION BY c.customer_id
        ORDER BY s.sale_price DESC
    ) AS row_number,
    RANK() OVER (
        PARTITION BY c.customer_id
        ORDER BY s.sale_price DESC
    ) AS price_rank,
    DENSE_RANK() OVER (
        PARTITION BY c.customer_id
        ORDER BY s.sale_price DESC
    ) AS price_dense_rank
FROM sales s
JOIN customers c
    on s.customer_id = c.customer_id
JOIN vehicles v
    on s.vehicle_id = v.vehicle_id;