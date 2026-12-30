SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'job_postings_fact';


/* DESCRIBE */

DESCRIBE job_postings_fact;

DESCRIBE
SELECT 
     job_title_short,
     salary_year_avg
FROM job_postings_fact;


--CASTING ( :: )--


SELECT CAST('123' AS INT);

SELECT
     (CAST(job_id AS VARCHAR ) ||'-'|| CAST(company_id AS VARCHAR)) AS id,
     CAST(job_work_from_home AS INTEGER) AS job_work_from_home,
     CAST(job_posted_date AS DATE) AS job_posted_date ,
     CAST(salary_year_avg AS DECIMAL(10,0)) AS salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;

SELECT CAST('123' AS INT);

-- :: --

SELECT
     (job_id::VARCHAR  ||'-'|| company_id::VARCHAR) AS id,
     job_work_from_home::INTEGER AS job_work_from_home,
     job_posted_date::DATE AS job_posted_date ,
     salary_year_avg::DECIMAL(10,0) AS salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;