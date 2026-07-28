{{ config(materialized='table') }}

with numbered_days as (

    select
        row_number() over (order by calendar_date) as row_num
    from sys_calendar.calendar
    qualify row_num <= 5

),

fake_orders as (

    select
        row_num as order_id,
        case row_num
            when 1 then 1
            when 2 then 1
            when 3 then 2
            when 4 then 3
            when 5 then 3
        end as customer_id,
        case row_num
            when 1 then 'new'
            when 2 then 'shipped'
            when 3 then 'shipped'
            when 4 then 'new'
            when 5 then 'cancelled'
        end as status,
        case row_num
            when 1 then cast(100.00 as decimal(10,2))
            when 2 then cast(150.00 as decimal(10,2))
            when 3 then cast(200.00 as decimal(10,2))
            when 4 then cast(80.00 as decimal(10,2))
            when 5 then cast(60.00 as decimal(10,2))
        end as amount
    from numbered_days

)

select *
from fake_orders
