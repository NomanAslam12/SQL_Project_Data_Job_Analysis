# Introduction
Dive in to the Data job market! Focusing on Data Analyst Roles this project explores top-paying jobs, in-demand skills, and where high demand meets high salary in data analytics.

- SQL Quries? Check them out here: [project_sql folder](/project_sql/)

# Background
## Overview
This project explores the data analyst job market to identify the highest-paying roles and the skills most worth developing. The goal: cut through the noise and surface actionable insights for analysts optimizing their career trajectory.

## Data Source
The dataset comes from Luke Barousse's SQL Course and includes job titles, salaries, locations, and required skills across the industry.

## Questions Explored
This analysis uses SQL to answer five core questions:

- What are the top-paying data analyst roles?
- What skills do those top-paying roles require?
- Which skills appear most frequently in demand?
- Which skills correlate with higher salaries?
- What are the most optimal skills to learn right now?

# Tool I Used
The analysis was built on four core tools:

- **SQL** — the foundation of the entire project, used to query the database and extract meaningful insights.
- **PostgreSQL** — the database management system of choice, well-suited for handling large volumes of job posting data.
- **Visual Studio Code** — used for database management and running SQL queries.
- **Git & GitHub** — handled version control, script sharing, and project tracking throughout.

# The Analysis
The Analysis
Each query was designed to answer a specific question about the data analyst job market. Here's the approach taken for each:

### 1. Top Paying Data Analyst Jobs
To surface the highest-paying roles, the data was filtered by average yearly salary. Since some positions list hourly rates rather than an annual figure, those were converted by multiplying the hourly rate by 40 hours per week and 50 weeks per year. The focus was narrowed to remote positions to isolate where the real earning potential sits in the field.

```sql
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
```
### Key takeaways from the top data analyst roles in 2023:
![Top Paying Roles](Assets\Project_1.png)
*Bar chart displaying average yearly salary distribution across the top 10 highest-paying data analyst roles in 2023; generated in Excel from SQL query results*

### Key Takeaways:

- **Outlier at the top** — The generic "Data Analyst" title recorded the highest average at ~$650K, significantly ahead of all other roles. This is likely driven by a small number of senior-level postings or converted hourly rates rather than reflecting a typical salary.
- **Sharp drop-off after rank 1** — Director of Analytics comes in at ~$336K, after which salaries cluster tightly between $184K–$265K for the remaining eight roles.
- **Seniority doesn't guarantee higher pay** — Titles like "Principal Data Analyst" and "Director, Data Analyst – Hybrid" sit at the bottom of the list, while "System Data Analyst – Full Time" and "Healthcare Analytics Strategy Consultant" rank higher. Industry and company appear to be stronger salary drivers than title alone.
- **Remote and hybrid labels don't command a premium** — Roles explicitly advertised as remote or hybrid land in the lower half of the chart, suggesting location flexibility isn't priced into compensation at the top end.
- **Domain specialization pays** — Healthcare and Marketing analytics roles sit comfortably in the mid-range ($230K–$255K), demonstrating that industry expertise carries measurable salary value even without a senior title.


### 2. Skills for Top 10 Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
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
```
![Top 10 Payings Jobs Skills](Assets/Project_2.png)
*Bar chart displaying skill frequency across the top 10 highest-paying data analyst roles in 2023; generated in Excel from SQL query results.*

**Key Takeaways:**

-**SQL leads the pack** — SQL is the most requested skill across the top 10 highest-paying roles with 6 mentions, reinforcing it as the non-negotiable foundation for any data analyst targeting high-paying positions.
- **Python and Tableau tie for second** — Both appear in 5 of the top 10 roles, confirming that strong programming ability and data visualization skills are closely linked to top-end compensation.
- **Cloud and BI tools form the mid-tier** — Azure, Snowflake, Power BI, Oracle, AWS, and Excel each appear twice, suggesting familiarity with cloud platforms and business intelligence tools is expected but not a differentiator at the top.
-**Niche tools are role-specific** — The majority of tools (Spark, Databricks, Hadoop, Jira, Jenkins, etc.) appear only once, indicating they are tied to specific company stacks rather than being broadly demanded across high-paying roles.
- **The core stack is clear** — For analysts targeting maximum salary, the data points to one priority stack: SQL first, Python and Tableau second, with cloud platform familiarity (AWS, Azure, Snowflake) as a strong supporting layer.

### 3. In-Demand Skills for Data Analysts
```sql
    SELECT 
        skills,
        COUNT(*) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Analyst' 
    GROUP BY skills
    ORDER BY demand_count DESC
    LIMIT 5;
