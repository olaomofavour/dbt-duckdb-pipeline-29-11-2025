select 
    job_location AS location,
    count(*) AS posting
from {{ ref ('Job_postings') }}
Group by location
order by posting desc
limit 10