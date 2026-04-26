CREATE DEFINER=`root`@`localhost` PROCEDURE `get_forecats_accuracy`(
	in_fiscal_year int
    )
BEGIN
			with groupping_customer as (
	select customer_code, 
		sum(forecast_quantity - sold_quantity) as net_error,
		sum((forecast_quantity - sold_quantity))*100 / sum(forecast_quantity) as net_error_pct,
		sum(abs(forecast_quantity - sold_quantity)) as abs_error,
		sum(abs(forecast_quantity - sold_quantity))*100 / sum(forecast_quantity) as abs_error_pct
	from fact_actual_estimates
	where fiscal_year = in_fiscal_year
	group by customer_code
	)
	##turning negative values to 0 
	select dm.customer, g.*, if (abs_error_pct > 100 , 0 ,100 - abs_error_pct) as forecast_accuracy
	 from groupping_customer g
	 join dim_customer dm using (customer_code)
	 order by forecast_accuracy asc;
END