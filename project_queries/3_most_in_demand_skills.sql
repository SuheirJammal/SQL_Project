/*
 What are the most in-demand skills for Data Analysts? Identify the frequency of each skill mentioned in Data Analyst job postings
 */
SELECT skills_dim.skills,
    COUNT(job_postings_fact.job_id) AS skill_count
FROM job_postings_fact
    JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title like '%Data Analyst%'
GROUP BY skills_dim.skills
ORDER BY skill_count DESC
LIMIT 5