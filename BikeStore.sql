create database BikeStore;
use BikeStore;
show tables;

desc brands;
desc categories;

-- Checking duplicate email id
with emailcheck as 
	(select email, row_number() over(partition by email) as row_num from stores) 
select email, row_num from emailcheck where row_num>1;

-- Checking duplicate phone number
with phonecheck as 
	(select phone, row_number() over(partition by phone) as row_num from stores) 
select phone, row_num from phonecheck where row_num>1;

-- Checking whether null values exists in columns list_price and quantity in order_items table
select * from order_items where list_price is null or quantity is null;

-- Customers who purchase Electric category bikes
select c.first_name, 
	   p.product_name, 
       cg.category_name, 
       p.list_price 
from customers c
 join orders o on c.customer_id=o.customer_id 
 join order_items oi on o.order_id=oi.order_id
 join products p on oi.product_id=p.product_id 
 join categories cg on p.category_id=cg.category_id 
where category_name='Electric Bikes';

-- Total Sales By Category 
select cg.category_name, 
	   sum(oi.list_price) as List_price, 
       sum(oi.quantity) as Total_quantity, 
       sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales_Price  
from order_items oi 
 join products  p on oi.product_id=p.product_id 
 join categories cg on p.category_id=cg.category_id 
group by cg.category_name; 

-- Top 3 Highest Revenue Category
select cg.category_name, 
	   sum(oi.list_price) as List_price, 
       sum(oi.quantity) as Total_quantity, 
       sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales_Price  
from order_items oi 
 join products  p on oi.product_id=p.product_id 
 join categories cg on p.category_id=cg.category_id  
group by cg.category_name order by Total_Sales_Price desc limit 3; 

-- Top 5 customer with more purchased based on total_sales_price
select c.first_name , 
	   c.customer_id, 
       sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales_Price 
from customers c 
 join orders o on c.customer_id=o.customer_id  
 join order_items oi on o.order_id=oi.order_id 
group by c.first_name, c.customer_id order by Total_Sales_Price desc limit 5;

-- Top 5 city with most purchase
select c.city ,
	   sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales_Price 
from customers c 
 join orders o on c.customer_id=o.customer_id  
 join order_items oi on o.order_id=oi.order_id 
group by c.city order by Total_Sales_Price desc limit 5;

-- Top 5 most stocked product (most available products)
select p.product_name, 
	   sum(s.quantity) as Total_Quantity 
from stocks s 
 join products p on s.product_id=p.product_id 
group by p.product_name order by Total_Quantity desc limit 5;

-- Top 5 most ordered bike
select p.product_name , 
	   sum(oi.quantity) as Total_Ordered 
from products p  
 join order_items oi on p.product_id=oi.product_id  
group by p.product_name order by Total_Ordered desc limit 5;

-- Top 5 Staffs who sell most bikes
select s.first_name , 
	   s.staff_id, count(*) as Total_Order 
from orders o 
 join staffs s on o.staff_id=s.staff_id 
group by s.first_name, s.staff_id order by Total_Order desc limit 5; 

-- Top 3 brands with most quantity ordered
select b.brand_name, 
	   sum(oi.quantity) as Total_Quantity, 
       sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales 
from brands b 
 join products p on b.brand_id=p.brand_id
 join order_items oi on p.product_id=oi.product_id 
group by b.brand_name order by Total_Quantity desc limit 3;

-- Top 3 brands with most revenue
select b.brand_name, 
	   sum(oi.quantity*oi.list_price *(1-oi.discount)) as Total_Sales 
from brands b 
 join products p on b.brand_id=p.brand_id
 join order_items oi on p.product_id=oi.product_id 
group by b.brand_name order by Total_Sales desc limit 3;

-- Products with more than 10% percent discount
select p.product_name, 
	   oi.discount*100 as Discount 
from products p 
 join order_items oi on p.product_id=oi.product_id 
where oi.discount>0.1;

-- Top affordable brand
select b.brand_name , 
	avg(oi.list_price) as avg_Price 
