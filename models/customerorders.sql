with customers as (
   select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

final as (
    select 
        o.order_id,         
        o.order_date,
        o.amount,
        c.customer_id,
        c.first_name,
        c.last_name
    from customers c  
    inner join orders o on o.customer_id = c.customer_id
)

select * from final

