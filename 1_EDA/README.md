# heading 1

## heading 2

### heading 3

Normal text

**Bold TEXT**

_Italics TEXT_

`this is code`

- bullet 1
- bullet 2

1. number 1

[Google link](http://google.com)

<img src="../1_EDA/images/1_1_Project1_EDA%20(1).png" alt="drawing" width="300"/>

```sql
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
    sd.skills
HAVING
    count(jpf.*) > 100
ORDER BY
    natural_log desc
LIMIT 10;
```
