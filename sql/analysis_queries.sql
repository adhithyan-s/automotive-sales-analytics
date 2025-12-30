-- SECTION 1 - Sales and Revenue Analysis

/* 
Q1: Total sales
Business qn: How much revenue did we generate each year?
*/

SELECT strftime('%Y', sale_date) AS year, SUM(sale_price) AS total_revenue
FROM sales
GROUP BY year
ORDER BY year;
-- why ORDER BY? - because GROUP BY does not give o/p in a specific order

/*
Q2: Best-selling vehicle model (by revenue)
Business qn: Which model generated the highest sales revenue?
*/

SELECT v.model, SUM(s.sale_price) AS revenue
FROM sales s
JOIN vehicles v
ON s.vehicle_id = v.vehicle_id
GROUP BY v.model
ORDER BY revenue DESC
LIMIT 1;

/*
Q3: Average vehicle price by fuel type
Business qn: Do electric vehicles sell at higher prices?
*/

SELECT v.fuel_type, AVG(s.sale_price) AS avg_price
FROM sales s
JOIN vehicles v
ON s.vehicle_id = v.vehicle_id
GROUP BY fuel_type;


-- SECTION 2 - CUSTOMER ANALYTICS

/*
Q4: Top customers by lifetime value (LYV)
Business qn: Who are our most valuable customers?
*/

SELECT c.customer_name, SUM(s.sale_price) as lifetime_value
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_name
ORDER BY lifetime_value DESC;

/*
Q5: Repeat vs one-time customers
Business qn: How many customers bought more than once?
*/

SELECT
    customer_type,
    COUNT(*) AS customer_count
FROM (
    SELECT
        c.customer_id,
        CASE
            WHEN COUNT(s.sale_id) > 1 THEN 'Repeat Customer'
            ELSE 'One-time Customer'
        END AS customer_type
    FROM customers c
    JOIN sales s
    ON c.customer_id = s.customer_id
    GROUP by c.customer_id
)
GROUP BY customer_type;

/*
For the above scenerio if we want to display each customer and show whether he/she is a repeat customer
*/

SELECT 
    c.customer_name,
    CASE
        WHEN COUNT(s.sale_id) > 1 THEN 'Repeat Customer'
        ELSE 'One-time customer'
    END as repeat_or_not
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_name;


-- SECTION 3 - AFTER-SALES AND SERVICE ANALYSIS

/*
Q6: Average service cost per vehicle model
Business qn: Which model cost the most to maintain?
*/

SELECT v.model, COUNT(sv.service_id) AS service_visits, AVG(sv.service_cost) as avg_service_cost
FROM vehicles v
LEFT JOIN service_visits sv
on v.vehicle_id = sv.vehicle_id
GROUP BY v.model
ORDER BY avg_service_cost DESC;
-- why LEFT JOIN -> includes model with 0 service visits as well

/*
Q7: Vehicles with highest number of service visits
Business qn: Which vehicles visit service centers most often?
*/

SELECT v.model, COUNT(sv.service_id) AS service_visits
FROM vehicles v
JOIN service_visits sv
ON v.vehicle_id = sv.vehicle_id
GROUP BY v.model
ORDER BY service_visits DESC;


-- SECTION 4 - WARRANTY AND QUALITY ANALYSIS

/*
Q8: Most failure-prone components
Business qn: Which components fail most frequently?
*/

SELECT component, COUNT(claim_id) as failure_count, SUM(repair_cost) AS total_repair_cost
FROM warranty_claims
GROUP BY component
ORDER BY failure_count DESC;


-- SECTION 5 - ADVANCED SQL (WINDOWS FUNCTION)

/*
Q9: Rank vehicle models by service cost
Business qn: Which models are most expensive to maintain?
*/

SELECT 
    v.model,
    AVG(sv.service_cost) as avg_service_cost,
    RANK() OVER(ORDER BY AVG(sv.service_cost) DESC) as cost_rank
FROM vehicles v
JOIN service_visits sv
ON v.vehicle_id = sv.vehicle_id
GROUP BY v.model;