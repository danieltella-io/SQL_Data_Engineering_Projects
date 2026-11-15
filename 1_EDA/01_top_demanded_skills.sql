/* Question: what is the most demand skills for data engineering
-identify the top 10 in-demand skills data engineering
-focus on remote job postings 
-why? retrives the top 10 skills with the highest demand in remote job ,
 providing insights into most valuable skills for data engineerind seeking
*/

SELECT 
  sd.skills,
  COUNT(jpf.*) AS demand_count
FROM 
  job_postings_fact AS jpf 
INNER JOIN 
  skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
INNER JOIN 
  skills_dim AS sd 
ON sjd.skill_id = sd.skill_id 
WHERE jpf.job_title_short = 'Data Engineer'
AND jpf.job_work_from_home =TRUE
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*

Here is the breakdown of your SQL query and the key takeaways from the resulting remote 
Data Engineer job posting data.

Query Breakdown
 SELECT sd.skills, COUNT(jpf.*) AS demand_count: Retrieves each skill name and counts the
 total number of remote job postings associated with it.

 FROM job_postings_fact AS jpf: Pulls from the main job postings table containing 
 metadata like job titles and remote status.

 INNER JOIN skills_job_dim & skills_dim: Links job postings to their corresponding 
 skills via junction and dimension tables.

 WHERE jpf.job_title_short = 'Data Engineer' AND jpf.job_work_from_home = TRUE: 
 Filters specifically for remote Data Engineer roles.

 GROUP BY sd.skills ORDER BY demand_count DESC LIMIT 10: Aggregates the counts by skill,
  sorts them from highest to lowest demand, and returns the top 10



  Key Takeaways
The Core Foundations (SQL & Python):
SQL (29,221) and Python (28,776) form an undisputed tier of their own, appearing in
 nearly identical numbers at the top. Mastery of both is non-negotiable for remote data engineering roles.

 Cloud Dominance (AWS, Azure, GCP):
Cloud platforms are essential infrastructure for remote teams. AWS leads significantly (17,823), followed
 by Microsoft Azure (14,143) and Google Cloud Platform (GCP) (6,446). Combined, cloud computing skills make
  up a massive share of the requirements.

  Big Data & Processing (Spark):
Apache Spark (12,799) is the primary standard for distributed data processing, bridging the gap between core 
programming and large-scale data pipelines.

Orchestration & Modern Data Stack:
Apache Airflow (9,996) dominates workflow orchestration.
Cloud data warehouses and analytics platforms like Snowflake (8,639) and Databricks (8,183) show robust, 
steady demand for modern lakehouse architectures.

Secondary Languages:
While Python is king, Java (7,267) remains a valuable asset, likely driven by enterprise-level big data 
frameworks and backend data services.


┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/

