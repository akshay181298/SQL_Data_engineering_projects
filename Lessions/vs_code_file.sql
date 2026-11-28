select
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
FROM
    job_postings_fact
LIMIT 10;


select * from information_schema.COLUMNs
WHERE table_catalog = 'data_jobs';

SHOW DATABASEs;