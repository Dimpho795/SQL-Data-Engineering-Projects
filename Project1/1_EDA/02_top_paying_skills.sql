/*Question: What are the highest paying skills for full time data engineers in UK?
-Focus on full-time job postings in UK with specific salary ranges.
-Showcase frequency to identify both salary skill and skill demand(How often these skills are requested and what is their median salary).
-Used median as a measure of central tendency to avoid skewness due to extreme values in salary data.*/

SELECT sd.skills,
    COUNT(jpf.job_id) AS demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg),0)AS median_salary
 FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
 ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_country Like '%United Kingdom%'
AND jpf.job_schedule_type LIKE '%Full%'
AND jpf.job_title_short LIKE '%Data Engineer%'
GROUP BY sd.skills
HAVING COUNT(jpf.job_id) > 500
ORDER BY median_salary DESC
LIMIT 20;

/*Results:
┌────────────┬──────────────┬───────────────┐
│   skills   │ demand_count │ median_salary │
│  varchar   │    int64     │    double     │
├────────────┼──────────────┼───────────────┤
│ postgresql │         1406 │      171500.0 │
│ dynamodb   │          506 │      171500.0 │
│ mysql      │         1145 │      171500.0 │
│ bigquery   │         1980 │      168250.0 │
│ sas        │          712 │      162500.0 │
│ jenkins    │          791 │      159560.0 │
│ databricks │         5997 │      155500.0 │
│ snowflake  │         4415 │      155500.0 │
│ java       │         3689 │      147500.0 │
│ aws        │        11026 │      147500.0 │
│ git        │         2060 │      147500.0 │
│ tableau    │         2121 │      147500.0 │
│ scala      │         2856 │      147500.0 │
│ terraform  │         2387 │      147500.0 │
│ jira       │          789 │      147500.0 │
│ looker     │          942 │      147500.0 │
│ azure      │        13796 │      147500.0 │
│ nosql      │         2173 │      147500.0 │
│ powershell │          621 │      147500.0 │
│ airflow    │         3412 │      147500.0 │
└────────────┴──────────────┴───────────────┘

Key Insights:
1. PostgreSQL, DynamoDB, and MySQL are the highest paying skills for full-time data engineers in the UK, with a median salary of £171,500.
2.Highest demand does not always correlate with the highest pay. For example, AWS and Azure are highly demanded skills but
 have a lower median salary of £147,500.*/

 
