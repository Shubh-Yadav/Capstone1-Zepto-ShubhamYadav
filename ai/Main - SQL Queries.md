**Session 5 \- 6 Sep**

\-- Database \-\> Store organised Data  
\-- Collection of related tables \-\> orders, customers, restaurants 

\-- Table \-\> mix of rows and columns   
\-- Query a table \-\> SQL (Structured Query Language) 

\-- Syntax of SQL: 

**SELECT \-- Display the data on the screen ( can keep either \* or specific column names)**  
**FROM \-- mention the table name, from which data is to be extracted** 

\-- Display all the rows and all columns of customers table 

**SELECT customer\_id, name, city, signup\_date**  
**FROM customers ;** 

\-- Display specific columns only like name and city

**SELECT name, city**  
**FROM customers ;** 

\-- Shortcut to get all the columns of the table 

**SELECT \***   
**FROM orders;** 

\-- Add delivery fee of Rs. 30 to each order amount  
\-- **Alias (AS)** \- to rename columns or tables 

**SELECT amount, amount \+ 30 AS new\_amount , status**  
**FROM orders;** 

\-- new\_amount column is present only in the output on screen, but is not actually added in the table. The original table and columns remain the same. 

\-- Can you tell how many **unique** cities we have in the data

**SELECT DISTINCT city**  
**FROM customers;** 

\-- Display customers belong to Mumbai

**SELECT \***  
**FROM customers**   
**WHERE city \= 'Mumbai' ; \-- filter the data** 

\-- Display all orders where amount is greater than 500 

**SELECT \***  
**FROM orders**   
**WHERE amount \> 500 ;** 

\-- Display customers belong to Mumbai or Delhi   
\-- Multiple conditions \- AND , OR 

**SELECT \***  
**FROM customers**   
**WHERE city \= 'Mumbai' OR city \= 'Delhi' ;** 

\-- Display customers belong to Mumbai or Delhi or Pune 

**SELECT \***  
**FROM customers**   
**WHERE city \= 'Mumbai' OR city \= 'Delhi' OR city \= 'Pune' ;** 

\-- Alternative of multiple OR conditions on same column is using **IN**

**SELECT \***  
**FROM customers**  
**WHERE city IN ('Mumbai', 'Delhi', 'Pune')**

\-- Finding NULL records

**SELECT \***  
**FROM orders**  
**WHERE payment\_method IS NULL ;** 

**Session 6 \- 12 Sep** 

\-- Get all the rows where payment\_method or delivery\_time\_minutes IS NULL 

**SELECT \***  
**FROM orders**   
**WHERE payment\_method IS NULL OR delivery\_time\_minutes IS NULL;**   
\-- Get all the January orders 

**SELECT \***  
**FROM orders**   
**WHERE order\_date \>= '2024-01-01' AND order\_date \<= '2024-01-31' ;**

 **BETWEEN operator**

\-- BETWEEN (used when you have start point and end point \- both are inclusive) 

**SELECT \***  
**FROM orders**   
**WHERE order\_date BETWEEN '2024-01-01' AND '2024-01-31';** 

\-- Get all the orders of UPI payment with amount between 500 to 1000 (both included) 

**SELECT \***   
**FROM orders**   
**WHERE payment\_method \= 'UPI' AND amount BETWEEN 500 AND 1000 ;** 

**LIKE Operator**

\-- Names of customers that starts with A

**SELECT \***   
**FROM customers**  
**WHERE name LIKE 'A%'**

\-- Names of customers that starts with A and ends with r

**SELECT \***   
**FROM customers**  
**WHERE name LIKE 'A%r'** 

\-- Names of customers that contains 'an' anywhere

**SELECT \***   
**FROM customers**  
**WHERE name LIKE '%an%'**

\-- Names of customers that have 2nd alphabet as d and ends with o

**SELECT \***   
**FROM customers**  
**WHERE name LIKE '\_d%o'**  
\-- Filter all UPI orders and display the output in sorted order of amount column 

**SELECT \***   
**FROM orders**   
**WHERE payment\_method \= 'UPI'**    
**ORDER BY amount ASC ;** 

\-- Get in descending order of amount 

**SELECT \***   
**FROM orders**   
**WHERE payment\_method \= 'UPI'**    
**ORDER BY amount DESC ;** 

\-- LIMIT clause \-\> always picks up 'n' rows from the top 

**String Functions** 

