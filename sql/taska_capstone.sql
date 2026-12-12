select * from orders; 
-- select * from customers; 

-- 1. Distinct cities where order rating is missing   

-- SELECT DISTINCT city 
-- from orders 
-- where rating IS NULL ; 


-- 2. Display order_id, city and status from Pune or Delhi, Paid only 

select order_id, city, status 
from orders 
where (city = 'Pune' OR city = 'Delhi' ) and status = 'Paid' ; 
 

select order_id, city, status 
from orders 
where city IN ('Pune','Delhi') and status = 'Paid' ; 

-- WHERE -> Runs on original table columns row-by-row

-- 3. COUNT orders placed between 5 and 10 July 

SELECT * 
FROM orders 
where order_date BETWEEN '2025-07-05' AND '2025-07-10' ; 


SELECT COUNT(DISTINCT rating) as total_orders  
FROM orders 
where order_date BETWEEN '2025-07-05' AND '2025-07-10' ; 

-- 4. Display all items - whose name starts with C 

SELECT DISTINCT item 
From orders 
WHERE item LIKE 'C%' ; 


-- 5. Calculate Paid revenue by City 
-- Revenue = qty * unit_price 

SELECT city, SUM(qty * unit_price) as revenue
FROM orders 
WHERE status = 'Paid' 
GROUP BY city ;  

-- Aggregated Columns - SUM, COUNT, MIN, MAX, AVG 


-- 6. Calculate Paid revenue by City and display cities with more than 800 as the revenue 

SELECT city, SUM(qty * unit_price) as revenue
FROM orders 
WHERE status = 'Paid' 
GROUP BY city 
HAVING revenue > 800; 

-- 7. Display Top 5 order_id with highest revenue 

SELECT order_id, qty * unit_price as revenue 
FROM orders 
ORDER BY revenue desc
LIMIT 5; 



















