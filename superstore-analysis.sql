select 
	"Category",
	round(sum("Sales")::numeric, 2) as total_sales,
	round(sum("Profit")::numeric, 2) as total_profit
from superstore s
group by "Category" 
order by total_sales desc;

select 
	"Sub-Category",
	round(sum("Sales")::numeric, 2) as total_sales,
	round(sum("Profit")::numeric, 2) as total_profit
	from superstore s
	group by "Sub-Category" 
	order by total_sales desc;

select
	"Sub-Category",
	sum("Quantity") as quantity_sales,
	round(sum("Sales")::numeric, 2) as total_sales,
	round(sum("Profit")::numeric, 2) as total_profit,
	round((sum("Profit")/sum("Sales")*100)::numeric, 2) as profit_margin_pct,
	round((avg("Discount")*100)::numeric, 2) as avg_discount_pct
	from superstore s 
	group by "Sub-Category" 
	order by total_profit asc;

with subcat_summary as (
	select "Sub-Category",
	round(sum("Sales")::numeric, 2) as total_sales,
	round(sum("Profit")::numeric, 2) as total_profit
	from superstore s 
	group by "Sub-Category"
)
select 
	"Sub-Category",
	total_sales,
	total_profit,
	RANK() OVER (order by total_profit desc) as profit_rank
	from subcat_summary
	order by profit_rank asc;

with subcat_sales as (
	select "Sub-Category",
	sum("Sales") as total_sales
	from superstore s
	group by "Sub-Category"
)
select
	"Sub-Category",
	total_sales,
	Sum(total_sales) over(order by total_sales desc) as running_sales
	from subcat_sales 
	order by running_sales asc;

with yearly_sales as (
select 
	EXTRACT(year from TO_DATE("Order Date", 'DD-MM-YYYY')) as order_year,
	SUM("Sales") as total_sales
	from superstore s 
	group by order_year
	order by order_year
)
select
	order_year,
	total_sales,
	LAG(total_sales) over (order by order_year) as prev_year_sales,
	total_sales-LAG(total_sales) over (order by order_year) as yoy_diff,
	round((((total_sales-lag(total_sales) over (order by order_year))/lag(total_sales) over (order by order_year))*100)::numeric,2) as yoy_growth_pct
	from yearly_sales
	
with category_summary as (
select
	"Sub-Category",
	SUM("Sales") as total_sales,
	SUM("Profit") as total_profit
	from superstore s
	group by "Sub-Category"
)
select
	"Sub-Category",
	Round(total_sales::numeric,2) as total_sales,
	Round(total_profit::numeric,2) as total_profit,
	Rank() over (order by total_sales desc) as sales_rank,
	rank() over (order by total_profit desc) as profit_rank
	from category_summary
	order by profit_rank asc
	
with subcat_stats as (
select "Sub-Category",
	round(sum("Sales")::numeric, 2) as total_sales,
	round(sum("Profit")::numeric,2) as total_profit,
	round(((sum("Profit") / nullif(sum("Sales"),0))*100)::numeric,2) as profit_margin_pct,
	round((avg("Discount")*100)::numeric,2) as avg_pct_discount
	from superstore s
	group by "Sub-Category"
)
select
	"Sub-Category",
	total_sales,
	total_profit,
	profit_margin_pct,
	avg_pct_discount
	from subcat_stats
	order by profit_margin_pct asc;

CREATE TABLE category_targets (
    "Category" VARCHAR(50) PRIMARY KEY,
    target_margin_pct NUMERIC(5,2)
);

INSERT INTO category_targets ("Category", target_margin_pct)
VALUES
    ('Furniture', 10.00),
    ('Office Supplies', 15.00),
    ('Technology', 20.00);
	
select * 
from category_targets;

select 
	s."Category",
	sum(s."Sales") as total_sales,
	sum(s."Profit") as total_profit,
	sum(s."Profit")/nullif(sum(s."Sales"),0)*100 as actual_margin_pct,
	ct.target_margin_pct,
	(sum(s."Profit")/nullif(sum(s."Sales"),0)*100)-ct.target_margin_pct as margin_diff_pct
	from superstore s
	join category_targets ct on s."Category" =ct."Category"
	group by s."Category", ct.target_margin_pct
	order by margin_diff_pct asc;

	
	
	