\-- UPPER(column\_name) \-\> will give all values in UPPERCASE   
\-- LOWER(column\_name) \-\> will give all values in lowercase  
\-- TRIM(column\_name) \-\> remove extra starting and ending spaces  (similar as strip function in Python) 

\-- SUBSTR(column\_name, start\_index, length) \-\> similar as SLICING in Python   
\-- REPLACE(column\_name, value, new\_value) \-\> to replace specific part of the column value 

**SELECT name, substr(name, 2, 3\) as part\_name**  
**FROM customers ;** 

**SELECT name, replace(name, 'Ad', 'TD') as part\_name**  
**FROM customers ;** 

\-- Python \-\> substr(skill, 3, 3\) \-\> tho   
\-- Python \-\> replace(skill, 'th' , 'ck') \-\> Pyckon

**Date Functions** 

**select 	   order\_id ,**   
		   **order\_date,**  
        **strftime('%Y', order\_date) as order\_year,**  
        **strftime('%m', order\_date) as order\_month**  
**from orders** 

Common Format Codes of ‘strftime’

* %Y: 4-digit year (e.g., 2026)  
* %m: 2-digit month (e.g., 09)  
* %d: 2-digit day of the month (e.g., 07)  
* %H: Hour in 24-hour format (00–23)  
* %M: Minute (00–59)  
* %S: Second (00–59) 

Above function and format codes are for SQLite

**Homework:** Look for date functions and their format in **MySQL** as well


SQLite Function                             MySQL Functions 

\-- julianday 

**SELECT order\_id, order\_date,**   
**julianday('2024-04-01') \- julianday(order\_date) AS days\_ago**  
**FROM orders;**  
**Session 7 \- 13 Sep**

**Aggregate Functions** 

\-- COUNT  
\-- SUM   
\-- AVG   
\-- MIN   
\-- MAX 

**SELECT** 

	**COUNT(\*) as total\_orders,**

    **SUM(amount) as total\_revenue,**

    **AVG(amount) as avg\_order\_amount,** 

    **MIN(amount) as min\_order\_amount,** 

    **MAX(amount) as max\_order\_amount**

 **FROM orders** 

 

 

 \-- Get the total\_orders and average\_order\_amount of only UPI payments  

**SELECT** 

	**COUNT(\*) as total\_orders,**

    **AVG(amount) as avg\_order\_amount**

**FROM orders** 

**WHERE payment\_method \= 'UPI'** 

 

**GROUP BY** 

\-- Count number of customers per city 

**SELECT city, COUNT(\*) as total\_customers**

**FROM customers**

**GROUP BY city ;** 

\-- How many orders were cancelled, delivered, pending or refunded 

**SELECT status, COUNT(\*) as total\_orders**

**FROM orders**

**GROUP BY status;** 

\-- Get the Total Revenue generated every month 

**SELECT** 

	**strftime('%m', order\_date) as order\_month,**

    **SUM(amount) as total\_revenue**

    

**FROM orders**

**GROUP BY order\_month ;** 

   

\-- For each status in orders table, return total\_orders and avg\_order\_amount 

**SELECT** 

	**status,**

    **COUNT(\*) as total\_orders,** 

    **AVG(amount) as avg\_order\_amount** 

**FROM orders** 

**GROUP BY status ;** 


\-- Count number of customers per cities and display only those cities where number of customers is more than 1 

**SELECT city, COUNT(\*) as total\_customers**

**FROM customers**

**GROUP BY city**

**HAVING COUNT(\*) \> 1 ;** 

\-- HAVING clause \-\> Used with GROUP BY to filter aggregated columns 

\-- WHERE \-\> runs only on the original columns of the table 

\-- WHERE total\_customers \> 1 \- Incorrect approach

\-- Get the total orders and avg\_delivery\_time of different payment\_methods and display only those payment methods where total orders are more than 5 

\-- payment\_method, total\_orders, avg\_delivery\_time 

**SELECT**

**payment\_method,** 

    **COUNT(\*) as total\_orders,** 

    **AVG(delivery\_time\_minutes) as avg\_delivery\_time** 

**FROM orders** 

**GROUP BY payment\_method** 

**HAVING COUNT(\*) \> 5 ;** 

\-- Get the total orders and avg\_delivery\_time of different payment\_methods in sorted order of total orders 

\-- payment\_method, total\_orders, avg\_delivery\_time 

**SELECT**

	**payment\_method,** 

    **COUNT(\*) as total\_orders,** 

    **AVG(delivery\_time\_minutes) as avg\_delivery\_time**

