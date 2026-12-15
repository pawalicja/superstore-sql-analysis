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

	
	
	