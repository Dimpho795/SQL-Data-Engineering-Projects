--Question: What are the top 10  demanded skills for full time data engineers in UK?
--Focus on hybrid job postings in UK.
--Retrieve top 10 skills based on the number of job postings that require them.

SELECT sd.skills,
    COUNT(jpf.job_id) AS demand_count
 FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
 ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_country Like '%United Kingdom%'
AND jpf.job_schedule_type LIKE '%Full%'
AND jpf.job_title_short LIKE '%Data Engineer%'
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*Results:
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        19200 │
│ python     │        18365 │
│ azure      │        13796 │
│ aws        │        11026 │
│ databricks │         5997 │
│ spark      │         5931 │
│ gcp        │         4633 │
│ snowflake  │         4415 │
│ power bi   │         4092 │
│ java       │         3689 │
└────────────┴──────────────┘
Key Insights:
1. SQL and Python are the most demanded skills for full-time data engineers in the UK, with SQL leading the demand.
2. Cloud platforms like Azure and AWS, are also highly sought after with Azure leading the demand among cloud skills in UK.
*/

