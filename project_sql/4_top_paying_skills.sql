SELECT 
    skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;

/* My Recommendation 
Sometimes a skill appears in only 1 job, which can make the salary look extremely high.
It also prevents rare skills from misleading your ranking.
adding this salary_year_avg > 0 is just a safeguard to prevent 0
But this dataset does not contain those things so we are safe.
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact 
JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_location != 'Anywhere'
GROUP BY skills
HAVING COUNT(*) >= 10
ORDER BY avg_salary DESC
LIMIT 25;

/*
Project Findings — 2023 Data Analyst Job Market
Top paying skills by work setting

Onsite dominates salary: $109K–$130K band vs remote's $98K–$115K
Mixed dataset was misleading — it was almost entirely reflecting onsite patterns, not a true blend
Kafka is the highest paying skill onsite ($130K), Databricks is the highest paying remotely ($142K)

Skill profiles are completely different by setting

Onsite wants engineers: ML frameworks, big data pipelines, streaming tools, Linux/Shell
Remote wants cloud-native analysts: Azure/AWS, BI tools, Python, Tableau
Almost zero overlap between the two lists — two distinct analyst archetypes

Universal skills across all three datasets

Snowflake, Confluence, and Databricks appear in all three — safest bets regardless of work setting
Standard tools (SQL, Excel, Tableau) don't appear in top paying lists at all — they're assumed, not rewarded

Salary vs skill count

More skills demanded does not equal higher pay — seniority and specialization drive salary, not breadth

data for on site
[
  {
    "skills": "kafka",
    "avg_salary": "130038"
  },
  {
    "skills": "perl",
    "avg_salary": "124686"
  },
  {
    "skills": "pytorch",
    "avg_salary": "123291"
  },
  {
    "skills": "mongodb",
    "avg_salary": "119815"
  },
  {
    "skills": "cassandra",
    "avg_salary": "118407"
  },
  {
    "skills": "tensorflow",
    "avg_salary": "118183"
  },
  {
    "skills": "airflow",
    "avg_salary": "115746"
  },
  {
    "skills": "scala",
    "avg_salary": "115628"
  },
  {
    "skills": "spark",
    "avg_salary": "114345"
  },
  {
    "skills": "linux",
    "avg_salary": "113849"
  },
  {
    "skills": "confluence",
    "avg_salary": "112989"
  },
  {
    "skills": "splunk",
    "avg_salary": "112928"
  },
  {
    "skills": "plotly",
    "avg_salary": "111908"
  },
  {
    "skills": "phoenix",
    "avg_salary": "111792"
  },
  {
    "skills": "shell",
    "avg_salary": "111738"
  },
  {
    "skills": "snowflake",
    "avg_salary": "111697"
  },
  {
    "skills": "unix",
    "avg_salary": "111428"
  },
  {
    "skills": "atlassian",
    "avg_salary": "111368"
  },
  {
    "skills": "gcp",
    "avg_salary": "111301"
  },
  {
    "skills": "git",
    "avg_salary": "110997"
  },
  {
    "skills": "hadoop",
    "avg_salary": "110737"
  },
  {
    "skills": "pyspark",
    "avg_salary": "110053"
  },
  {
    "skills": "redshift",
    "avg_salary": "109804"
  },
  {
    "skills": "databricks",
    "avg_salary": "109726"
  },
  {
    "skills": "php",
    "avg_salary": "109553"
  }
]

Data for Remote Jobs
[
  {
    "skills": "kafka",
    "avg_salary": "130038"
  },
  {
    "skills": "perl",
    "avg_salary": "124686"
  },
  {
    "skills": "pytorch",
    "avg_salary": "123291"
  },
  {
    "skills": "mongodb",
    "avg_salary": "119815"
  },
  {
    "skills": "cassandra",
    "avg_salary": "118407"
  },
  {
    "skills": "tensorflow",
    "avg_salary": "118183"
  },
  {
    "skills": "airflow",
    "avg_salary": "115746"
  },
  {
    "skills": "scala",
    "avg_salary": "115628"
  },
  {
    "skills": "spark",
    "avg_salary": "114345"
  },
  {
    "skills": "linux",
    "avg_salary": "113849"
  },
  {
    "skills": "confluence",
    "avg_salary": "112989"
  },
  {
    "skills": "splunk",
    "avg_salary": "112928"
  },
  {
    "skills": "plotly",
    "avg_salary": "111908"
  },
  {
    "skills": "phoenix",
    "avg_salary": "111792"
  },
  {
    "skills": "shell",
    "avg_salary": "111738"
  },
  {
    "skills": "snowflake",
    "avg_salary": "111697"
  },
  {
    "skills": "unix",
    "avg_salary": "111428"
  },
  {
    "skills": "atlassian",
    "avg_salary": "111368"
  },
  {
    "skills": "gcp",
    "avg_salary": "111301"
  },
  {
    "skills": "git",
    "avg_salary": "110997"
  },
  {
    "skills": "hadoop",
    "avg_salary": "110737"
  },
  {
    "skills": "pyspark",
    "avg_salary": "110053"
  },
  {
    "skills": "redshift",
    "avg_salary": "109804"
  },
  {
    "skills": "databricks",
    "avg_salary": "109726"
  },
  {
    "skills": "php",
    "avg_salary": "109553"
  }
]
*/
