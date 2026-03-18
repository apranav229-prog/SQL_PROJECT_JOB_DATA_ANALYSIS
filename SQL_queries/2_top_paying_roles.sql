/* Q2.What are the top 10 paying roles for Data Analysts and Data Scientists in India? 
  - Using top 10 highest-paying roles identified in the previous query.
  - Add specific 
*/

WITH top_paying_jobs AS (
    SELECT   
        job_id,
        job_title,
        name AS company_name,
        salary_year_avg    
    FROM 
        job_postings_fact   
    LEFT JOIN company_dim 
    ON job_postings_fact.company_id = company_dim.company_id
    WHERE 
        job_title_short IN ('Data Analyst','Data Scientist') AND 
        job_location = 'India'  AND 
        salary_year_avg IS NOT NULL
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim
ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY 
    salary_year_avg DESC;

/*
  The skills data reveals across these 9 top-paying data science roles 
  (salaries ranging from $162,500 to $170,575):
  Core Languages
- Python is in 8 of 9 jobs — virtually mandatory
- SQL appears in 5 jobs — expected even in ML-heavy roles
- R shows up in 3 jobs, mainly at research-oriented companies (Shell, HRS)

[
  {
    "job_id": 176045,
    "job_title": "Data Scientist - Retail / Mobility",
    "company_name": "Shell",
    "salary_year_avg": "170575.0",
    "skills": "shell"
  },
  {
    "job_id": 176045,
    "job_title": "Data Scientist - Retail / Mobility",
    "company_name": "Shell",
    "salary_year_avg": "170575.0",
    "skills": "databricks"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "sql"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "python"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "snowflake"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "spark"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "hadoop"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "pytorch"
  },
  {
    "job_id": 562667,
    "job_title": "Staff Engineer - Data Scientist",
    "company_name": "Micron Technology",
    "salary_year_avg": "170575.0",
    "skills": "tableau"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "sql"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "python"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "databricks"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "aws"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "jira"
  },
  {
    "job_id": 119328,
    "job_title": "Data Scientist",
    "company_name": "KONE",
    "salary_year_avg": "170575.0",
    "skills": "confluence"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "python"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "java"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "r"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "shell"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "go"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "c++"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "express"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "excel"
  },
  {
    "job_id": 234792,
    "job_title": "AI Data Scientist",
    "company_name": "Shell",
    "salary_year_avg": "170500.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "python"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "r"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "azure"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "aws"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "gcp"
  },
  {
    "job_id": 1794403,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "170500.0",
    "skills": "docker"
  },
  {
    "job_id": 541783,
    "job_title": "Sr Data Scientist",
    "company_name": "Target",
    "salary_year_avg": "170000.0",
    "skills": "sql"
  },
  {
    "job_id": 541783,
    "job_title": "Sr Data Scientist",
    "company_name": "Target",
    "salary_year_avg": "170000.0",
    "skills": "python"
  },
  {
    "job_id": 541783,
    "job_title": "Sr Data Scientist",
    "company_name": "Target",
    "salary_year_avg": "170000.0",
    "skills": "flow"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "sql"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "python"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "spark"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "tensorflow"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "keras"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "tableau"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "looker"
  },
  {
    "job_id": 69694,
    "job_title": "Head of Data Science, Analytics and BI",
    "company_name": "Carousell Group",
    "salary_year_avg": "166419.5",
    "skills": "qlik"
  },
  {
    "job_id": 860247,
    "job_title": "Data Scientist",
    "company_name": "Gartner",
    "salary_year_avg": "162500.0",
    "skills": "python"
  },
  {
    "job_id": 860247,
    "job_title": "Data Scientist",
    "company_name": "Gartner",
    "salary_year_avg": "162500.0",
    "skills": "azure"
  },
  {
    "job_id": 860247,
    "job_title": "Data Scientist",
    "company_name": "Gartner",
    "salary_year_avg": "162500.0",
    "skills": "keras"
  },
  {
    "job_id": 860247,
    "job_title": "Data Scientist",
    "company_name": "Gartner",
    "salary_year_avg": "162500.0",
    "skills": "pytorch"
  },
  {
    "job_id": 860247,
    "job_title": "Data Scientist",
    "company_name": "Gartner",
    "salary_year_avg": "162500.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "sql"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "python"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "r"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "azure"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "aws"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "bigquery"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "gcp"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "airflow"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 1472866,
    "job_title": "Data Scientist (all genders)",
    "company_name": "HRS",
    "salary_year_avg": "162500.0",
    "skills": "docker"
  }
]
*/