**FROM orders** 

**WHERE payment\_method IS NOT NULL**

**GROUP BY payment\_method** 

**ORDER BY total\_orders ASC ;** 

**\-- Order of Execution in SQL** 

\-- FROM \-\> to get the table / data

\-- WHERE \-\> to do initial filtering 

\-- GROUP BY \-\> Create unique groups

\-- HAVING \-\> Filter aggregated columns 

\-- SELECT \-\> Display the columns in output 

\-- ORDER BY \-\> Sort the data 

\-- LIMIT \-\> To restrict the rows in the display 

\-- **Aggregations** 

 \-- 5 Aggregation Functions 

 \-- GROUP BY \-\> To create unique groups and then aggregate columns

 \-- HAVING \-\> with GROUP BY, to filter aggregated columns 

 \-- **WHERE** \-\> It runs row by row only on the original columns 

\-- CASE WHEN \- similar to IF ELSE in Python 

\-- Create amount\_category column as per below conditions : 

| if amount \< 400 then 'low' |
| :---- |
| amount \> 400 and \< 800 then **'medium'** |
| else **'high'** |

**SELECT** 

	**amount,**

    **CASE** 

    	**WHEN amount \< 400 THEN 'low'**

        **WHEN amount \> 400 AND amount \< 800 THEN 'medium'**

        **ELSE 'high'**

    **END as amount\_category** 

**FROM orders**

**ORDER BY amount ASC;** 

\-- Can we get month name \- January, February and March instead of 1, 2 or 3 

**select** 

	**order\_date,**

    **CASE** 

    	**WHEN strftime('%m', order\_date) \= '01' THEN 'January'**

        **WHEN strftime('%m', order\_date) \= '02' THEN 'February'**

        **WHEN strftime('%m', order\_date) \= '03' THEN 'March'**

    **END as month\_name**

**from orders;** 

\-- For new column \- amount\_category created using below conditions: 

\-- if amount \< 400 then 'low'

\-- amount \> 400 and \< 800 then 'medium'

\-- else 'high'

\-- Return total orders of low, medium and high category 

**SELECT** 

    **CASE** 

    	**WHEN amount \< 400 THEN 'low'**

        **WHEN amount \> 400 AND amount \< 800 THEN 'medium'**

        **ELSE 'high'**

    **END as amount\_category,** 

    **COUNT(\*) as total\_orders**

    

**FROM orders**

**GROUP BY amount\_category** 

**ORDER BY total\_orders DESC;** 

		**JOIN the tables using Common column**

		

		     **Common Column**

	orders	**customer\_id**

	customers	

		

	orders	**restaurant\_id**

	restaurants 	

		

	customers	**no common column** 

	restaurants	

		

		

**NOTE:** 

1. Just because the names of columns in different tables are same or the values are same \- doesn't mean those are the actual common columns	  
2. mostly \- id columns are preferred to be the common columns 	

**Session 8 \- 19 Sep**

**JOINS**

**SELECT e.emp\_id, e.emp\_name, e.department\_id, d.dept\_name**

**FROM departments d LEFT JOIN employees e**

**SELECT e.emp\_id, e.emp\_name, e.department\_id, d.dept\_name**

**FROM employees e RIGHT JOIN departments d**

**Conclusion:** RIGHT JOIN can always be replicated using LEFT JOIN, just by swapping the tables and hence LEFT JOIN is widely used and popular

**Fact:** NULL is not equal to another NULL in SQL 

**\-- CROSS JOIN on restaurants and customers** 

**SELECT COUNT(\*)**

**FROM restaurants, customers ;** 

**\-- Display all the customers with their names and total amount spend on multiple orders** 

\-- name \- customers , total\_amount \- amount \- orders 

\-- Display total\_amount greater than 1000

**SELECT** 

	**c.name,**

    **SUM(o.amount) as total\_amount**

**FROM customers c INNER JOIN orders o** 

**ON c.customer\_id \= o.customer\_id** 

**GROUP BY c.name**

**HAVING SUM(o.amount) \> 1000** 

\-- Display restaurant\_name with month\_number and calculate total\_revenue

\-- restaurant\_name \- restaurants 

\-- month\_number \- order\_date \- orders 

\-- total\_revenue \- amount \- orders 

**SELECT** 

 	**r.name,**

    **strftime('%m', o.order\_date) as order\_month,**

    **SUM(o.amount) as total\_revenue**

