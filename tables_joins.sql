create table fact_actual_estimates
(
select s.date,
s.fiscal_year as fiscal_year,
s.product_code as product_code,
s.customer_code as customer_code,
s.sold_quantity as sold_quantity,
f.forecast_quantity as forecast_quantity
from fact_sales_monthly s
left join fact_forecast_monthly f
using (date, product_code, customer_code)

union

select f.date,
f.fiscal_year as fiscal_year,
f.product_code as product_code,
f.customer_code as customer_code,
s.sold_quantity as sold_quantity,
f.forecast_quantity as forecast_quantity
from fact_forecast_monthly f
left join fact_sales_monthly s
using (date, product_code, customer_code)
)
