/*
Question: what are the highest-paying skills for data engineerd?
-Calculate the median salary for each skill required in data engineer position 
-Focus on remote position with specified salaries
-Include skills frequency to indentify both salary and demand 
-why ? Helps indentify which skills command the highest compensstion while also showing 
  how common those skills are providing a more complete for skill development priorities

*/

SELECT 
  sd.skills,
  ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary,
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
HAVING COUNT(jpf.*) > 100
ORDER BY median_salary DESC
LIMIT 25;

/*


Here is the breakdown of your SQL query and the key takeaways from the resulting 
highest-paying remote Data Engineer skills data.

Query Breakdown
-- SELECT sd.skills, ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary, COUNT(jpf.*) AS demand_count: 
Retrieves the skill name, calculates the rounded median yearly salary for positions requiring that skill, 
and counts the total number of matching remote job postings.

-- FROM job_postings_fact AS jpf INNER JOIN skills_job_dim & skills_dim: Connects the job postings table 
to the skills dimensions via junction tables

--WHERE jpf.job_title_short = 'Data Engineer' AND jpf.job_work_from_home = TRUE: Narrows the scope to
remote Data Engineer positions.

-- GROUP BY sd.skills HAVING COUNT(jpf.*) > 100: Groups by each skill and filters out niche or low-frequency
skills by requiring a minimum demand threshold of over 100 job postings to ensure statistical relevance.

--ORDER BY median_salary DESC LIMIT 25: Sorts the results from the highest median salary to lowest and caps
the list at the top 25.


Key Takeaways

1-- Niche Systems & Systems Programming Command Top Dollar:

-- nRust takes the #1 spot with a striking $210,000 median salary, though it has a lower demand count (232).
This reflects high compensation for specialized systems-level performance tuning in data infrastructure.

-- Golang ($184,000, 912 demand) offers a powerful blend of high pay and solid demand, reflecting its 
dominance in building modern microservices and high-throughput data tools.

2-- Infrastructure-as-Code (IaC) & DevOps Intersection:

-- Terraform hits an impressive $184,000 median salary paired with substantial scale (3,248 postings).
Modern data engineers are heavily compensated when they bridge data pipelines with automated cloud infrastructure.

3-- High Pay vs. High Volume Trade-off:

-- While tools like SQL and Python (from your previous query) dominate absolute job volume, the highest-paying 
tiers often belong to specialized engineering, DevOps, and backend extensions
(like Kubernetes at $150,500 with 4,202 jobs, or Airflow at $150,000 with 9,996 jobs). 
Combining core data stack tools with infrastructure/systems skills creates top-tier earning potential.

4-- Specialized Databases and APIs:

Advanced database/backend frameworks like Neo4j ($170,000), GraphQL ($167,500), and MongoDB ($162,250) 
appear prominently, showing that companies working with graph, document, or flexible API-driven 
data architectures pay a premium for specialized expertise.


┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154224.0 │          129 │
│ atlassian  │      151500.0 │          249 │
│ c          │      151500.0 │          444 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ ruby       │      150000.0 │          736 │
│ node       │      150000.0 │          179 │
│ airflow    │      150000.0 │         9996 │
│ css        │      150000.0 │          262 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns

*/