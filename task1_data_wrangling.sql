create database apex_analytics;
use apex_analytics;
/* VERIFY THE IMPORT*/
select * from sales_dataset;

/*VIEW TABLE STRUCTURE*/
describe sales_dataset;

select count(*) as total_rows from sales_dataset;
show warnings;
select min(order_id), max(order_id) from sales_dataset;
select count(distinct order_id) as unique_orders from sales_dataset;
/*CHECK MISSING VALUES*/
select * from sales_dataset where order_id is null or customer_id is null or customer_name is null or age is null or
gender is null or city is null or product is null or category is null or quantity is null or 
unit_price is null or total_sales is null;

/* CHECK DUPLICATE RECORDS */
select order_id, count(*) as duplicate_count from sales_dataset group by order_id having count(*)>1;
select * from sales_dataset where order_id="ORD100050";

/* CHECK DATA RANGE */
select min(age), max(age), min(quantity), max(quantity), min(unit_price), max(unit_price),
min(total_sales), max(total_sales) from sales_dataset;

/* VERIFYING TOTAL SALES */
select order_id, quantity, unit_price, total_sales, round(quantity*unit_price,2) as calculated_sales 
from sales_dataset where abs(total_sales-(quantity*unit_price))>0.01;

/* CONVERT DATA TYPES */
alter table sales_dataset modify age int;
alter table sales_dataset modify quantity int;
alter table sales_dataset modify unit_price decimal(10, 2);
alter table sales_dataset modify total_sales decimal(10, 2);

/* REMOVE EXTRA SPACES */
set sql_safe_updates=0;
update sales_dataset set city=trim(city);
update sales_dataset set product=trim(product);
update sales_dataset set product=trim(category);

/* TO VIEW CLEANED DATA */ 
select * from sales_dataset;