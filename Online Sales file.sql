create database sales;
use sales;
create table online_sales(order_id int(5) primary key,order_date date,amount int(10),product_id int(10));
select * from online_sales;
insert into online_sales values
(1, '2024-01-15', 250.00, 101),
(2, '2024-01-18', 150.00, 102),
(3, '2024-02-02', 300.00, 103),
(4, '2024-02-10', 400.00, 104),
(5, '2024-03-05', 500.00, 105),
(6, '2024-03-20', 350.00, 101),
(7, '2024-04-01', 450.00, 106),
(8,'2024-05-29',599.00,103);
select * from online_sales;
select count(distinct product_id) as product_id from online_sales;
SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,
SUM(amount) AS monthly_revenue
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

select date_format(order_date,'%y') as year,
sum(amount) as monthly_revenue
from online_sales
group by year
order by monthly_revenue desc
limit 3;