```

| Skill | Demand Count |
|-------|-------------|
| SQL | 92,628 |
| Excel | 57,031 |
| Python | 57,326 |
| Tableau | 46,554 |
| Power BI | 39,468 |

*Most in-demand skills for data analysts in 2023; demand is consistent across both remote and on-site roles.*

**Key Takeaways:**

- **SQL is untouchable** — With over 92,000 mentions, SQL demand is nearly 40% higher than the next closest skill, making it the single most critical skill regardless of role type or location.
- **Excel remains essential** — Despite the rise of modern BI tools, Excel still commands the second spot with 67,000+ mentions, confirming it is far from obsolete in day-to-day analyst work.
- **Python edges ahead of visualization tools** — Python's 57,000+ mentions place it above both Tableau and Power BI, signaling that employers increasingly value programming ability alongside traditional analytics skills.
- **Visualization is a split market** — Tableau (46,554) and Power BI (39,468) together account for significant demand, but the market is divided between the two rather than consolidating around one standard.
- **Location doesn't change the fundamentals** — The same five skills dominate whether the role is remote or on-site, confirming that core technical foundations transfer universally across work arrangements.

### 4. Top Paying Skills For Data Analysts
```sql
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
    AND job_location = 'Anywhere'
GROUP BY skills
HAVING COUNT(*) >= 10
ORDER BY avg_salary DESC
LIMIT 25;
```

**Project Findings — 2023 Data Analyst Job Market
Top paying skills by work setting**

- **Onsite dominates salary**: $109K–$130K band vs remote's $98K–$115K
- **Mixed dataset was misleading** — it was almost entirely reflecting onsite patterns, not a true blend
- Kafka is the highest paying skill onsite ($130K), Databricks is the highest paying remotely ($142K)

**Skill profiles are completely different by setting**

- **Onsite wants engineers:** ML frameworks, big data pipelines, streaming tools, Linux/Shell
- **Remote wants cloud-native analysts:** Azure/AWS, BI tools, Python, Tableau
Almost zero overlap between the two lists — two distinct analyst archetypes

**Universal skills across all three datasets**

**Snowflake, Confluence, and Databricks appear in all three** — safest bets regardless of work setting
Standard tools (SQL, Excel, Tableau) don't appear in top paying lists at all — they're assumed, not rewarded

**Salary vs skill count**

More skills demanded does not equal higher pay — seniority and specialization drive salary, not breadth

**Average salary by skill for remote data analyst roles in 2023.**
| Skill | Avg. Salary ($) |
|-------|----------------|
| Databricks | 141,907 |
| Go | 115,320 |
| Confluence | 114,210 |
| Hadoop | 113,193 |
| Snowflake | 112,948 |
| Azure | 111,225 |
| BigQuery | 109,654 |
| AWS | 108,317 |
| Java | 106,906 |
| SSIS | 106,683 |
| Jira | 104,918 |
| Oracle | 104,534 |
| DAX | 104,500 |
| Looker | 103,795 |
| NoSQL | 101,414 |
| Python | 101,397 |
| R | 100,499 |
| Redshift | 99,936 |
| Qlik | 99,631 |
| Tableau | 99,288 |
| SSRS | 99,171 |
| Spark | 99,077 |
| C++ | 98,958 |
| SAS | 98,902 |
| SQL Server | 97,786 |



**Average salary by skill for on-site data analyst roles in 2023.**

| Skill | Avg. Salary ($) |
|-------|----------------|
| Kafka | 130,038 |
| Perl | 124,686 |
| PyTorch | 123,291 |
| MongoDB | 119,815 |
| Cassandra | 118,407 |
| TensorFlow | 118,183 |
| Airflow | 115,746 |
| Scala | 115,628 |
| Spark | 114,345 |
| Linux | 113,849 |
| Confluence | 112,989 |
| Splunk | 112,928 |
| Plotly | 111,908 |
| Phoenix | 111,792 |
| Shell | 111,738 |
| Snowflake | 111,697 |
| Unix | 111,428 |
| Atlassian | 111,368 |
| GCP | 111,301 |
| Git | 110,997 |
| Hadoop | 110,737 |
| PySpark | 110,053 |
| Redshift | 109,804 |
| Databricks | 109,726 |
| PHP | 109,553 |

### 5. Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(salary_year_avg),0) AS avg_salary 
FROM job_postings_fact 
JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'
GROUP BY skills_dim.skill_id
HAVING COUNT(skills_job_dim.job_id)  >= 10
ORDER BY 
    avg_salary DESC,
    demand_count DESC    
LIMIT 25;
```

**Remote — optimal skills (salary + demand combined)**

| Skill | Demand | Avg Salary | Verdict |
|---|---|---|---|
| Python | 236 | $101K | Must-have — highest demand by far |
| Tableau | 230 | $99K | Must-have — already in your stack |
| Looker | 49 | $104K | High value — you have work experience |
| Snowflake | 37 | $113K | Best salary-to-demand ratio |
| Azure | 34 | $111K | Best cloud bet for remote |
| AWS | 32 | $108K | Strong secondary cloud skill |
| Databricks | 10 | $142K | Highest salary but low demand — advanced only |



