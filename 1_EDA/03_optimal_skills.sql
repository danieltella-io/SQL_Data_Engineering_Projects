/* 
Question: What are the most optimal skills for data engineers-balancing both demand and salary?
• Create a ranking column that combines demand count and median salary to identify the most valuable skills.
• Focus only on remote Data Engineer positions with specified annual salaries.
• Why?  This approach highlights skills that balance market demand and financial reward.
It weights core skills appropriately, rather than letting rare, outlier skills distort the result
*/

SELECT
  sd.skills,
  ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary,
  COUNT(jpf.*) AS demand_count,
  ROUND(LN(COUNT(jpf.*)),1) AS ln_demand_count,
  ROUND(MEDIAN(jpf.salary_year_avg)*LN(COUNT(jpf.*))/1_000_000,1) AS optimal_demand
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
AND jpf.salary_year_avg IS NOT NULL
GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100
ORDER BY optimal_demand DESC
LIMIT 25;


/*
Here is the breakdown of your SQL query and the key takeaways from the resulting optimal
 remote Data Engineer skills data.

Query Breakdown

-- SELECT ... ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary: Calculates the median yearly
salary for remote job postings where salary data is explicitly provided.

-- COUNT(jpf.*) AS demand_count, ROUND(LN(COUNT(jpf.*)),1) AS ln_demand_count: Counts the frequency
of each skill and applies a natural logarithm (LN) to scale down high-volume outliers smoothly. 
This prevents massive job counts from completely overshadowing higher salary values.

-- ROUND(MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)) / 1_000_000, 1) AS optimal_demand: Creates 
a composite ROI score combining compensation and demand.

-- WHERE ... AND jpf.salary_year_avg IS NOT NULL: Restricts the dataset strictly to job postings that
disclose salary figures, ensuring accurate median calculations.

-- GROUP BY sd.skills HAVING COUNT(jpf.*) > 100: Filters for skills appearing in more than 100 
salary-disclosed remote job postings to ensure statistical significance.

-- ORDER BY optimal_demand DESC LIMIT 25: Ranks the skills from highest composite score to lowest.


Key Takeaways

-- Terraform Takes the #1 Sweet Spot:

Terraform hits the ultimate intersection of high pay ($184,000 median salary) and solid demand 
(193 postings), earning the top composite score (1.0). Infrastructure-as-Code is a massive 
differentiator for remote data engineers managing cloud environments.

-- Orchestration & Workflow Tools Excel (Airflow):

Apache Airflow follows closely with a 0.9 score, backed by a strong $150,000 median salary and 
robust demand (386 postings). Pipeline orchestration is a high-value skill that commands premium pay.

-- Core Pillars Balance Volume and Pay (SQL, Python, Spark, AWS):

Because of the logarithmic scaling (LN), core essentials like SQL (1,128 jobs, $130k), 
Python (1,133 jobs, $135k), Spark (503 jobs, $140k), and AWS (783 jobs, $137k) cluster 
tightly at the top (0.9). They prove that mass market demand doesn't mean lower pay—high-volume 
foundational skills still yield great financial returns.Advanced Infrastructure Commands Higher
Baselines:Specialized tools like Kubernetes ($150,500) and Kafka ($145,000) show that adding modern 
distributed systems and containerization skills to a data engineering resume pushes median salaries 
well past the $140k–$150k threshold while keeping optimal demand high.

┌────────────┬───────────────┬──────────────┬─────────────────┬────────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_demand │
│  varchar   │    double     │    int64     │     double      │     double     │
├────────────┼───────────────┼──────────────┼─────────────────┼────────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │            1.0 │
│ airflow    │      150000.0 │          386 │             6.0 │            0.9 │
│ sql        │      130000.0 │         1128 │             7.0 │            0.9 │
│ spark      │      140000.0 │          503 │             6.2 │            0.9 │
│ python     │      135000.0 │         1133 │             7.0 │            0.9 │
│ aws        │      137320.0 │          783 │             6.7 │            0.9 │
│ kubernetes │      150500.0 │          147 │             5.0 │            0.8 │
│ snowflake  │      135500.0 │          438 │             6.1 │            0.8 │
│ scala      │      137290.0 │          247 │             5.5 │            0.8 │
│ azure      │      128000.0 │          475 │             6.2 │            0.8 │
│ java       │      135000.0 │          303 │             5.7 │            0.8 │
│ kafka      │      145000.0 │          292 │             5.7 │            0.8 │
│ go         │      140000.0 │          113 │             4.7 │            0.7 │
│ gcp        │      136000.0 │          196 │             5.3 │            0.7 │
│ redshift   │      130000.0 │          274 │             5.6 │            0.7 │
│ nosql      │      134415.0 │          193 │             5.3 │            0.7 │
│ mongodb    │      135750.0 │          136 │             4.9 │            0.7 │
│ github     │      135000.0 │          127 │             4.8 │            0.7 │
│ hadoop     │      135000.0 │          198 │             5.3 │            0.7 │
│ databricks │      132750.0 │          266 │             5.6 │            0.7 │
│ pyspark    │      140000.0 │          152 │             5.0 │            0.7 │
│ docker     │      135000.0 │          144 │             5.0 │            0.7 │
│ r          │      134775.0 │          133 │             4.9 │            0.7 │
│ git        │      140000.0 │          208 │             5.3 │            0.7 │
│ bigquery   │      135000.0 │          123 │             4.8 │            0.6 │
└────────────┴───────────────┴──────────────┴─────────────────┴────────────────┘
  25 rows                                                            5 columns

*/


