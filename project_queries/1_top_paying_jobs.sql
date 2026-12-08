/*
 What are the top paying remote data analyst jobs? Excluding jobs that have no salary
 */
SELECT job_title,
    job_location,
    company_dim.name AS company_name,
    salary_year_avg,
    job_schedule_type
FROM job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title like '%Data Analyst%'
    AND salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10;