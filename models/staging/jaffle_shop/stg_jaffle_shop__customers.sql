select
    id as customer_id,
    SPLIT(name, ' ')[OFFSET(0)] AS first_name,
    SPLIT(name, ' ')[OFFSET(1)] AS last_name
from test-proj-489516.jaffle_shop.customers