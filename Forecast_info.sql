select *, 
	(forecast_quantity - sold_quantity) as net_error,
	(forecast_quantity - sold_quantity)*100 / forecast_quantity as net_error_pct,
	abs(forecast_quantity - sold_quantity) as abs_error,
	abs(forecast_quantity - sold_quantity)*100 / forecast_quantity as abs_error_pct
from fact_actual_estimates limit 20;

### groupping by customer_code
with groupping_customer as (
select customer_code, 
	sum(forecast_quantity - sold_quantity) as net_error,
	sum((forecast_quantity - sold_quantity))*100 / sum(forecast_quantity) as net_error_pct,
	sum(abs(forecast_quantity - sold_quantity)) as abs_error,
	sum(abs(forecast_quantity - sold_quantity))*100 / sum(forecast_quantity) as abs_error_pct
from fact_actual_estimates
where fiscal_year = 2021
group by customer_code
)
##turning negative values to 0 
select dm.customer, g.*, if (abs_error_pct > 100 , 0 ,100 - abs_error_pct) as forecast_accuracy
 from groupping_customer g
 join dim_customer dm using (customer_code)
 order by forecast_accuracy asc

