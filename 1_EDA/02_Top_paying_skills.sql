 


/*
select 
    *
FROM job_postings_fact
LIMIT 30;
*/

SELECT
    sd.skills,
    MEDIAN(jpf.salary_year_avg) AS med_sal,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    on jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    on sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
AND 
    jpf.job_work_from_home = true  
GROUP BY 
    sd.skills
HAVING
    demand_count > 100
ORDER BY 
    med_sal desc
LIMIT 10;


/*

┌───────────┬──────────┬──────────────┐
│  skills   │ med_sal  │ demand_count │
│  varchar  │  double  │    int64     │
├───────────┼──────────┼──────────────┤
│ rust      │ 210000.0 │          232 │
│ terraform │ 184000.0 │         3248 │
│ golang    │ 184000.0 │          912 │
│ spring    │ 175500.0 │          364 │
│ neo4j     │ 170000.0 │          277 │
│ gdpr      │ 169615.5 │          582 │
│ zoom      │ 168437.5 │          127 │
│ graphql   │ 167500.0 │          445 │
│ mongo     │ 162250.0 │          265 │
│ fastapi   │ 157500.0 │          204 │
└───────────┴──────────┴──────────────┘



select 
    job_title_short
FROM job_postings_fact
LIMIT 10;

*/

