# COVID-19 SQL Practice Project  

This repository provides a **COVID-19 dataset** (`CovidDeaths.csv`) and a set of **15 SQL practice queries** for data analysis.  

The queries are organized and cover a wide range of SQL concepts including filtering, aggregation, grouping, subqueries, and window functions.  

---

## Dataset Overview
The dataset contains global COVID-19 statistics with **59 columns**, including:
- Country/region details (`continent`, `location`, `date`, `population`)  
- COVID-19 cases and deaths (`total_cases`, `new_cases`, `total_deaths`, `new_deaths`)  
- Testing and vaccination data (`total_tests`, `people_vaccinated`, `people_fully_vaccinated`)  
- Demographics (`median_age`, `gdp_per_capita`, `life_expectancy`)  

---

## Problem Statements  

1. Show the first 10 rows from the dataset.  
2. List all distinct countries (`location`).  
3. Find total cases and total deaths for **India**.  
4. Get all records where `new_cases` > 100,000.  
5. Show the total cases reported on `2021-01-01` for all countries.  
6. Find the **top 5 countries** with the highest `total_cases`.  
7. Calculate the **average new cases per day** for the USA.  
8. Find the **total deaths per continent**.  
9. Show the **10 countries with the highest population**.  
10. Get the **country and date** when it crossed **1 million total cases** for the first time.  
11. For each continent, find the **country with the highest total deaths**.  
12. Find the **death rate** (`total_deaths / total_cases * 100`) for each country, ordered by highest.  
13. Using a window function, calculate the **running total of cases** for India by date.  
14. Find countries where more than **50% of the population got fully vaccinated**.  
15. For each country, find the **date with the highest daily new_cases**.  


---

## Skills Practiced
- SELECT and WHERE clauses  
- Aggregation (SUM, AVG, MAX, MIN)  
- GROUP BY and HAVING  
- ORDER BY with LIMIT  
- Subqueries and correlated subqueries  
- Window functions (running totals)  

---

Author & Contact

**Abhinav Bharti**

Email: abhinav.b1335@gmail.com
