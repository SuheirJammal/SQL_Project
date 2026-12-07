SELECT job_title,
    ROUND(
        AVG(
            CASE
                WHEN salary_year_avg is NULL THEN 0
                ELSE salary_year_avg
            END
        ),
        1
    ) as avg_salary
FROM job_postings_fact
WHERE job_location like 'Germany'
GROUP BY job_title
ORDER BY avg_salary DESC;
SELECT DISTINCT(job_location)
FROM job_postings_fact
ORDER BY job_location DESC;