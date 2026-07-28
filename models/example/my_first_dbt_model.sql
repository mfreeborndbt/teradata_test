{{ config(materialized='table') }}

with numbered_days as (

    select
        row_number() over (order by calendar_date) as row_num
    from sys_calendar.calendar
    qualify row_num <= 3

),

fake_customers as (

    select
        row_num as customer_id,
        case row_num
            when 1 then 'Alice'
            when 2 then 'Bob'
            when 3 then 'Charlie'
        end as customer_name,
        case row_num
            when 1 then 'enterprise'
            when 2 then 'smb'
            when 3 then 'consumer'
        end as customer_type
    from numbered_days

)

select *
from fake_customers
