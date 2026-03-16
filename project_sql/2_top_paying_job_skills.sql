WITH top_paying_jobs AS (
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
)

SELECT 
    top_paying_jobs.*,
    skills
FROM    
    top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

/*
**Core stack (must-haves)**
- SQL appears in 100% of roles — it's the single non-negotiable skill
- Python and Tableau each appear in 83% of roles — together with SQL, these three form the baseline expectation for top-paying DA roles

**Mid-tier skills (good to have)**
- Excel, Pandas, Power BI, Azure, AWS, Oracle, Snowflake, and R each appear in 2 roles (33%) — these are common but not universal
- Cloud skills (Azure + AWS) show up together in the same roles, suggesting cloud-heavy companies want both, not just one

**Specialist / company-specific skills**
- 15 out of 27 skills appeared in only 1 role — tools like PySpark, Databricks, Snowflake, Go, and the entire Atlassian suite are niche requirements, not market-wide expectations
- These are worth learning for specific industries (e.g. AT&T wanted the full cloud + big data stack) but shouldn't be prioritized over the core three

**Salary vs skill count**
- The $260K role required only 4 skills; the $189K role required 14 — more skills demanded does not mean higher pay
- Seniority of the title drives salary, not breadth of the tech stack

**Visualization tools are still relevant**
- Tableau dominates (83%), but Power BI, Excel, and Sheets also appear — employers expect you to communicate findings visually regardless of which tool you use

[
  {
    "job_id": 1151339,
    "job_title": "System Data Analyst - Full Time",
    "job_title_short": "Data Analyst",
    "company_name": "Ghritachi",
    "est_salary_year_avg": "260000",
    "skills": "sql"
  },
  {
    "job_id": 1151339,
    "job_title": "System Data Analyst - Full Time",
    "job_title_short": "Data Analyst",
    "company_name": "Ghritachi",
    "est_salary_year_avg": "260000",
    "skills": "python"
  },
  {
    "job_id": 1151339,
    "job_title": "System Data Analyst - Full Time",
    "job_title_short": "Data Analyst",
    "company_name": "Ghritachi",
    "est_salary_year_avg": "260000",
    "skills": "sheets"
  },
  {
    "job_id": 1151339,
    "job_title": "System Data Analyst - Full Time",
    "job_title_short": "Data Analyst",
    "company_name": "Ghritachi",
    "est_salary_year_avg": "260000",
    "skills": "flow"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "sql"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "python"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "r"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "azure"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "databricks"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "aws"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "pandas"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "pyspark"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "jupyter"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "excel"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "tableau"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "power bi"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "est_salary_year_avg": "255830",
    "skills": "powerpoint"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "est_salary_year_avg": "232423",
    "skills": "sql"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "est_salary_year_avg": "232423",
    "skills": "python"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "est_salary_year_avg": "232423",
    "skills": "r"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "est_salary_year_avg": "232423",
    "skills": "hadoop"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "est_salary_year_avg": "232423",
    "skills": "tableau"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "Uclahealthcareers",
    "est_salary_year_avg": "217000",
    "skills": "sql"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "Uclahealthcareers",
    "est_salary_year_avg": "217000",
    "skills": "crystal"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "Uclahealthcareers",
    "est_salary_year_avg": "217000",
    "skills": "oracle"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "Uclahealthcareers",
    "est_salary_year_avg": "217000",
    "skills": "tableau"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "Uclahealthcareers",
    "est_salary_year_avg": "217000",
    "skills": "flow"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "sql"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "python"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "go"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "snowflake"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "pandas"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "numpy"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "excel"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "tableau"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_title_short": "Data Analyst",
    "company_name": "SmartAsset",
    "est_salary_year_avg": "205000",
    "skills": "gitlab"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "sql"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "python"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "azure"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "aws"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "oracle"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "snowflake"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "tableau"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "power bi"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "sap"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "jenkins"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "bitbucket"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "atlassian"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "jira"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_title_short": "Data Analyst",
    "company_name": "Inclusively",
    "est_salary_year_avg": "189309",
    "skills": "confluence"
  }
]
*/
