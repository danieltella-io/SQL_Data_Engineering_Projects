--LEFT--

SELECT
   jpf.*,
   cd.*
FROM
    job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;


SELECT
   job_id,
   job_title_short,
   name AS company_name,
   job_location
FROM
    job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--ATTACH THE TABLE NAME FOR SYSTEM TO UNDERSTANDE MORE BETTER

SELECT
  jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.name AS company_name,
   jpf.job_location
FROM
    job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;
 

 --RIGHT JOIN--

SELECT
   jpf.*,
   cd.*
FROM
    job_postings_fact AS jpf 
RIGHT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;


SELECT
   job_id,
   job_title_short,
   name AS company_name,
   job_location
FROM
    job_postings_fact AS jpf 
RIGHT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--ATTACH THE TABLE NAME FOR SYSTEM TO UNDERSTANDE MORE BETTER

SELECT
  jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.name AS company_name,
   jpf.job_location
FROM
    job_postings_fact AS jpf 
RIGHT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--INNER JOIN ALSO KNOWN AS(JOIN)--

SELECT
   jpf.*,
   cd.*
FROM
    job_postings_fact AS jpf 
INNER JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;


SELECT
   job_id,
   job_title_short,
   name AS company_name,
   job_location
FROM
    job_postings_fact AS jpf 
INNER JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--ATTACH THE TABLE NAME FOR SYSTEM TO UNDERSTANDE MORE BETTER

SELECT
  jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.name AS company_name,
   jpf.job_location
FROM
    job_postings_fact AS jpf 
INNER JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--FULL JOIN --

SELECT
   jpf.*,
   cd.*
FROM
    job_postings_fact AS jpf 
FULL JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;


SELECT
   job_id,
   job_title_short,
   name AS company_name,
   job_location
FROM
    job_postings_fact AS jpf 
FULL JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;

--ATTACH THE TABLE NAME FOR SYSTEM TO UNDERSTANDE MORE BETTER

SELECT
  jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.name AS company_name,
   jpf.job_location
FROM
    job_postings_fact AS jpf 
FULL JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id
LIMIT 10;



--- SKILL JOIN EXAMPLE--


SELECT 
   *
FROM skills_job_dim
LIMIT 10;

SELECT
  *
FROM skills_dim
LIMIT 10;

SELECT 
  jpf.job_id,
  jpf.job_title_short,
  sjd.skill_id 
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
ON jpf.job_id = sjd.job_id
LIMIT 10;


SELECT 
  jpf.job_id,
  jpf.job_title_short,
  sjd.skill_id,
  sd.skills
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
  ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
  ON sjd.skill_id = sd.skill_id
LIMIT 10;


SELECT 
  jpf.job_id,
  jpf.job_title_short,
  sjd.skill_id,
  sd.skills
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
  ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
  ON sjd.skill_id = sd.skill_id;

  --INNER JOIN--

SELECT 
  jpf.job_id,
  jpf.job_title_short,
  sjd.skill_id,
  sd.skills
FROM job_postings_fact AS jpf 
INNER JOIN skills_job_dim AS sjd 
  ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
  ON sjd.skill_id = sd.skill_id;

--FULL JOIN--
SELECT 
  jpf.job_id,
  jpf.job_title_short,
  sjd.skill_id,
  sd.skills
FROM job_postings_fact AS jpf 
FULL JOIN skills_job_dim AS sjd 
  ON jpf.job_id = sjd.job_id
FULL JOIN skills_dim AS sd
  ON sjd.skill_id = sd.skill_id;


SELECT
  jpf.job_id,
   jpf.job_title_short,
   cd.company_id,
   cd.name AS company_name,
   jpf.job_location
FROM
    job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
ON jpf.company.id = cd.company_id;




