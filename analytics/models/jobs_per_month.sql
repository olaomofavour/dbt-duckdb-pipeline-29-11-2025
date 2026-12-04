select 
    date_trunc('month', search_date) as month,
    search_term AS role,
    count(*) as posting
from {{ ref ('Job_postings') }}
Group by month, role
order by month, role