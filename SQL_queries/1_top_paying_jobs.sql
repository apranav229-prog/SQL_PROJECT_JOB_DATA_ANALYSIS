/* Q1:What are the top paying jobs for data analyst and data scientist roles in India?
 - Identify the top 10 highest-paying jobs for Data Analysts and Data Scientists that are available in India.
 - Focus on job postings that have specified a salary_range.
 - Why? Highlight top paying oppurtunities for data analyst and data scientist roles and provide some insights on salary exceptionalism in the job market.  
*/


SELECT   
    job_id,
    job_title,
    name AS company_name,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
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
LIMIT 10;

