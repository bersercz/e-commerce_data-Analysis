--Project Sales Data-Analysis 

create table retail_sales(
	transactions_id	int primary key,
	sale_date	date,
	sale_time	time,
	customer_id	 int,
	gender	varchar(10),
	age	int,
	category	varchar(15),
	quantiy		int,
	price_per_unit	float,
	cogs	float,
	total_sale float
);

select * from retail_sales;

select count (*) from retail_sales
limit 10

-- Data Cleaning 

select * from retail_sales 
where transactions_id is null

select * from retail_sales
where sale_date is null 

select * from retail_sales
where sale_time is null

select * from retail_sales
where customer_id is null

select * from retail_sales
where gender is null

select * from retail_sales
where category is null

select * from retail_sales
where quantiy is null

select * from retail_sales
where price_per_unit is null

select * from retail_sales
where cogs is null

select * from retail_sales
where total_sale is null

-- or we can also do in simple terms using operators
-- select * from retail_sales
-- where index_name1 is null
-- or
-- where index_name2 is null
-- or...... infinite

delete from retail_sales
where total_sale is null

-- Data exploration

select count (*) total_sale from retail_sales

select distinct category from retail_sales

--Data Analysis or Buisness Analysis

-- 1.Sql query to retrive all col for sale made on '2022-11-05'.


select * 
	from retail_sales 
	where sale_date = '2022-11-05';



-- 2.sql query to retrieve all transaction where the category is clothing and quantity sold is more then 4 in month of nov-2022.

select * from retail_sales
	where category = 'Clothing'
	and 
	quantiy >= 4
	and 
	to_char(sale_date, 'YYYY-MM') = '2022-11'
	
	
-- 3.sql query to calculate the total sales (total_sale ) for each category.

select category,
	SUM(total_sale)as net_sale,
	count(*) total_orders
	from retail_sales
	group by 1;


-- 4.sql query to find the avg age of customers who purchased items from the beauty category.


select 
	round(avg(age), 2) as Avg_age
	from retail_sales 
	where category = 'Beauty';



-- 5.sql query to find all the transactions where the total_sales is greater than 100?

select *
	from retail_sales
	where total_sale >= 1000;




-- 6.sql query to find the total no of transaction (transaction_id) made by each gender in each category.

select
	category,
	gender,
	count(*) as total_transactions
	from retail_sales
	group by category , gender 
	order by 1;



-- 7.sql query to calculate the avg sale for the each month. find out best selling month in each year.

select * from (
	select 
		extract (year from sale_date) as year,
		extract (month from sale_date) as month,
		avg(total_sale) as avg_sale,
		rank() over(partition by extract (year from sale_date) order by avg(total_sale)desc)
		from retail_sales
		group by 1, 2) as tr
	where rank = 1;



-- 8.sql query to find the top 5 customer based on highest total sales.

select 
	customer_id,
	sum(total_sale) as total_sales
	from retail_sales
	group by 1
	order by 2 desc
	limit 5;



-- 9.sql query to find the no unique cutomers who purchased items from each category?

select 
	category,
	count(distinct customer_id) as unique_category
	from retail_sales 
	group by 1
	

	
-- 10. sql query tp create each shift and number of orders (for eg = morning <= 12, afternoon between 12 & 17, Evening >17).

with hourly_sales as (
select * ,
	case 
		when extract (hour from sale_time) < 12 then 'Morning'
		when extract (hour from sale_time) between 12 and 17 then 'Afternoon'
		else 'Evening'
	end as shift
	from retail_sales )
	select 
	shift,
	count (transactions_id) as total_orders
	from 
	hourly_sales
	group by shift
	order by 2 desc;