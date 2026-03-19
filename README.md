# Introduction
  Welcome to my SQL-based exploration of the Data Job Market in India! 🇮🇳 This project dives deep into the landscape of Data Analyst and Data Scientist roles, uncovering what the market truly looks like — from salaries to skills.
  🎯 What This Project Is About
The data industry in India is booming 🚀, but it can be hard to know:

💰 Which jobs actually pay the most?

🛠️ What skills do employers really want?

🧠 Which skills are worth investing your time in learning?

SQL queries? Check them out here : [SQL_queries folder](/SQL_queries/)



# Background
How This Project Was Born
It started with a simple, frustrating question during a late-night job search session 🌙:

"I know I want to work in data — but where do I even start?"

Like many aspiring data professionals in India, I found myself drowning in job listings with wildly different requirements — some asking for Python, some for SQL, some for tools I'd never even heard of. Salaries were either hidden or all over the place. It felt impossible to figure out what skills to focus on or which roles were actually worth pursuing. 😤

## 🇮🇳 Why India Specifically?
Most job market analyses I came across online were heavily focused on US or European markets. The advice was great — but it didn't always translate to the Indian context, where:

🏢 The top hiring companies are different
💵 Salary ranges look completely different
🛠️ Skill preferences can vary based on the local industry landscape
📍 Location plays a huge role (Bangalore vs. Mumbai vs. remote, etc.)

I wanted insights that were relevant to me and people like me — students, early-career professionals, and career switchers navigating the Indian data job market. 🎯
## 🚀 What I Set Out To Do

With that motivation, I started building this project around 5 key questions that I genuinely wanted answers to:

1.Where is the real money in data roles in India?

2.What skills do top-paying jobs actually demand?

3.What skills are employers asking for the most?

4.Which skills command the highest salaries?

5.What's the smartest skill to learn next — high demand and high pay?



# Tools I Used
To carry out this analysis end-to-end, I used a focused set of tools that kept my workflow clean, efficient, and reproducible:


**🗄️ SQL** — The backbone of the entire project. Used to write all queries, filter data, join tables, aggregate results, and extract meaningful insights from raw job posting data. Every question in this analysis was answered through structured SQL logic.

**🐘 PostgreSQL** — The relational database management system used to store and manage the dataset. Chosen for its reliability, rich feature set, and excellent support for analytical queries like window functions, CTEs, and aggregations.

**💻 Visual Studio Code** — My primary environment for writing, organizing, and executing SQL queries. With extensions like the PostgreSQL client, VS Code made it easy to manage multiple query files, review results inline, and keep the project structured and readable.

**🐙 Git** — Used for version control throughout the project. Every meaningful change, new query, and update was committed with clear messages — making it easy to track progress and roll back if needed.

**🌐 GitHub** — Used to host the project publicly and share my work and findings with others. GitHub also served as a lightweight project tracker, helping me stay organized and document the analysis as it evolved.



# The Analysis

### What are the Top Paying Jobs?
🏆 GSK tops the chart at $204K — significantly ahead of the pack, showing that pharma/healthcare companies are willing to pay a serious premium for Principal-level data science talent.

🏢 MNCs dominate the top 10 — Shell, Micron, Target, Gartner, KONE — all global giants. Homegrown Indian startups are largely absent from the top-paying bracket.
💰 $162K–$170K is the sweet spot — 7 out of 10 roles cluster in this range, suggesting a salary ceiling that most senior Data Scientist roles in India bump up against.

📅 Late 2023 was peak hiring season — the majority of postings are from October–December 2023, pointing to Q4 as the most active period for high-paying data roles in India.
```sql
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
```

*The table lists the top 10 highest paying data science roles in India, with salaries ranging from $162,500 to $204,381 across major global companies like GSK, Shell, Micron Technology, Target, and Gartner. GSK's Principal Data Scientist role stands out as a clear outlier at $204,381 — nearly $34K ahead of the rest of the pack. The remaining 9 roles cluster tightly between $162,500 and $170,575, suggesting a well-defined salary ceiling for senior Data Scientist positions in the Indian market.*
| Rank | Job ID | Job Title | Company | Location | Type | Avg Salary (USD) | Posted Date |
|------|--------|-----------|---------|----------|------|-----------------|-------------|
| 🥇 1 | 155009 | Principal Data Scientist | GSK | India | Full-time | $204,381 | Nov 07, 2023 |
| 🥈 2 | 562667 | Staff Engineer - Data Scientist | Micron Technology | India | Full-time | $170,575 | Nov 14, 2023 |
| 🥉 3 | 119328 | Data Scientist | KONE | India | Full-time | $170,575 | Nov 01, 2023 |
|  4 | 176045 | Data Scientist - Retail / Mobility | Shell | India | Full-time | $170,575 | Oct 30, 2023 |
|  5 | 1794403 | Data Scientist (all genders) | HRS | India | Full-time | $170,500 | Dec 09, 2023 |
|  6 | 234792 | AI Data Scientist | Shell | India | Full-time | $170,500 | Nov 22, 2023 |
|  7 | 541783 | Sr Data Scientist | Target | India | Full-time | $170,000 | Dec 22, 2023 |
|  8 | 69694 | Head of Data Science, Analytics and BI | Carousell Group | India | Full-time | $166,420 | Jul 25, 2023 |
|  9 | 1472866 | Data Scientist (all genders) | HRS | India | Full-time | $162,500 | Dec 20, 2023 |
|  10 | 860247 | Data Scientist | Gartner | India | Full-time | $162,500 | Dec 23, 2023 |


