--UNION

SELECT UNNEST([1,1,1,2])
UNION
SELECT UNNEST([1,1,3]);

--UNION ALL

SELECT UNNEST([1,1,1,2])
UNION ALL
SELECT UNNEST([1,1,3]);


-- INTERSECT (ROW COMMON,DUPLICATE REMOVE)

SELECT UNNEST([1,1,1,2])
INTERSECT
SELECT UNNEST([1,1,3]);

-- INTERSECT ALL (ROW COMMON,DUPLICATE PRESERVED)

SELECT UNNEST([1,1,1,2])
INTERSECT ALL
SELECT UNNEST([1,1,3]);

--EXCEPT

SELECT UNNEST([1,1,1,2,2])
EXCEPT
SELECT UNNEST([1,1,3]);


--EXCEPT ALL

SELECT UNNEST([1,1,1,2])
EXCEPT ALL
SELECT UNNEST([1,1,3]);

--FINAL EXAMPLES
/* 
DESCRIBE
CREATE TEMP TABLE jobs_2023 AS
SELECT * EXCLUDE (job_id,job_posted_date)
FROM job_postings_fact;
*/

CREATE OR REPLACE TEMP TABLE jobs_2023 AS
SELECT * EXCLUDE (job_id,job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date)=2023;

SELECT * FROM jobs_2023;

CREATE OR REPLACE TEMP TABLE jobs_2024 AS
SELECT * EXCLUDE (job_id,job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date)=2024;

SELECT * FROM jobs_2024;

-- Which unique job postings appeared in either 2023 or 2024?

SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;

SELECT 
     'jobs_2023' AS table_name,
     COUNT(*) AS record_count
FROM jobs_2023
UNION
SELECT 
     'jobs_2024' AS table_name,
     COUNT(*)  
FROM jobs_2024;

-- which job postings appeared across both year, counting duplicate?

SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;

-- which job postings appeared in 2023 but not in 2024?

SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;

-- which job postings from 2023 remain after subtracting matching 2024 postings, one-for-one?

SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;


-- which job postings appeared in both 2023 and 2024?

SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;

-- which job postings appeared in both year, preserving duplicate count?

SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;