**FROM restaurants r INNER JOIN orders o**

**ON r.restaurant\_id \= o.restaurant\_id** 

**GROUP BY r.name, order\_month ;** 

**\-- Subqueries** 

**SELECT** 

**order\_id,**

    **order\_date,**

    **amount,**

    **(SELECT AVG(amount) FROM orders ) as avg\_amount**

**FROM orders** 

**Session 9 \- 20 Sep**

**SELF JOIN**

**SELECT** 

	**c.customer\_id,**

    **c.name,**

    **r.name as referee\_name**

**FROM customers c LEFT JOIN customers r** 

**ON c.referred\_by\_customer\_id \= r.customer\_id**

**NOTE:**

1. There is no term like SELF JOIN in SQL, when we do normal joins but with the same table (different alias), then we call it as a self join   
2. Mostly we use INNER and LEFT JOIN here as well.   
3. ON condition is very critical in SELF JOIN to get accurate results. 

**WINDOW FUNCTIONS**

- **Syntax**

**FUNCTION(col\_name) OVER** 

**(PARTITION BY col\_name ORDER BY col\_name)**

**NOTE:**

1. OVER () is mandatory  
2. PARTITION BY and ORDER BY are Optional  
3. If you use SUM() function with ORDER BY inside OVER, then it will give the **running sum** in that order


\-- Show all the rows but also a new column of total revenue 

\-- Approach 1 \- Subqueries 

\-- SELECT 

\--  	\*,

\--     (SELECT SUM(amount) FROM orders) as total\_revenue

\-- FROM orders; 

 

 

 **\-- Window Functions**

 SELECT 

 	\*,

    SUM(amount) OVER () as total\_revenue 

FROM orders 

 

 SELECT 

 	\*,

    SUM(amount) OVER (PARTITION BY payment\_method) as total\_revenue 

FROM orders 

    

\-- ORDER BY

  SELECT 

 	\*,

    SUM(amount) OVER (ORDER BY order\_date desc) as total\_revenue 

FROM orders 

    

\-- Window Functions 

\-- FUNCTION(col\_name) OVER (PARTITION BY col\_name ORDER BY col\_name)

**\-- Get the total revenue of entire table** 

\-- SUM(amount) OVER () as total\_revenue 

**\-- Get the total revenue per payment\_method** 

\-- SUM(amount) OVER (PARTITION BY payment\_method) as total\_revenue 

**\-- Get the running total sum per payment\_method in the order of order placed** 

\-- SUM(amount) OVER (PARTITION BY payment\_method ORDER BY order\_date) as running\_total


**UPI \- 1 April \- 100 \- 100**

**UPI \- 2 April \- 200 \- 300**

**UPI \- 4 April \- 400 \- 700**

**Cash- 2 April \- 500 \- 500**

**Cash- 4 April \- 300 \- 800**

**\-- Display all the order details, and include another column of MAX order amount per status column** 

SELECT 

	order\_id,

    status,

    MAX(amount) OVER (PARTITION BY status) as max\_order\_amount 

FROM orders

\-- Give ranks as per the amount column 

**SELECT**   
	**order\_id,**   
    **amount,**  
    **ROW\_NUMBER() OVER (ORDER BY amount desc) as row\_number**   
**FROM orders**

\-- Give ranks as per amount column but for each payment\_method

**SELECT**   
	**order\_id,**   
    **amount,**  
    **payment\_method,**  
    **DENSE\_RANK() OVER (PARTITION BY payment\_method ORDER BY amount desc) as rank**   
**FROM orders**

**\-- CTEs \- Common Table Expressions** 

\- Are used to store a query output temporarily in an alias \- cte 

**Syntax:**

**WITH cte as (**

	**SQL Query \- temporary output**

**)**

**Final Query \- final output** 

**\-- CTEs \- Common Table Expressions** 

\-- Provide top 3 orders per payment\_method 

**with cte as** 

**(SELECT** 

	**order\_id,** 

    **amount,**

    **payment\_method,**

    **DENSE\_RANK() OVER (PARTITION BY payment\_method ORDER BY amount desc) as rank** 

**FROM orders)**

**SELECT \***

**FROM cte**

**WHERE rank \<= 3** 

**\-- Display top 2 customer\_name, total\_amount\_spent per payment\_method** 

\-- Display Top2 customers with their names as per total amount spent for each payment\_method

**\-- 3 steps** 

**\-- JOINS \-\> to get the customer name** 