### What are the Top Paying Roles?
🐍 Python is the universal skill — appears in 8 out of 9 top-paying roles, making it the single most critical skill across all high-salary data jobs in India.

🗄️ SQL remains a core requirement — shows up in 5 roles including Micron, KONE, Target, Carousell and HRS, confirming it's still non-negotiable even at senior levels.
☁️ Cloud trio dominates — AWS, Azure and GCP frequently appear together, especially in HRS roles, suggesting cloud-native data professionals are heavily rewarded.

🤖 ML frameworks signal seniority — TensorFlow, PyTorch, Keras and Scikit-learn appear in the more specialized, higher-level roles like Carousell's Head of Data Science and Gartner's Data Scientist.

🏢 HRS hires the most broadly — their two postings combined require the widest skill set including SQL, Python, R, Azure, AWS, GCP, BigQuery, Airflow, Kubernetes and Docker.
```sql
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
```

![Top paying roles](image\top_paying_roles_salary.png)
***The graph highlights the top paying Data Scientist roles in India, with salaries tightly clustered between $162,500 and $170,575 across major MNCs like Micron Technology, Shell, KONE, HRS, Target, Carousell, and Gartner. Three roles at Micron, KONE, and Shell share the highest salary of $170,575, while most other roles sit just marginally below. The narrow salary range across all roles suggests a well-defined compensation ceiling for senior data science positions in the Indian market.***

### What are the Most Demanded Skills?
🏆 SQL and Python are the undisputed kings — with 1,754 and 1,700 job mentions respectively, they dwarf every other skill by a massive margin, appearing in nearly double the postings of the third-ranked skill Excel (967).

📊 Visualization tools are highly valued — Tableau (845) and Power BI (580) together account for 1,425 job mentions, confirming that the ability to present data visually is a core expectation in the Indian market.

☁️ Cloud is becoming mainstream — AWS (441) and Azure (402) breaking into the top 10 signals that cloud literacy is no longer optional for data professionals in India.

📉 Demand drops sharply after the top 2 — there's a steep fall from Python (1,700) to Excel (967), suggesting the market is heavily concentrated around just two core skills.
```sql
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
```
> Top 10 most frequently requested skills across all Data Analyst & Data Scientist job postings in India.

| Rank | Skill | Job Count | Category |
|------|-------|-----------|----------|
| 🥇 1 | SQL | 1,754 | Core / Analytics |
| 🥈 2 | Python | 1,700 | Core / Analytics |
| 🥉 3 | Excel | 967 | BI / Reporting |
| 4 | Tableau | 845 | BI / Reporting |
| 5 | R | 768 | Core / Analytics |
| 6 | Power BI | 580 | BI / Reporting |
| 7 | SAS | 474 | Core / Analytics |
| 8 | AWS | 441 | Cloud / DevOps |
| 9 | Azure | 402 | Cloud / DevOps |
| 10 | Spark | 358 | Cloud / DevOps |

### What are the Top Paying Skills?
🏆 RedHat tops the salary chart at $189,500 — a surprising leader, signalling that enterprise Linux and infrastructure expertise commands exceptional pay even in data roles.

💡 Niche and emerging skills dominate the top — Elixir, Lua, Solidity, and Haskell are not mainstream data tools, yet they command $157K–$170K+ salaries, showing that rare, specialized skills fetch a serious premium.

🤖 AI/ML tools represent the sweet spot — Hugging Face ($157K), PyTorch ($145K), MXNet ($145K), and Theano ($151K) offer strong salaries while being far more relevant and learnable for data professionals than niche languages.

📉 Even the lowest skill here pays well — Airflow at $142K sits at the bottom of this list, yet that's still a very strong salary, confirming that any specialization beyond core tools pays handsomely in India's data market.
```sql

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
```
![Top paying skills](image\top_paying_skills_salary.png)
***The chart reveals that niche and specialized skills like RedHat, Elixir, Lua, and Solidity command the highest salaries ($168K–$189K) in India's data job market, despite not being mainstream data tools. AI/ML frameworks like Hugging Face, PyTorch, and Theano sit in the mid-tier ($145K–$157K), offering strong pay while being far more relevant and practical for data professionals to learn. Notably, even the lowest-ranked skill Airflow pays $142K, confirming that any specialization beyond the basics delivers strong financial returns in India's data market.***
### 🎯 What Are the Optimal Skills to Learn?


Skills that are both high in demand AND high in salary — the sweet spot for career growth.
If you're early in your data career — or even mid-level and thinking about your next move — it's easy to fall into the trap of just learning whatever is trending on LinkedIn or YouTube. 📱 But trending doesn't always mean valuable, and valuable doesn't always mean in demand.
That's exactly the gap this analysis tries to close. 🎯

