# Exploratory Analysis using SQL: An Analyisis of The Data Engineering Job Market

![Project 1](../Images/Data_Modeling_Image.jpg)

This SQL project analyses the Data Engineer job market in the UK. Through this project, I demonstrate my ability to apply logical thinking and develop production-ready SQL queries that help answer business questions and support data-driven decision-making.

## Executive Summary
-**Project scope** The project consists of 3 queries built to analyse the data engineer job market.
-**Data modeling** The final data model was built with multi-table joins across a fact and dimensions table,suitable for analysis.
-**Analytics applied** Aggregations,filtering,ordering/sorting for to specific context such as country,job demand and salary specifications.

For quick perusal of the project,review below:
1. [Top 10 Demanded Skills Query](01_top_demanded_skills.sql) --job demand analysis built with multi-table joins
2. [Top 20 Paying Skills Query](02_top_paying_skills.sql)     --demanded skills in relation to salary analyisis (contains aggregations)
3. [Optimal Skills Query](03_optimal_skills.sql)              --combined analysis of job demand and salary using an optimal score (multiplier column)

## Problem Statement
The project aims to answer three main questions:
1.What are the top 10  demanded skills for full time data engineers in UK?
2.What are the highest paying skills for full time data engineers in UK?
3.What are the most optimal skills for full time data engineers in UK?
The objective is to help job seekers know which skills to focus on and also create career visibility in terms of data engineering.

The project analysis is done on a datawarehouse built with a star schema design.See the image below for the structure of the warehouse:
![Data Warehouse](../Images/1__Data_Warehouse.png)
**Fact Table** `job_postings_fact` - Main table with 'events' being the job postings and their details(job titles,salaries,locations,dates etc)
**Dimension Tables**
- `skills_dim` - this table has the skill list,skill names and types.
- `company_dim` - Company data of the job postings
- **Bridge Table:** `skills_job_dim` - This table links the skills in the 'skills_dim' to the job postings table.

## Tools Used

- **Language**: SQL
- **Query Engine**: DuckDB ,OLAP-style queries
- **Code Development**: VS Code (SQL Editing) & Terminal (DuckDB CLI)
- **Version Control**: Git/GitHub

## Analysis Overview

## Query Structure
For quick perusal of the project,review below:
1. [Top 10 Demanded Skills Query](01_top_demanded_skills.sql) -- Identitifies top 10 skills in demand for data engineer roles in UK.
2. [Top 20 Paying Skills Query](02_top_paying_skills.sql)     -- Identifies the top 20 skills with the highest salary and a specific demand threshold.
3. [Optimal Skills Query](03_optimal_skills.sql)              --Calculates an optimal score of job demand and salary to highlight the most rewarding skills.

## Key Insights
-Languages: SQL followed by Python are the most demanded skills for full-time data engineers in the UK,with 19200 and 18365 job postings respectively.
-Databases: PostgreSQL, DynamoDB, and MySQL are the highest paying skills for full-time data engineers in the UK, with a median salary of £171,500.
-High salary does not always correlate with job demand.
-Across all skills,Python and SQL still appears to be the most optimal,balancing skill and job demand.These are followed by Snowflake and Scala.

## SQL Skills Applied
come back to this (5h26 minutes into the video)

To insert code neatly:

```sql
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