from  brands b 
 join products p on b.brand_id=p.brand_id 
 join order_items oi on p.product_id=oi.product_id 
group by b.brand_name order by avg_price limit 1;

-- Top Luxury brand
select b.brand_name , 
	   avg(oi.list_price) as avg_price 
from  brands b 
 join products p on b.brand_id=p.brand_id 
 join order_items oi on p.product_id=oi.product_id 
group by b.brand_name order by avg_price desc limit 1;

-- products which have been ordered
select distinct p.product_name 
from products p 
where exists (select 1 from order_items o where p.product_id=o.product_id);

-- products which havent been ordered
select p.product_name 
from products p 
where not exists (select 1 from order_items o where p.product_id=o.product_id);


-- Top 2 products with high price per category
select t.product_name, 
	   list_price, t.category_name, 
       row_num from 
       (select p.product_name, 
		       c.category_name, 
               p.list_price, 
               row_number() over(partition by c.category_name order by list_price desc) as row_num 
			   from products p join
		       categories c on c.category_id=p.category_id) t 
where row_num<3;

-- Left join 
select * from products p left join order_items o on p.product_id=o.product_id;

-- right join
select * from products p right join order_items o on p.product_id=o.product_id;

-- Total Sales by order year and order month
SELECT YEAR(order_date) as Order_Year, 
	   MONTH(order_date) as Order_Month,
       round(SUM(quantity*list_price*(1-discount))) as Total_Sales_Price 
from orders 
 join order_items on orders.order_id=order_items.order_id 
group by YEAR(order_date), MONTH(order_date);

-- 2nd most ordered bike
create or replace view productOi as
select p.product_name, sum(oi.quantity) as Total_Quantity from products p join
order_items oi on p.product_id=oi.product_id group by p.product_name;

select product_name,
	   Total_Quantity
from productOi 
where Total_Quantity=(select max(Total_Quantity) 
from productOi 
where Total_Quantity<(select max(Total_Quantity) from productOi));
#or 
with bikeNames as 
	(select product_name, 
		    Total_Quantity, 
            dense_rank() over(order by Total_Quantity desc)
			as bikeRank from productOi) 
select * from bikeNames where bikeRank=2;

-- using lag window function to compare monthly sales  
with lagMonth as 
	(select Month(o.order_date) as Order_Month, 
			round(sum(oi.list_price*oi.quantity*(1-discount))) as Total_Sales_Price , 
			lag(round(sum(oi.list_price*oi.quantity*(1-discount)))) 
            over(order by Month(order_date)) as prev_month_sales 
            from orders o join order_items oi on o.order_id=oi.order_id 
            group by Month(o.order_date)) 
select * from lagMonth;


-- Bike Category based on price
select product_name, list_price, 
case 
when list_price>5000 then 'Luxury'
when list_price>3000 then 'Premium'
when list_price>1500 then 'Affordable'
else 'Budget'
end as Bike_Category from products;


-- Highest revenue customer in each city
with custrev as 
	(select c.first_name, 
		    c.customer_id, c.city, 
            round(sum(oi.list_price*oi.quantity*(1-discount))) as Revenue 
			from customers c 
            join orders o on c.customer_id=o.customer_id 
            join order_items oi on o.order_id=oi.order_id 
			group by c.city, c.first_name, c.customer_id), 
ranked as 
	(select *, 
            row_number() over(partition by city order by Revenue desc) as rn 
		    from custrev) 
select first_name, city, Revenue from ranked where rn=1;


-- Top selling product by each brand
with TopProd as 
	(select p.product_name, 
    b.brand_name, 
    sum(oi.quantity) as Quantity_Sold, 
    row_number() over(partition by b.brand_name order by sum(oi.quantity) desc) as row_num 
	from brands b 
	join products p on b.brand_id=p.brand_id 
	join order_items oi on p.product_id=oi.product_id 
	group by b.brand_name, p.product_name) 
select product_name, brand_name, Quantity_Sold  from TopProd where row_num=1;
