	
    select  * 
    from city ;
     select  * 
    from products ; 
   
     select  * 
    from sales ;
    select *
    from customer ;
    select city_name,
   round((population * 0.25 )/1000000 , 2) as coffe_customers_in_millions ,
    city_rank from city 
    order by 2 desc ;
    
    select sum(total) , 
    extract(quarter from sale_date) as qtr
    from sales 
    where extract(year from sale_date)= 2023
    and extract(quarter from sale_date) = 4 
    group by  qtr ;
    
    
    select  ci.city_name ,
    sum(total) as total_revenue
    from sales s
    join customer  c 
    on c.customer_id = s.customer_id
    join city as ci
    on ci.city_id = c.city_id
   where extract(year from s.sale_date ) = 2023
    and extract( quarter from s.sale_date ) =  4 
  group by  ci.city_name 
  order by total_revenue desc ;
    
    
    
    
    select product_name , 
    count(sale_id) as total_orders 
    from products as p 
    left join sales as s 
    on p.product_id = s.product_id 
    group by product_name
    order by 2 desc ;  
    
select  ci.city_name ,
    sum(s.total) as total_revenue ,
    count(distinct s.customer_id) as tptal_cx ,
    sum(total_revenue)::numeric/tptal_cx,2) as avg_sale_pr_cx
    from sales s
    join customer  c 
    on c.customer_id = s.customer_id
    join city as ci
    on ci.city_id = c.city_id
    on c.customer_id = s.customer_id
   group by  ci.city_name 
  order by total_revenue desc ;
  
  
  
select city_name , 
round((population * 0.25 )/1000000 , 2 ) 
from city as ci ;

select ci.city_name,
count(distinct c.customer_id) as unique_cus 
from sales as s 
join  customer as c
on c.customer_id = s.customer_id
join city as ci 
on c.city_id = c.city_id
group by ci.city_name  ;

select ci.city_name ,
p.product_name , count(sale_id) as total_sales ,
dense_rank() over(partition by ci.city_name order by s.sale_id desc )  as ranking
from sales as s 
join products as p 
on s.product_id = p.product_id
join city as ci 
on ci.city_id = ci.city_id
group by 1 , 2 ;

/* 
 ---- recomendatons 
 city 1 : pune 
   1: avg rent per cx is very less ,
   2. highest total_revenue 
   3 avg_sale per cx is also high
delhi have 7.7 million consumers 





  
    
    
    
    
    
    
    