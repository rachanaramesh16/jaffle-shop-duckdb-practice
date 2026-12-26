with customers as (

    select * from {{ ref('customers') }}

),

orders as
(

    select * from {{ ref('orders') }}

),

cust_orders as (

    select
        c.customer_id,
        c.first_name,
        c.last_name,
        count(orders.order_id) as number_of_orders       

    from customers c

    left join orders on
         c.customer_id = orders.customer_id
    group by c.customer_id, c.first_name, c.last_name

)
select * from cust_orders