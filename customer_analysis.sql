use customer_retention;

with customer_metrics as (
    select
        c.customer_id,
        c.customer_name,
        c.city,
        count(
            case
                when o.status = 'Completed' then o.order_id
            end
        ) as total_completed_orders,
        coalesce(
            sum(
                case
                    when o.status = 'Completed' then o.amount
                    else 0
                end
            ), 0
        ) as total_completed_revenue,
        count(
            distinct
            case
                when o.status = 'Completed'
                then date_format(o.order_date, '%Y-%m')
            end
        ) as active_months,
        coalesce(
            avg(
                case
                    when o.status = 'Completed' then o.amount
                end
            ), 0
        ) as average_order_value from customers c
        left join orders o
        on c.customer_id = o.customer_id
        group by
            c.customer_id,
            c.customer_name,
            c.city
        ),

customer_segments as (
    select
        *,
        case
            when total_completed_orders = 0
                then 'No Purchase'

            when total_completed_revenue >= 4000
                then 'High Value'

            when total_completed_revenue >= 2000
                then 'Medium Value'

            else 'Low Value'
        end as customer_segment from customer_metrics
)

select
    customer_id,
    customer_name,
    city,
    total_completed_orders,
    total_completed_revenue,
    active_months,
    round(average_order_value, 2) as average_order_value,
    customer_segment,
    dense_rank() over (
        partition by city
        order by total_completed_revenue desc
    ) as revenue_rank from customer_segments 
    order by city, revenue_rank;