/* 
 Question: What are the most in-demand skills in the data analyst and data scientist job market in India?
 - Identify the top 10 most frequently mentioned skills in job postings for Data Analysts and Data Scientists in India.
 -Focus on all job postings for these roles.
  - Why? Understanding the most sought-after skills can help job seekers tailor their resumes and skillsets to meet market demands, and can also provide insights into industry trends and the evolving requirements for these roles.
*/

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS job_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short IN ('Data Analyst', 'Data Scientist') AND job_location = 'India'
GROUP BY 
    skills
ORDER BY job_count DESC
LIMIT 10;