---

**Onsite — optimal skills (salary + demand combined)**

| Skill | Demand | Avg Salary | Verdict |
|---|---|---|---|
| Snowflake | 241 | $112K | #1 by demand AND strong salary |
| Spark | 187 | $113K | High demand, strong big data signal |
| Databricks | 102 | $113K | High demand onsite vs only 10 remote |
| Hadoop | 140 | $111K | Broad demand, big data staple |
| Pandas | 90 | $111K | Python library — pairs with Python |
| GCP | 78 | $113K | Top cloud for onsite, absent in remote |
| Airflow | 71 | $116K | Strong demand + top-tier salary |
| Confluence | 62 | $114K | Appears in both settings |
| Scala | 59 | $115K | High salary, decent demand |
| Linux | 58 | $115K | Onsite only — ignored in remote |

---

**Key Comparative Findings**

- Snowflake is the only skill with massive demand in BOTH settings — 241 onsite, 37 remote — single most versatile skill in the dataset
- Databricks flips completely — 10 remote jobs vs 102 onsite jobs, yet pays $142K remote vs $113K onsite — remote companies pay a 26% premium for it specifically
- Python dominates remote (236 jobs) but doesn't even appear in onsite top 25 — onsite assumes it, remote explicitly requires it
- GCP is the onsite cloud platform (78 jobs), Azure + AWS own remote (34 + 32 jobs) — cloud preference is setting-dependent
- ML tools (PyTorch, TensorFlow, Kafka, Airflow) are exclusively onsite — remote has zero ML framework demand in top 25
- The salary floor is higher onsite ($109K) vs remote ($99K) — onsite pays roughly $10-15K more across equivalent skill tiers
- Looker (49 remote jobs, $104K) has zero onsite presence — it's a purely remote-world BI tool

---

# What I Learned
Through this project I developed and applied the following SQL skills:

- Advanced query construction — multi-table joins, CTEs, and subqueries to extract and structure complex datasets.
- Data aggregation — GROUP BY with COUNT(), AVG(), and conditional aggregations to summarize large job posting datasets
- Analytical problem-solving — translated open-ended business questions (what skills pay most? what does remote vs onsite demand?) into structured queries with actionable outputs

# Conclusions
## Insights

**1. SQL and Python are the non-negotiables**
Regardless of work setting, SQL appears in nearly every top-paying data analyst role. Python follows closely, particularly in remote positions where it is explicitly required rather than assumed. These two skills form the baseline entry ticket to the market.

**2. The right skills depend entirely on where you want to work**
Remote and onsite analyst roles are practically hiring for two different profiles. Remote roles reward cloud platforms (Azure, AWS), BI tools (Tableau, Looker), and Python. Onsite roles reward big data engineering (Spark, Hadoop, Airflow), ML frameworks (PyTorch, TensorFlow), and pipeline tools — at a $10–15K higher salary floor.

**3. High salary does not always mean high opportunity**
Databricks pays the highest average salary in remote roles ($142K) but appears in only 10 job postings. Python pays $101K but appears in 236. For analysts early in their career, optimizing for demand first and salary second is the more practical path to employment.

**4. Snowflake is the most versatile bet in the market**
It is the only skill with significant demand in both remote (37 jobs, $113K) and onsite (241 jobs, $112K) settings, making it the single highest-leverage skill to add after the core SQL and Python foundation is in place.

**5. Standard BI tools are expected, not rewarded**
Excel, Power BI, and basic Tableau proficiency do not appear in top-paying skill lists — not because they are unimportant, but because they are assumed. They get you in the door; they do not move the salary needle on their own.

**6. Cloud expertise is the remote premium**
Azure and AWS dominate remote job postings while GCP leads onsite. Analysts targeting remote work specifically should prioritize one cloud platform certification as a clear salary and employability lever.

## Closing Thoughts

This project meaningfully strengthened my SQL skills — working through multiple joins, CTEs, and subqueries across a real-world dataset pushed me to think more carefully about query structure and logic than any tutorial had before.

The most valuable analytical lesson was this: the highest-paying skills are not always the most in-demand ones. That distinction matters when making career decisions — chasing salary figures without accounting for job availability is a trap that the data exposes clearly.

The analysis also revealed how different the data analyst role truly is depending on work setting. Remote and onsite positions demand different technical profiles at the senior level, yet share the same foundation — SQL, Python, Excel, Tableau, and Power BI. Master the ground floor first; the specialization comes after.

One important caveat: this dataset reflects the 2023 job market. The rise of AI tools since then has meaningfully shifted what employers expect from analysts. Going forward, integrating AI literacy into your skill set is no longer optional — it is the differentiator. And for anyone following a similar path, the advice is simple: build things, don't just watch videos.

Finally, a sincere thank you to Luke Barousse for designing a project structured enough to follow but open enough to think independently within. It made the learning stick.
