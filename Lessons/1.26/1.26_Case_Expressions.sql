-- Bucket Salaries
-- < 25  = 'Low'
-- 25-50 = 'Median'
-- ? 50  = 'High'

SELECT 
   job_title_short,
   salary_hour_avg,
  CASE
      WHEN salary_hour_avg < 25 THEN 'Low'
      WHEN salary_hour_avg < 50 THEN 'Median'
      ELSE 'High'
  END AS salary_category
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
LIMIT 10;

-- Handling Missing Data (Nulls)
-- Filter NULL salary vlues

SELECT 
   job_title_short,
   salary_hour_avg,
  CASE
      WHEN salary_hour_avg IS NULL THEN 'Missing'
      WHEN salary_hour_avg < 25 THEN 'Low'
      WHEN salary_hour_avg < 50 THEN 'Median'
   ELSE 'High'
  END AS salary_category
FROM job_postings_fact
LIMIT 10;

-- Categorizing Categorical Values
-- Classify the 'job_title' colume values as:
    -- 'Data Analyst'
    -- 'Data Engineer'
    -- 'Data Scientist'

SELECT 
   job_title,
   CASE
      WHEN job_title LIKE '%Data%' AND job_title LIKE '%Analyst%' THEN 'Data Analyst'
      WHEN job_title LIKE '%Data%' AND job_title LIKE '%Engineer%' THEN 'Data Engineer'
      WHEN job_title LIKE '%Data%' AND job_title LIKE '%Scientist%' THEN 'Data Scientist'
   END AS job_title_category,
   job_title_short
FROM job_postings_fact
ORDER BY RANDOM()
LIMIT 20;


-- Conditional Aggregation
-- Calculate Median Salaries for Different Buckets
    -- < $100K
    -- >= $100k


SELECT 
   job_title_short,
   COUNT(*) AS total_postings,
   MEDIAN(
    CASE 
       WHEN salary_year_avg < 100_000 THEN salary_year_avg
    END
   ) AS median_low_salary,
   MEDIAN(
    CASE 
      WHEN salary_year_avg >= 100_000 THEN salary_year_avg
    END
   ) AS median_high_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short;