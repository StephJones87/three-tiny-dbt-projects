select
    customer_id,
    name,
    signup_date
from {{ ref('raw_customers') }}
