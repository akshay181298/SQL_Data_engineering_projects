
SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),1) AS med_sal,
    --COUNT(jpf.*) AS demand_count,
    COUNT(jpf.*) AS correct_dem,
    ROUND(LN(COUNT(jpf.*)),1) AS natural_log,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000, 2 ) AS optimal_score
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
    AND jpf.job_work_from_home = true  
GROUP BY 
    sd.skills1
HAVING
    count(jpf.*) > 100
ORDER BY 
    natural_log desc
LIMIT 10;

/*

┌────────────┬──────────┬─────────────┬─────────────┬───────────────┐
│   skills   │ med_sal  │ correct_dem │ natural_log │ optimal_score │
│  varchar   │  double  │    int64    │   double    │    double     │
├────────────┼──────────┼─────────────┼─────────────┼───────────────┤
│ sql        │ 130000.0 │        1128 │         7.0 │          0.91 │
│ python     │ 135000.0 │        1133 │         7.0 │          0.95 │
│ aws        │ 137320.3 │         783 │         6.7 │          0.91 │
│ azure      │ 128000.0 │         475 │         6.2 │          0.79 │
│ spark      │ 140000.0 │         503 │         6.2 │          0.87 │
│ snowflake  │ 135500.0 │         438 │         6.1 │          0.82 │
│ airflow    │ 150000.0 │         386 │         6.0 │          0.89 │
│ java       │ 135000.0 │         303 │         5.7 │          0.77 │
│ kafka      │ 145000.0 │         292 │         5.7 │          0.82 │
│ databricks │ 132750.0 │         266 │         5.6 │          0.74 │
└────────────┴──────────┴─────────────┴─────────────┴───────────────┘
  10 rows                                                 5 columns

*/

