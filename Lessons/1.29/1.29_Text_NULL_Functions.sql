-- TEXT FUNCTIONS --


--LENGTH AND CHAR_LENGTH

SELECT LENGTH('SQL');

SELECT CHAR_LENGTH('SQL');

--LOWER AND UPPER CASE

SELECT LOWER('SQL');

SELECT UPPER('sql');

--LEFT , RIGHT AND SUBSTRING

SELECT LEFT('SQL',2);

SELECT RIGHT('SQL',2);

SELECT SUBSTRING('SQL',3,1);


-- CONCAT AND || 

SELECT CONCAT('SQL','-','Functions');

SELECT 'SQL' || '-' || 'Functions';

-- TRIM , RTRIM AND LTRIM

SELECT ('    SQL    ');

SELECT TRIM('    SQL    ');


-- REPLACE AND REGEXP_REPLACE

SELECT REPLACE('SQL', 'Q', '-');

SELECT REGEXP_REPLACE('data.nerd@-email.com', '^.*(@)','\1');


--Final Example - Cleanup this using Text Functions

SELECT 
   job_title,
   CASE
     WHEN job_title_Clean LIKE '%Data%'
     AND job_title_Clean LIKE '%Analyst%' THEN 'Data Analyst'
     WHEN job_title_Clean LIKE '%Data%'
     AND job_title_Clean LIKE '%Scientist%' THEN 'Data Scientist'
     WHEN job_title_Clean LIKE '%Data%'
     AND job_title_Clean LIKE '%Engineer%' THEN 'Data Engineer'
     ELSE 'Other'
 END AS job_title_category
FROM job_postings_fact
ORDER BY RANDOM()
LIMIT 30;

WITH title_lower AS (
    SELECT 
    LOWER(TRIM(job_title)) AS job_title_Clean
    FROM
    job_postings_fact
)
SELECT 
   job_title_Clean,
   CASE
     WHEN job_title_Clean LIKE '%data%'
     AND job_title_Clean LIKE '%analyst%' THEN 'Data Analyst'
     WHEN job_title_Clean LIKE '%data%'
     AND job_title_Clean LIKE '%scientist%' THEN 'Data Scientist'
     WHEN job_title_Clean LIKE '%data%'
     AND job_title_Clean LIKE '%engineer%' THEN 'Data Engineer'
     ELSE 'Other'
 END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
LIMIT 30;

 -- NULL FUNCTIONS --


-- NULLIF(if values are equal)

SELECT  NULLIF(10, 10);

SELECT  NULLIF(9, 20);



SELECT   
    salary_year_avg,
    salary_hour_avg
FROM 
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

/*

SELECT   
    salary_year_avg,
    salary_hour_avg
FROM 
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
ORDER BY salary_hour_avg
LIMIT 10;

SELECT   
    salary_year_avg,
    salary_hour_avg
FROM 
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
ORDER BY salary_year_avg
LIMIT 10;

*/


SELECT   
    MEDIAN(NULLIF(salary_year_avg,0)),
    MEDIAN(NULLIF(salary_hour_avg,0))
FROM 
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

--COALESCE(returns first non-NULL value)--

SELECT COALESCE(1,2,3);

SELECT COALESCE(NULL,2,3);

SELECT COALESCE(NULL,NULL,3);

SELECT   
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg,salary_hour_avg * 2080)
FROM 
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

--Final Example - Simplify with coalesce

WITH salaries AS(
   SELECT 
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
     CASE 
       WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
       WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2080
       ELSE NULL
     END AS standardized_salary
   FROM job_postings_fact
   )
SELECT 
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        standardized_salary,
     CASE 
       WHEN standardized_salary IS NULL THEN 'Missing'
       WHEN standardized_salary < 75000 THEN  'Low'
       WHEN standardized_salary < 150000 THEN  'Mid'
       ELSE 'High'
     END AS salary_bucket
FROM salaries
ORDER BY standardized_salary DESC;

/*
WITH salaries AS(
   SELECT 
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        COALESCE(salary_year_avg,salary_hour_avg * 2080) 
       AS standardized_salary
   FROM job_postings_fact
   )
SELECT 
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        standardized_salary,
     CASE 
       WHEN standardized_salary IS NULL THEN 'Missing'
       WHEN standardized_salary < 75000 THEN  'Low'
       WHEN standardized_salary < 150000 THEN  'Mid'
       ELSE 'High'
     END AS salary_bucket
FROM salaries
ORDER BY standardized_salary DESC;
*/


SELECT 
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        COALESCE(salary_year_avg,salary_hour_avg * 2080) AS standardized_salary,
     CASE 
       WHEN COALESCE(salary_year_avg,salary_hour_avg * 2080) IS NULL THEN 'Missing'
       WHEN COALESCE(salary_year_avg,salary_hour_avg * 2080) < 75000 THEN  'Low'
       WHEN COALESCE(salary_year_avg,salary_hour_avg * 2080) < 150000 THEN  'Mid'
       ELSE 'High'
     END AS salary_bucket
FROM job_postings_fact
ORDER BY standardized_salary DESC;






