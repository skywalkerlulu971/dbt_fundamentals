

with orders as (

    select
        order_id,
        customer_id,
        order_date
    from {{ ref('stg_jaffle_shop__orders') }}

),

payments as (

    select
        cast(order_id  as string) as order_id,
        payment_method,
        amount
    from {{ ref('stg_stripe__payments') }}
  

),

order_payments as (

    select
        order_id,
        sum(amount)                                         as total_amount,
        sum(case when payment_method = 'bank_transfer'
            then amount else 0 end)                        as bank_transfer_amount,
        sum(case when payment_method = 'credit_card'
            then amount else 0 end)                        as credit_card_amount,
        sum(case when payment_method = 'gift_card'
            then amount else 0 end)                        as gift_card_amount
    from payments
    group by order_id

),

final as (

    select
        o.order_id,
        o.customer_id,
       
        o.order_date,
        coalesce(op.total_amount, 0)                       as amount,
        coalesce(op.bank_transfer_amount, 0)               as bank_transfer_amount,
        coalesce(op.credit_card_amount, 0)                 as credit_card_amount,
        coalesce(op.gift_card_amount, 0)                   as gift_card_amount

    from orders as o
    left join order_payments as op
        on o.order_id = op.order_id

)

select * from final