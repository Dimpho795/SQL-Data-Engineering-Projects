/*Question: What are the most optimal skills for full time data engineers in UK?
-Create a ranking column that combines both demand and salary to identify the most favourable skills.
-This analysis aims to help job seekers strike a balance between market demand deman and salary potential when making career decisions.*/

--NB: Not all job postings have salary information,will focus on those that do have salary information.

SELECT sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),0)AS median_salary,
    COUNT(jpf.salary_year_avg) AS demand_count,--only count job postings with salary information to avoid skewed results.
    ROUND((MEDIAN(jpf.salary_year_avg) * ROUND(LN(COUNT(jpf.job_id)),0))/100000,1) AS optimal_demand_salary_score,--This is to normalize the demand count outliers.
    ROUND(LN(COUNT(jpf.salary_year_avg)),1) AS log_demand_count 
--The natural logarithm is used to reduce the impact of extreme values and provide a more balanced view of demand across different skills.

FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
 ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_country Like '%United Kingdom%'
AND jpf.job_schedule_type LIKE '%Full%'
AND jpf.job_title_short LIKE '%Data Engineer%'
AND jpf.salary_year_avg IS NOT NULL
GROUP BY sd.skills
HAVING COUNT(jpf.job_id) > 10
ORDER BY optimal_demand_salary_score DESC
LIMIT 15;

/*Results:
┌────────────┬───────────────┬──────────────┬─────────────────────────────┬──────────────────┐
│   skills   │ median_salary │ demand_count │ optimal_demand_salary_score │ log_demand_count │
│  varchar   │    double     │    int64     │           double            │      double      │
├────────────┼───────────────┼──────────────┼─────────────────────────────┼──────────────────┤
│ python     │      144250.0 │           96 │                         7.2 │              4.6 │
│ sql        │      135000.0 │           91 │                         6.8 │              4.5 │
│ snowflake  │      155500.0 │           37 │                         6.2 │              3.6 │
│ scala      │      147500.0 │           37 │                         5.9 │              3.6 │
│ java       │      147500.0 │           43 │                         5.9 │              3.8 │
│ nosql      │      147500.0 │           35 │                         5.9 │              3.6 │
│ airflow    │      147500.0 │           37 │                         5.9 │              3.6 │
│ aws        │      147500.0 │           80 │                         5.9 │              4.4 │
│ azure      │      147500.0 │           56 │                         5.9 │              4.0 │
│ spark      │      135000.0 │           48 │                         5.4 │              3.9 │
│ mysql      │      171500.0 │           20 │                         5.1 │              3.0 │
│ dynamodb   │      171500.0 │           19 │                         5.1 │              2.9 │
│ neo4j      │      171500.0 │           16 │                         5.1 │              2.8 │
│ cassandra  │      171500.0 │           19 │                         5.1 │              2.9 │
│ postgresql │      171500.0 │           18 │                         5.1 │              2.9 │
└────────────┴───────────────┴──────────────┴─────────────────────────────┴──────────────────┘
Key Insights:
1. Python and SQL are the most optimal skills for full-time data engineers in the UK.
2.Snowflake, Scala, and Java are also highly optimal skills,meeting the midpoint between demand and salary.
