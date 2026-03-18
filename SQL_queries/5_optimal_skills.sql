/* Question : What are the optimal skills for a job(aka high paying and high in demand) ? 
 - Identify skills high in demand associated with high salaries.
 - Concentrate on roles with specified salaries in India 
 - Why? Understanding the optimal skills can help job seekers prioritize their learning and development efforts to maximize their earning potential in the Indian job market.  
*/
WITH skill_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS job_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short IN ('Data Analyst', 'Data Scientist') AND 
         job_location = 'India' AND 
         salary_year_avg IS NOT NULL
    GROUP BY 
        skills_dim.skill_id

),
average_salary AS (
    SELECT 
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg), 2) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short IN ('Data Analyst', 'Data Scientist') AND 
        salary_year_avg IS NOT NULL AND 
        job_location = 'India'
    GROUP BY 
        skills_job_dim.skill_id
)

SELECT 
    skill_demand.skill_id,
    skill_demand.skills,
    skill_demand.job_count,
    average_salary.avg_salary
FROM skill_demand
INNER JOIN average_salary
ON skill_demand.skill_id = average_salary.skill_id  
ORDER BY job_count DESC,avg_salary DESC
LIMIT 25;