```sql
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
```
**Here's the breakdown of top Data Analyst and Scientiest jobs in Indian job market:**

Point 1 — Python & SQL as the high-demand baseline

Point 2 — Cloud tools as the salary premium layer

Point 3 — Databricks/Spark/Shell as the top-earning niche

Point 4 — Tableau vs Power BI comparison since both appeared in your data

![Optimal Skills Chart](image\optimal_skills_bar.png)
***This chart visualizes the top skills required for Data Analyst and Data Scientist roles in India, comparing how frequently each skill appears in job postings (blue line) against the average salary it commands (green bars). It helps identify the optimal skills to learn — ones that balance high demand with strong earning potential.***

# What I Learned 
This project was far more than just writing SQL queries — it pushed me to think analytically, structure complex logic, and extract meaningful stories from raw data. Here are the key things I took away:


**🔧 Complex Query Crafting** — Writing queries for this project went well beyond basic SELECT statements. I worked extensively with CTEs (Common Table Expressions) to break down multi-step logic into readable, reusable blocks, used subqueries to filter and rank data dynamically, and applied window functions like ROW_NUMBER() and RANK() to identify top-paying jobs without losing the broader dataset context. Each query had a purpose — and crafting them precisely to answer a specific business question sharpened my ability to think in SQL.

**📊 Data Aggregation** — A huge part of this analysis relied on aggregating raw job posting data into meaningful summaries. I used GROUP BY, COUNT(), AVG(), and SUM() extensively to collapse thousands of rows into digestible insights — like the average salary per skill or the frequency of skill mentions across postings. Learning how to aggregate correctly — especially when joining multiple tables — taught me how small mistakes in grouping logic can completely distort your results.

**🧙 Analytical Wizardry** — Beyond the technical SQL, this project taught me how to think like an analyst. That means knowing which question to ask, how to frame it as a query, and what the result actually means in context. Spotting patterns like cloud skills being low in demand but high in pay, or Excel being widely required but salary-capped — those insights don't come from a query alone. They come from reading the data critically, cross-referencing results, and connecting the dots between multiple findings.



# Conclusion
This project started as a personal curiosity — a late-night frustration with the overwhelming and often contradictory advice around breaking into the data field in India. What it turned into was a structured, data-backed deep dive into the Indian data job market that answered the questions I actually cared about.

🔑 Key Takeaways
After analyzing hundreds of job postings for Data Analyst and Data Scientist roles across India, here is what the data clearly tells us:

🐍 Python and SQL are non-negotiable — They dominate in demand with 17 and 16 job mentions respectively. If you are starting out, these two skills are your foundation and there is no getting around them.

☁️ Cloud skills are the salary multipliers — Tools like Databricks, Spark, Kubernetes, and AWS sit at the top of the salary chart, pushing average pay well above $160K. They are not the most commonly asked for, but employers who need them are willing to pay a serious premium.

🤖 ML frameworks elevate your profile — TensorFlow, PyTorch, and Keras sit at a strong intersection of decent demand and high pay, making them the smartest next step once you have the core skills locked in.

📊 Excel and Power BI are table stakes, not differentiators — Widely required but salary-capped, these tools will get you in the door but won't set you apart or push your earnings significantly higher.

🎯 The optimal path is clear — Start with Python and SQL, layer in cloud tools like AWS or Azure, and build toward ML frameworks. That progression moves you from employable to highly paid in the Indian data market.


💭 Final Thoughts
This project taught me that the data job market rewards specificity. The candidates who stand out are not the ones who know a little of everything — they are the ones who have a rock-solid foundation and a high-value specialization on top of it. The insights from this analysis gave me a clear, prioritized roadmap for my own learning — and I hope it does the same for you.
The best career move is an informed one. 📈

## Closing Thoughts
This project has been an incredible learning journey that went far beyond just querying a database. Working through each of the five analytical questions significantly enhanced my SQL skills — from writing basic SELECT statements to crafting complex CTEs, window functions, and multi-table joins with confidence. Every query pushed me to think more precisely and structure my logic more clearly than before.

Beyond the technical growth, this project provided genuinely valuable insights into the Indian data job market that I couldn't have found by reading blog posts or scrolling through job portals. The data told a clear, honest story — and learning to extract and interpret that story was as rewarding as building the queries themselves.

Perhaps most importantly, this project served as a practical guide for skill development. Knowing that Python and SQL dominate demand, that cloud tools like AWS and Azure command premium salaries, and that niche skills like RedHat and Elixir sit at the very top of the pay scale — these are not just interesting facts, they are actionable insights that can directly shape what I learn next and how I position myself in the job market.

This analysis also reinforced the value of letting data drive decisions rather than relying on assumptions or trends. The Indian data market has its own unique patterns, salary bands, and skill preferences — and understanding them through first-hand analysis feels far more meaningful than taking someone else's word for it.

If you are a fellow data enthusiast, aspiring analyst, or someone navigating a career switch into data, I hope this project serves as both inspiration and a practical reference. The job market rewards those who are prepared — and preparation starts with understanding the data. 🚀
