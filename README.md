# E-Commerce Data Analysis

## About Dataset
### Here, This dataset contains data about sales in different genders wrt different various amount of goods.This data is available as a CSV file. I'm going to analyze this data set using the postgresql. 



## Data Cleaning
``` sql
select * from retail_sales 
where transactions_id is null
or
 sale_date is null 
or
 sale_time is null
or
 customer_id is null
or
 gender is null
or
 category is null
or
 quantiy is null
or
 price_per_unit is null
or
 cogs is null
or
 total_sale is null
or
 total_sale is null
```



## Data Exxploration

```sql

select count (*) total_sale from retail_sales

select distinct category from retail_sales
```



#  Tasks


## 1.Sql query to retrive all col for sale made on '2022-11-05'.

``` sql
select * 
	from retail_sales 
	where sale_date = '2022-11-05';
```

## 2.sql query to retrieve all transaction where the category is clothing and quantity sold is more then 4 in month of nov-2022.

```sql
select * from retail_sales
	where category = 'Clothing'
	and 
	quantiy >= 4
	and 
	to_char(sale_date, 'YYYY-MM') = '2022-11'
```

## 3.sql query to calculate the total sales (total_sale ) for each category.

```sql
select category,
	SUM(total_sale)as net_sale,
	count(*) total_orders
	from retail_sales
	group by 1;
```

## 4.sql query to find the avg age of customers who purchased items from the beauty category.

```sql
select 
	round(avg(age), 2) as Avg_age
	from retail_sales 
	where category = 'Beauty';
```

## 5.sql query to find all the transactions where the total_sales is greater than 100?

```sql
select *
	from retail_sales
	where total_sale >= 1000;
```

## 6.sql query to find the total no of transaction (transaction_id) made by each gender in each category.

```sql
select
	category,
	gender,
	count(*) as total_transactions
	from retail_sales
	group by category , gender 
	order by 1;
```

## 7.sql query to calculate the avg sale for the each month. find out best selling month in each year.

```sql
select * from (
	select 
		extract (year from sale_date) as year,
		extract (month from sale_date) as month,
		avg(total_sale) as avg_sale,
		rank() over(partition by extract (year from sale_date) order by avg(total_sale)desc)
		from retail_sales
		group by 1, 2) as tr
	where rank = 1;
```

## 8.sql query to find the top 5 customer based on highest total sales.

```sql
select 
	customer_id,
	sum(total_sale) as total_sales
	from retail_sales
	group by 1
	order by 2 desc
	limit 5;
```

## 9.sql query to find the no unique cutomers who purchased items from each category?

```sql
select 
	category,
	count(distinct customer_id) as unique_category
	from retail_sales 
	group by 1
```

## 10. sql query tp create each shift and number of orders (for eg = morning <= 12, afternoon between 12 & 17, Evening >17).

```sql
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
```


# Findings

### - Sales data shows clear seasonal and monthly trends, with certain months outperforming others.

### - Clothing and Beauty categories stand out as major contributors to overall revenue.

### - High-value transactions (sales > 100) highlight premium customers worth focusing on.

### - Top customers contribute disproportionately to total sales, showing the importance of retention.

### - Gender-based patterns reveal differences in category preferences.

### - Customer demographics (like age) influence purchase behavior in specific categories.

### - Shift-wise analysis indicates peak order times, useful for staffing and inventory planning.


# Conclusion

### - SQL-based analysis provided actionable business insights from raw retail sales data.

### - Findings can guide inventory decisions, promotional timing, and targeted marketing.

### - Understanding customer behavior and demographics supports better segmentation and loyalty strategies.

### - Operational insights (shift trends, bulk orders) help in resource optimization.

### - Overall, the project proves that data-driven decision-making is essential for retail growth and efficiency.
