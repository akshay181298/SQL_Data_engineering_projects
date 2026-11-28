select DISTINCT
    job_title_short
FROM job_postings_fact
where job_country = 'India';
