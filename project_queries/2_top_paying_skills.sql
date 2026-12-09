/*
 What are the skills required for these top 10 paying jobs?
 */
WITH top_paying_jobs AS(
    SELECT job_id,
        job_title,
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
    LIMIT 10
)
SELECT top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
    JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
    JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id