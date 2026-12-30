--Subquery--
SELECT 
   * 
FROM (
    SELECT
        *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
     OR salary_hour_avg IS NOT NULL
) AS valid_salaries
LIMIT 10;

--  CTEs--
WITH valid_salaries AS (
    SELECT
        *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
     OR salary_hour_avg IS NOT NULL
)
SELECT 
   * 
FROM valid_salaries
LIMIT 10;

--🏷️ Scenario 1 - Subquery in'SELECT'
-- Show only jobs that next to the overall market median:
SELECT
 job_title_short,
 salary_year_avg,
 (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
 ) AS market_median_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;



--🏷️ Scenario 2 - Subquery in'FROM'
/* 
Show only jobs that are remote before 
aggregating to determine the remote median salary per job:
*/

SELECT
 job_title_short,
 MEDIAN(salary_year_avg) AS market_median_salary,
 (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home =TRUE
 ) AS market_median_salary
FROM(
SELECT

    job_title_short,
    salary_year_avg
FROM job_postings_fact
WHERE job_work_from_home = TRUE
)AS clean_jobs
GROUP BY job_title_short
LIMIT 10;




--🏷️ Scenario 3 - Subquery in'HAVING'
-- Keep only job titles whose median salary is above the overall median:


SELECT
 job_title_short,
 MEDIAN(salary_year_avg) AS market_median_salary,
 (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home =TRUE
 ) AS market_median_salary
FROM(
SELECT

    job_title_short,
    salary_year_avg
FROM job_postings_fact
WHERE job_work_from_home = TRUE
)AS clean_jobs
GROUP BY job_title_short
HAVING MEDIAN(salary_year_avg) > (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home =TRUE
)
LIMIT 10;

--CTE Examples
-- Compare how much more (or less) remote roles pay compared to onsites roles for each job title.
-- Use a CTE to calculate the median salary by title and work arrangement, then compare those medians.
WITH title_median AS
 (
SELECT 
   job_title_short,
   job_work_from_home,
   MEDIAN(salary_year_avg)::INT AS market_median_salary
FROM job_postings_fact
WHERE job_country = 'United States'
GROUP BY job_title_short,
         job_work_from_home
 )

 SELECT 
   r.job_title_short,
   r.market_median_salary AS remote_median_salary,
   o.market_median_salary AS onsite_median_salary,
   (r.market_median_salary - o.market_median_salary) AS remote_premium
FROM 
   title_median AS r
INNER JOIN title_median AS o
ON r.job_title_short = o.job_title_short
WHERE r.job_work_from_home = TRUE
AND o.job_work_from_home = FALSE
ORDER BY remote_premium DESC;

-- SOURCE (SRC) AND TARGET(TGT) TABLE


--🛰️Final Example
-- Identify job postings that have no associated skills before loading them into a data mart


--WHERE EXISTS


SELECT * 
FROM RANGE(3) AS src(key)
WHERE EXISTS(
SELECT 1
FROM RANGE(2) AS tgt(key)
WHERE src.key = tgt.key
);

-- WHERE NOT EXIST

SELECT * 
FROM RANGE(3) AS src(key)
WHERE NOT EXISTS(
SELECT 1
FROM RANGE(2) AS tgt(key)
WHERE src.key = tgt.key
);


SELECT *
FROM job_postings_fact
ORDER BY job_id
LIMIT 10;

SELECT *
FROM skills_job_dim
ORDER BY job_id
LIMIT 40;


--WHERE NOT EXISTS

SELECT *
FROM job_postings_fact AS tgt
WHERE NOT EXISTS (
SELECT 1
FROM skills_job_dim AS src
WHERE src.job_id = tgt.job_id 
)
ORDER BY job_id;

--WHERE EXISTS

SELECT *
FROM job_postings_fact AS tgt
WHERE EXISTS (
SELECT 1
FROM skills_job_dim AS src
WHERE src.job_id = tgt.job_id 
)
ORDER BY job_id;
