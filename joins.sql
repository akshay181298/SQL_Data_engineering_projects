SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
FROM
    job_postings_fact as jpf
LEFT JOIN company_dim as cd
    on jpf.company_id = cd.company_id
limit 10;

select * 
from skills_dim
limit 10;

select 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
from
    job_postings_fact as jpf
left JOIN skills_job_dim as sjd
    on jpf.job_id = sjd.job_id
left JOIN skills_dim as sd
    on sjd.skill_id = sd.skill_id
limit 10;

EXPLAIN ANALYZE
SELECT
    cd.name as company_name,
    count(jpf.*) as posting_count
from job_postings_fact as jpf
left JOIN company_dim as cd
    on jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
having COUNT(jpf.job_id) > 3000
ORDER BY count(jpf.*) DESC
LIMIT 10;