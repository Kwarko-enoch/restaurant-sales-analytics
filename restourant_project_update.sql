/* You have been asked to dig into the customer data to see
 which menu items are doing well/ not well and what the top customers seem to like */ 
use restaurant_db;
select * from menu_items;
select * from order_details;

-- checking for nulls in the table
SELECT
    COUNT(*) - COUNT(item_id) AS item_id_null,
     COUNT(*) - COUNT(order_details_id) AS order_details_id_null,
      COUNT(*) - COUNT(order_date) AS order_date_null,
       COUNT(*) - COUNT(order_time) AS order_time_null,
        COUNT(*) - COUNT(order_id) AS order_id_null
    from order_details;

#checking for % of nulls in the item_id-column
select ROUND(100.0 * (COUNT(*) - COUNT(item_id)) / COUNT(*), 2) AS item_id_null_pct
from  order_details;



-- number of items on the menu table
select count(menu_item_id) 
from menu_items;

 
 select item_name , price 
 from menu_items;
 
 -- what are the least and most expensive items on the menu
 select item_name , price 
 from menu_items
 order by price asc
 limit 1;
 
 select item_name , price 
 from menu_items
 order by price desc
 limit 1;
 
 -- How many italian dishes are on the menu 
 select count(*) as Num_of_italian_dishes
 from 
	(select * from menu_items 
           where category = 'italian') as italian_dishes;
           
select count(*) as Num_of_american_dishes
 from 
	(select * from menu_items 
           where category = 'american') as american_dishes;

-- what are the most and least expensive italian dishes on the menu
select * 
from menu_items 
where category = 'italian'
order by price asc 
limit 1;

select * 
from menu_items 
where category = 'italian'
order by price desc 
limit 1;


-- How many dishes are in each category
select category ,count(category) as category_Item_num
from menu_items
group by category ;

-- what is the average dish price within each category
select category , avg(price) as average_category_price
from menu_items
group by category;

-- view the order-details . what is the date range of the table
select *from order_details;

select order_id, order_date
from order_details
order by order_date asc
limit 1;

select order_id, order_date
from order_details
order by order_date desc
limit 1;


-- date range is from 2023-01-01 to 2023-03-31

select count(*)
from order_details;
-- total orders is 12234


-- how many items were ordered within the date
select  count(distinct order_id)
from order_details;

-- items ordered were 5370

-- which order had the most number of items
select order_id, count(item_id)
from order_details
group by order_id 
order by count(item_id) desc;


-- How many orders had more than 12 items
select count(*) as items_num from
(select order_id, count(item_id)
from order_details
group by order_id 
having count(item_id) > 12
order by count(item_id) desc) as item_12;

-- objective 3 
-- combine the menu items and order_details table in to a single table 
select *from menu_items;

/* created a view by combinig the ywo tables to avoid repeated join code*/
create view  V_Menu_orders_2 as
select M.*,O.*
from order_details  O  join menu_items M
on M.menu_item_id= O.item_id;

select * from V_menu_orders;

select m.*, o.* from order_details  o 
join menu_items  m on o.item_id = m.menu_item_id;

--  most ordered item
SELECT 
    item_id,
    COUNT(item_name) AS food_type_count,
    item_name,
    category
FROM
    v_menu_orders
GROUP BY item_id
ORDER BY COUNT(item_name) DESC
LIMIT 1;

-- least ordered item
SELECT 
    item_id,
    COUNT(item_name) AS food_type_count,
    item_name,
    category
FROM
    v_menu_orders
GROUP BY item_id
ORDER BY COUNT(item_name) ASC
LIMIT 1;

--  top 5 orders that spent the most money
SELECT 
    order_id, SUM(price) AS order_total
FROM
        v_menu_orders
GROUP BY order_id
ORDER BY SUM(price) DESC
LIMIT 5;

-- Details of highest spend order
SELECT 
    category, COUNT(item_id) AS highest_order_num
FROM
        v_menu_orders
WHERE
    order_id = '440'
GROUP BY category;

SELECT 
    category, COUNT(item_id) AS highest_order_num
FROM
    v_menu_orders
WHERE
    order_id IN (440 , 2075, 1957, 330, 2675)
GROUP BY category;

-- to get total number of indivual dishes sold accross
-- Top 10 sales by revenue for all menu
SELECT 
    item_name,
    price,
    menu_count,
    (menu_count * price)  as total_items_sales
FROM
    (SELECT 
        COUNT(item_id) AS menu_count, item_name, price
    FROM
        V_menu_orders
    GROUP BY item_name , price) AS dish_count
order by total_items_sales asc
limit  10;


-- Revenue genereted by categories
select  category, sum(menu_count * price) as sales
 from
 (
 SELECT 
        COUNT(item_id) AS menu_count, item_name, price,category
    FROM
            v_menu_orders
	GROUP BY item_name , price,category) as Price_menuCount
Group by category;

#total sales for the 3 months
select * from v_menu_orders;

with pre_sales as
   (select count(item_id) as quantity,price,order_date
from v_menu_orders
group by price, order_date)
select monthname(order_date) as months, sum(quantity *price) as sales
from pre_sales
group by monthname(order_date);


# which period of the dsye do we make more sale grouping into morning, afternoon and evening


select min(order_time)
from v_menu_orders;

select order_time from  order_details
where order_time < '17:00';

#sales by period of the day 
with pre_sales_time_period as
   (select count(item_id) as quantity,price,order_time
from v_menu_orders
group by price, order_time)
select 
case 
        when order_time < '12:00' then "morning"
        when order_time < '17:00' then "afternoon"
        else "evening" end as sales_day_period ,
        sum(quantity *price) as sales
from pre_sales_time_period
group by sales_day_period;


alter table order_details
add column day_of_week varchar(15);

select * from order_details;
update  order_details set 
day_of_week = dayname(order_date);

# orders by days of the week 
with pre_day_sales as
(select count(item_id)as quantity,price,order_date,day_of_week
from v_menu_orders_2
group by price,order_date,day_of_week)
select sum(quantity*price)as sales, day_of_week
from pre_day_sales
group by day_of_week
order by sales desc;

select * from v_menu_orders_2;


