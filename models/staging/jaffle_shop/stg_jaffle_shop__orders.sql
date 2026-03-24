 select
        id as order_id,
        customer as customer_id,
         ordered_at as order_date
        --,
       -- status

    from {{ref('jaffle_shop', 'orders')}}