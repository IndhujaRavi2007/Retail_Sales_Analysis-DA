create database Retail_Sales_Analysis;
drop table r1;
create table r1 (transactions_id int primary key,
                 sale_date date,
				 sale_time time,
				 customer_id int,
				 gender	varchar(10),
				 age int,
				 category varchar(15),
				 quantiy int,
				 price_per_unit int,
				 cogs float,
				 total_sale int
);
select * from r1;

--data cleaning
select * from r1 where transactions_id is null or sale_date is null or
sale_time is null or customer_id is null or gender is null or 
age is null or category is null or quantiy is null or price_per_unit is null or
cogs is null or total_sale is null; 

delete from r1 where transactions_id is null or 
                     sale_date is null or
                     sale_time is null or 
                     customer_id is null or
                     gender is null or 
                     age is null or
                     category is null or
                     quantiy is null or 
                     price_per_unit is null or
                     cogs is null or
                     total_sale is null;

--KPI's
select count(*) as number_of_transactions from r1;

select sum(total_sale) as total_no_of_sales from r1;

select sum(quantiy) as total_no_of_quantiy from r1;

select round(sum(total_sale-cogs)) as profit from r1;

--sales according to the category
select sum(total_sale) as total_sale, category from r1 group by category;

--sales according to the gender
select sum(total_sale) as total_sale,gender from r1 group by gender;

--sales according to the age
select case 
when age between 10 and 30 then 'teenage'
when age between 31 and 40 then ' Adult'
else 'Senior'
end as age_group,
sum(total_sale) as total_sale from r1
 group by age_group order by age_group;

 --monthly sale trend
 select sum(total_sale) as total_sale,extract (month from sale_date) as months from
 r1 group by months order by months; 

 --yearly sales trend
 select extract(year from sale_date)as years,sum(total_sale) as total_sales from r1 group by years;

 --monthly sales growth
 with monthly_sales as (
 select sum(total_sale) as total_sale,extract (month from sale_date) as months
 from r1 group by months order by months
 )
 select months, total_sale,lag(total_sale)over(order by months) as prev_sales,
 round((total_sale-lag(total_sale) over(order by months))*100.0/lag(total_sale) over(order by months)) 
 as growth_percent from monthly_sales;

 --yearly sales growth
 with yearly_sales as 
 (
 select extract(year from sale_date)as years,sum(total_sale) as total_sales
 from r1 group by years
 )
 select years,total_sales,lag(total_sales)over(order by years) as prev_sales,
 round((total_sales-lag(total_sales) over(order by years))*100.0/lag(total_sales) over(order by years)) 
 as growth_percent from yearly_sales;

 --quantity in each category
 select sum(quantiy),category from r1 group by category;

 --quantity in each gender
 select sum(quantiy),gender from r1 group by gender;

 --quantity sold by age
 select case 
when age between 10 and 30 then 'teenage'
when age between 31 and 40 then ' Adult'
else 'Senior'
end as age_group,
sum(quantiy) as total_quantity from r1
 group by age_group order by age_group;

--overall gross margin
select sum(total_sale-cogs) as gross_profit,sum(total_sale) as total_revenue
,round((sum(total_sale-cogs)/sum(total_sale))*100.0 )as gross_percent from r1 ;

--gross margin by each category
select category,
sum(total_sale-cogs) as gross_profit,
sum(total_sale) as total_revenue,
round((sum(total_sale-cogs)/sum(total_sale))*100.0 )as gross_percent from r1  group by category;