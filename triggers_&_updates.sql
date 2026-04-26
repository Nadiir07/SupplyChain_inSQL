SELECT * FROM gdb0041.fact_actual_estimates limit 20;
update fact_actual_estimates
set sold_quantity = 0 where sold_quantity is null;

update fact_actual_estimates
set forecast_quantity = 0 where forecast_quantity is null;

##triggers test 


insert into fact_sales_monthly 
	(date, customer_code, product_code, sold_quantity)
    values ("2017-07-12", 345222, "Amazon tip", 5);
select* from fact_sales_monthly where customer_code = 345222;
#checking in fact_actual_Estimates table
select* from fact_actual_estimates where customer_code = 345222;

#triger test for forecast_monthly 

insert into fact_forecast_monthly 
	(date, customer_code, product_code, forecast_quantity)
    values ("2017-07-12", 345222, "Amazon tip", 15);
    
select* from fact_forecast_monthly where customer_code = 345222;





    