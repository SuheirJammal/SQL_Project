/*
 What are the most optimal skills to learn? High demand and high paying
 */
SELECT skills_dim.skill_id,
    skills_dim.skills,
    COUNT(job_postings_fact.job_id) AS skill_demand,
    ROUND(AVG(salary_year_avg)) AS average_salary
FROM job_postings_fact
    JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title like '%Data Analyst%'
    AND job_location = 'Anywhere'
    AND salary_year_avg is NOT NULL
GROUP BY skills_dim.skills,
    skills_dim.skill_id
HAVING COUNT(job_postings_fact.job_id) > 10
ORDER BY average_salary DESC,
    skill_demand DESC
LIMIT 15