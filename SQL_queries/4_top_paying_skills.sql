/* Question: What are the top skills based on salary?
 - Look for average salary associated with each skill in job postings for Data Analysts and Data Scientists.
 - Focus on roles with specified salaries,regardless of location.
 - Why? Identifying the top-paying skills can help job seekers prioritize which skills to develop for better career opportunities and can also provide insights into which skills are currently valued most in the job market.  
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 2) AS average_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short IN ('Data Analyst', 'Data Scientist') AND 
salary_year_avg IS NOT NULL
GROUP BY 
    skills
ORDER BY average_salary DESC
LIMIT 25;

/* Here are the key trends:

 - Niche & specialized skills pay the most — RedHat ($189K), Elixir ($170K), and Solidity ($169K) top the list because their smaller talent pools command premium salaries.
 - Functional/esoteric languages (Elixir, Haskell, Lua) cluster in the $157K–$171K range — signaling that deep expertise in unconventional languages correlates with senior, high-value roles.
 - AI/ML tools are well-paid but converging — Hugging Face, PyTorch, MXNet, and Theano all sit between $145K–$157K, suggesting the AI skills premium is real but normalizing as more developers enter the space.
 - Productivity tools (Notion, Airtable, Asana) sit at the bottom of the top tier (~$143K–$149K) — still high in absolute terms, but trailing technical/infrastructure skills by $30K–$45K.
 - Even the "lowest" skill here (Airflow at $143K) beats most developer averages — indicating this dataset likely reflects specialized or senior-level roles across the board.
 [
  {
    "skills": "redhat",
    "average_salary": "189500.00"
  },
  {
    "skills": "elixir",
    "average_salary": "170823.56"
  },
  {
    "skills": "lua",
    "average_salary": "170500.00"
  },
  {
    "skills": "solidity",
    "average_salary": "168983.25"
  },
  {
    "skills": "watson",
    "average_salary": "166545.00"
  },
  {
    "skills": "rshiny",
    "average_salary": "166436.21"
  },
  {
    "skills": "objective-c",
    "average_salary": "164500.00"
  },
  {
    "skills": "dplyr",
    "average_salary": "160667.21"
  },
  {
    "skills": "haskell",
    "average_salary": "157500.00"
  },
  {
    "skills": "hugging face",
    "average_salary": "157175.95"
  },
  {
    "skills": "svn",
    "average_salary": "155444.44"
  },
  {
    "skills": "codecommit",
    "average_salary": "154683.52"
  },
  {
    "skills": "theano",
    "average_salary": "151089.81"
  },
  {
    "skills": "airtable",
    "average_salary": "149849.04"
  },
  {
    "skills": "neo4j",
    "average_salary": "148882.55"
  },
  {
    "skills": "notion",
    "average_salary": "148855.88"
  },
  {
    "skills": "kotlin",
    "average_salary": "147925.00"
  },
  {
    "skills": "ruby on rails",
    "average_salary": "147259.83"
  },
  {
    "skills": "openstack",
    "average_salary": "146697.04"
  },
  {
    "skills": "dynamodb",
    "average_salary": "146245.50"
  },
  {
    "skills": "golang",
    "average_salary": "145453.56"
  },
  {
    "skills": "pytorch",
    "average_salary": "145278.00"
  },
  {
    "skills": "mxnet",
    "average_salary": "145249.27"
  },
  {
    "skills": "asana",
    "average_salary": "143178.11"
  },
  {
    "skills": "airflow",
    "average_salary": "142837.15"
  }
]
*/