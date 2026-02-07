with sales as(
    select sales_id,
    product_sk,
    customer_sk,
    {{multiply('unit_price','quantity')}} as total_sales,
    gross_amount
    from {{ref('bronze_sales')}}
),
product as(
    select product_sk,
    category
    from {{ref('bronze_product')}}
),
customer as(
    select customer_sk,
    gender
    from {{ref('bronze_customer')}}
),
joined_query as (
select sales.sales_id,
sales.total_sales,
sales.gross_amount,
product.product_sk,
product.category,
customer.customer_sk,
customer.gender
from sales 
join product on sales.product_sk = product.product_sk
join customer on sales.customer_sk = sales.customer_sk
)
select category, gender,
sum(total_sales) as total
from joined_query
group by category, gender
order by category, sum(total_sales) desc
