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
	order by total_sales desc
	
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