**\-- GROUP BY \-\> to calculate total\_amount\_spent**

**\-- RANKING and Filtering the ranks** 

**WITH cte1 as (**

**SELECT**

	**o.payment\_method,**

    **o.amount,**

    **c.name**

**FROM orders o INNER JOIN customers c**

**ON o.customer\_id \= c.customer\_id** 

**)**

**,**

**cte2 as (**

**SELECT** 

	**payment\_method,**

    **name,**

    **SUM(amount) as total\_amount\_spent**

**FROM cte1** 

**GROUP BY payment\_method, name )** 

**,**

**cte3 as (**

**SELECT**

	**\*,**

    **DENSE\_RANK() OVER (PARTITION BY payment\_method ORDER BY total\_amount\_spent desc) as rank** 

**FROM cte2 )**

**SELECT** 

 **\***

**FROM cte3**

**WHERE rank \<= 2**

**What is an Index?** 

\-- A separate, sorted lookup structure built on one or more columns, so a query filtering on that column jumps straight to matching rows instead of reading the entire table.

**Example:** 

**SELECT COUNT(\*), SUM(amount)**

**FROM orders\_large**

**WHERE customer\_id \= 7; \-- row-by-row comparison on all 3 lac rows** 

\-- Total orders / rows and Total amount spent by customer id 7 

\-- Out of all 3 lac rows, only 60 rows are present for customer\_id \= 7 

\-- COUNT(\*) \= 60, SUM(amount) \= 31720 but every one of 300,000 rows gets checked to find those 60, with no index yet 

**\-- Points to remember**

\-- 1\. Without index, operations like filtering, ordering and joining are heavy 

\-- operations, and takes the entire table scan and does row-by-row comparisons. 

\-- 2\. On the columns that are frequently used in filtering, ordering and joining,

\-- we can create an index and give a name, so that instead of entire table scan,

\-- index helps to get the results with minimum comparisons 

\-- 3\. Use EXPLAIN QUERY PLAN to check and verify, if the query is doing the entire 

\-- table scan or using INDEX for that query.  

**Note:**

**Indexing**

**\-- It's not about time reduction** 

**\-- It's about comparison reduction (instead of entire table scan, it does minimum searches)** 

**Reporting:** 

* **Revenue report** — a total over a time period  
* **Customer report** — a total per customer  
* **Category report** — a total per business dimension, like cuisine  
* **Pending-status report** — different in kind: a list of individual problems needing attention, not a total at all

**\-- Revenue Report** 

\-- For each year-month level \- get the monthly revenue calculated 

\-- Have to use order\_date column to extract year and month

\-- revenue will come from amount column 

**SELECT**

	**strftime('%Y', order\_date) as order\_year,**

    **strftime('%m', order\_date) as order\_month,** 

    **SUM(amount) as total\_revenue** 

    

**FROM orders\_large** 

**GROUP BY order\_year, order\_month** 

**ORDER BY order\_year, order\_month ;** 

\-- Can you tell which year-month has the highest revenue 

**SELECT**

	**strftime('%Y', order\_date) as order\_year,**

    **strftime('%m', order\_date) as order\_month,** 

    **SUM(amount) as total\_revenue** 

    

**FROM orders\_large** 

**GROUP BY order\_year, order\_month** 

**ORDER BY total\_revenue desc**

**LIMIT 1 ;** 

**\-- Customer Report**  

\-- For each customer , get the total orders placed and total amount spent for Delivered orders

\-- customer\_id, total\_orders, total\_amount\_spent \- sorted on customer\_id 

**SELECT** 

	**customer\_id,** 

    **COUNT(\*) as total\_orders,** 

    **SUM(amount) as total\_amount\_spent** 

    

**FROM orders\_large**

**WHERE status \= 'Delivered'**

**GROUP BY customer\_id** 

**ORDER by total\_amount\_spent desc ;** 

**\-- Category Report** 

\-- orders\_large and restaurants 

\-- For each restaurant \- give maximum amount spent and number of customers who ordered from restaurant

\-- restaurant\_name, max\_order\_amount, total\_customers 

**SELECT** 

	**r.name as restaurant\_name,** 

    **MAX(o.amount) as max\_order\_amount,** 

    **COUNT(DISTINCT o.customer\_id) as total\_customers**

**FROM restaurants r LEFT JOIN orders\_large o** 

**ON r.restaurant\_id \= o.restaurant\_id** 

**GROUP BY r.name** 

  


 

 

