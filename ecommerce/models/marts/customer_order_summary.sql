select
    c.customer_id,
    c.name,
    count(o.order_id) as total_orders,
    sum(case when o.status = 'completed' then o.amount else 0 end)
    as total_revenue
    from {{ ref('stg_customers') }} c
    left join {{ ref('stg_orders') }} o 
    on c.customer_id = o.customer_id
    group by 1, 2