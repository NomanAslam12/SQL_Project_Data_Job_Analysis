WITH adj_salary AS (
SELECT
    job_id,
    salary_year_avg,
    CASE
    WHEN salary_rate = 'hour' THEN ROUND(salary_hour_avg *40 *50,0)
    WHEN salary_rate = 'year' THEN ROUND(salary_year_avg,0)
    ELSE NULL
    END AS est_salary_year_avg
FROM
    job_postings_fact
)
SELECT
    job_postings_fact.job_id,
    job_title,
    job_title_short,
    name AS company_name,
    job_location,
    job_schedule_type,
    job_posted_date,
    job_postings_fact.salary_year_avg,
    est_salary_year_avg
FROM
    job_postings_fact
LEFT JOIN adj_salary ON job_postings_fact.job_id = adj_salary.job_id
LEFT JOIN company_dim ON company_dim.company_id = job_postings_fact.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    est_salary_year_avg IS NOT NULL
ORDER BY est_salary_year_avg DESC
LIMIT 10
