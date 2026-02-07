with returns as(
    select sales_id, product_sk,
    store_sk,
    refund_amount
    from {{ref('bronze_returns')}}
),
product as (
    select product_sk,
    category
    from {{ref('bronze_product')}}
),
store as(
    select store_sk, store_name, city
    from {{ref('bronze_store')}}
),
joined_query as(
select 
returns.sales_id, 
store.store_sk, store.store_name, 
product.product_sk, product.category, returns.refund_amount
from returns 
join product on returns.product_sk = product.product_sk
join store on returns. store_sk = store.store_sk
)
select category, 
store_name,
sum(refund_amount) as total_refund
from joined_query
group by store_name, category
order by category, store_name, total_refund desc