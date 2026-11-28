select DISTINCT
    job_postings_shot
FROM job_postings_fact
where job_country = 'India';
