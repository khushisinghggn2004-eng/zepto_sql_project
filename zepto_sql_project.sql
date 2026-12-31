create table zepto(
sku_id serial primary key ,
category VARCHAR(120),
name VARCHAR(150) not null,
mrp NUMERIC(8,2),
discountPerecent NUMERIC(5,2),
availableQuantity integer,
discountedSellingPrice numeric(8,2),
weightInGms integer,
outofStock boolean
);

--  Data Exploration 

-- count of rows 
select COUNT(*) FROM zepto;

-- sample data 
select * from zepto 
limit 10 ;

-- null values 
select * from zepto 
where name is null 
Or
category is null
or
mrp is null
or 
discountPerecent is null
or
discountedSellingPrice is null
or
weightINGms is null
or 
outofStock is null
or 
quantity is null;

-- different product categories 
select distinct category 
from zepto 
order by category ;

-- products in stock or out of stock 
select outofStock, COUNT(sku_id)
from zepto 
group by outofStock;

-- product name present multiple times 
select name , count(sku_id)as "number of skus"
from zepto
group by name 
having count(sku_id)>1 
order by count(sku_id) desc;

-- data cleaning

select * from zepto 
where mrp = 0 or discountedSellingPrice = 0 ;

delete from zepto 
where mrp = 0 ;

-- convert paise into rupees 
Update zepto 
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp, discountedSellingPrice from zepto 

-- Q1 Find the top 10 best value products based on discount percentage
select distinct name, mrp,discountPerecent
from zepto 
order by discountPerecent desc 
limit 10 ;

-- Q2 what are the products with high mrp but out of stock 
select distinct name,mrp
from zepto
where outOfStock = TRUE and mrp > 300 
order by mrp desc ;

-- calculate estimate revenue fro each category 
select category,
sum(discountedsellingPrice * availableQuantity) As total_revenue
from zepto 
group by category
order by total_revenue;

-- find all products where mrp is greater than 500 an discount is less than 100
select distinct name, mrp , discountPerecent
from zepto
where mrp > 500 AND discountPerecent < 10 
Order by mrp DESC,discountPerecent DESC;

-- find the top 5 categories offering the highest average discount percentage 
select category , 
round(avg(discountPerecent),2) as avg_discount
from zepto 
group by category 
order by avg_discount desc
limit 5;

--group the products into category like low, medium, bulk 
select distinct name, weightInGms,
case when weightInGms < 1000 then 'Low'
	when weightInGms < 5000 then 'medium'
	else 'BUlk'
	end as weight_category 
from zepto;

select  distinct category from zepto;

-- what is the total inventory weight per category 
select category,
sum(weightInGms * availableQuantity) As total_weight
from zepto 
group by category 
order by total_weight ;