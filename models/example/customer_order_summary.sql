with customers as (

    select *
    from {{ ref('my_first_dbt_model') }}

),

orders as (

    select *
    from {{ ref('my_second_dbt_model') }}

),

customer_order_summary as (

    select
        customers.customer_id,
        customers.customer_name,
        customers.customer_type,
        count(orders.order_id) as total_orders,
        sum(orders.amount) as lifetime_value
    from customers
    left join orders
        on customers.customer_id = orders.customer_id
    group by 1, 2, 3

)

select *
from customer_order_summary
