--/DROP table IF EXISTS retail_db;
create table retail_db(
transaction INT primary key,
sale_date DATE, 
sale_time TIME,
customer_id INT,
gender VARCHAR(20) ,
age INT,
category VARCHAR(20),
price_per_unit FLOAT ,
quantity INT,
cogs FLOAT,
total_sale FLOAT
);

update retail_db
set gender='Male'
where gender='M';
update retail_db
set gender='Female'
where gender='F';
select * from retail_db;

SELECT COUNT(*) as Total_transaction from retail_db;
SELECT sum(total_sale) as Total_revenue from retail_db;
SELECT AVG(total_sale) as Avg_transaction from retail_db;
SELECT COUNT(DISTINCT customer_id) as unique_customers from retail_db;




-- category that generate most revenue

select category, sum(total_sale) as revenue 
from retail_db 
group by category
order by revenue desc;

-- monthly sale trend 
select extract (YEAR from sale_date) as year,
extract (MONTH from sale_date) as month,
sum(total_sale) as total_revenue,
count(*) as total_no_of_transaction from retail_db
group by extract (YEAR from sale_date),extract (MONTH from sale_date)
order by year,month;

-- top ten customer by spending 
select customer_id, sum(total_sale) as spending,
COUNT(*) AS total_transactions,
    AVG(total_sale) AS average_spending
from retail_db
group by customer_id
order by spending desc
limit 10;

-- gender wise contribution
SELECT
    gender,
    COUNT(*) AS transactions,
    SUM(total_sale) AS revenue,
    ROUND(AVG(total_sale)::Numeric, 2) AS average_sale
FROM retail_db
GROUP BY gender
ORDER BY revenue DESC;

-- Best selling category by month
select category,
extract (YEAR from sale_date) as year,
extract (Month from sale_date) as month,
sum(total_sale) as sales
from retail_db WHERE EXTRACT(MONTH FROM sale_date) IN ( 9, 10, 11, 12)
group by extract (YEAR from sale_date),
extract (Month from sale_date) ,category
order by year,month,sales desc;

-- my insight
select EXTRACT(year FROM sale_date) as year,
sum(total_sale) as sale_in_last_four_month 
from retail_db
where EXTRACT(MONTH FROM sale_date) IN ( 9, 10, 11, 12)
and EXTRACT(year FROM sale_date) in (2022,2023)
group by EXTRACT(year FROM sale_date) ;

select EXTRACT(year FROM sale_date) as year,
sum(total_sale) as sale_till_aug 
from retail_db
where EXTRACT(MONTH FROM sale_date) not IN ( 9, 10, 11, 12)
and EXTRACT(year FROM sale_date) in (2022,2023)
group by EXTRACT(year FROM sale_date) ;

-- age group 
SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    COUNT(*) AS transactions,
    SUM(total_sale) AS revenue,
    ROUND(AVG(total_sale)::numeric, 2) AS average_sale
FROM retail_db
GROUP BY age_group
ORDER BY revenue DESC;

SELECT
    customer_id,
    COUNT(*) AS purchase_count
FROM retail_db
GROUP BY customer_id
HAVING COUNT(*) >= 3
ORDER BY purchase_count DESC;

--profit by category 
SELECT
    category,
    SUM(total_sale) AS revenue,
    SUM(cogs) AS total_cost,
    SUM(total_sale - cogs) AS profit,
        SUM(total_sale - cogs) * 100.0 / SUM(total_sale) AS profit_margin_percentage
FROM retail_db
GROUP BY category
ORDER BY profit DESC;

SELECT
    category,
    SUM(total_sale) AS revenue,
    RANK() OVER (
        ORDER BY SUM(total_sale) DESC
    ) AS revenue_rank
FROM retail_db
GROUP BY category;

select extract(YEAR from sale_date) as year,
extract(MONTH from sale_date) as month,
sum(total_sale) as sales,
Rank() over(partition by extract(YEAR from sale_date)
 ORDER BY SUM(total_sale) DESC) as rank
 from retail_db
 group by extract(YEAR from sale_date),
 extract(MONTH from sale_date)
;




