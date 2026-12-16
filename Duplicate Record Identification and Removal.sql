with duplicate_record as (
    select *,
    row_number() over(partition by email,phone order by updated_at desc) as is_duplicate
from
    customers
    )

SELECT 
    customer_id,
    email,
    name,
    phone,
    updated_at,
    CASE 
        WHEN email IS NULL THEN 0
        WHEN is_duplicate = 1 THEN 0
        WHEN is_duplicate > 1 THEN 1
        ELSE is_duplicate
    END AS is_duplicate
FROM duplicate_record
order by customer_id;
