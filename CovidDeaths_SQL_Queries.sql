-- SQL Queries on CovidDeaths Dataset


-- 1. Show the first 10 rows from the dataset
SELECT *
FROM CovidDeaths
LIMIT 10;

-- 2. List all distinct countries (location)
SELECT DISTINCT location
FROM CovidDeaths
ORDER BY location;

-- 3. Find total cases and total deaths for India
SELECT location, MAX(total_cases) AS total_cases, MAX(total_deaths) AS total_deaths
FROM CovidDeaths
WHERE location = 'India';

-- 4. Get all records where new_cases > 100000
SELECT *
FROM CovidDeaths
WHERE new_cases > 100000;

-- 5. Show the total cases reported on 2021-01-01 for all countries
SELECT location, total_cases
FROM CovidDeaths
WHERE date = '2021-01-01';



-- 6. Find the top 5 countries with the highest total_cases
SELECT location, MAX(total_cases) AS highest_cases
FROM CovidDeaths
GROUP BY location
ORDER BY highest_cases DESC
LIMIT 5;

-- 7. Calculate the average new cases per day for USA
SELECT location, AVG(new_cases) AS avg_new_cases
FROM CovidDeaths
WHERE location = 'United States';

-- 8. Find the total deaths per continent
SELECT continent, MAX(total_deaths) AS total_deaths
FROM CovidDeaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY total_deaths DESC;

-- 9. Show the 10 countries with the highest population
SELECT location, MAX(population) AS population
FROM CovidDeaths
GROUP BY location
ORDER BY population DESC
LIMIT 10;

-- 10. Get the country and date when it crossed 1 million total cases for the first time
SELECT location, MIN(date) AS first_million_date
FROM CovidDeaths
WHERE total_cases >= 1000000
GROUP BY location;



-- 11. For each continent, find the country with the highest total deaths
SELECT t1.continent, t1.location, t1.total_deaths
FROM CovidDeaths t1
WHERE t1.total_deaths = (
    SELECT MAX(t2.total_deaths)
    FROM CovidDeaths t2
    WHERE t2.continent = t1.continent
)
AND t1.continent IS NOT NULL;

-- 12. Find the death rate for each country, ordered by highest
SELECT location,
       MAX(total_cases) AS total_cases,
       MAX(total_deaths) AS total_deaths,
       (MAX(total_deaths) / MAX(total_cases)) * 100 AS death_rate
FROM CovidDeaths
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY death_rate DESC;

-- 13. Running total of cases for India by date
SELECT date,
       location,
       SUM(new_cases) OVER (PARTITION BY location ORDER BY date) AS running_total_cases
FROM CovidDeaths
WHERE location = 'India'
ORDER BY date;

-- 14. Find countries where more than 50% of population got fully vaccinated
SELECT location,
       MAX(people_fully_vaccinated) AS fully_vaccinated,
       MAX(population) AS population,
       (MAX(people_fully_vaccinated) / MAX(population)) * 100 AS vaccination_rate
FROM CovidDeaths
GROUP BY location
HAVING vaccination_rate > 50
ORDER BY vaccination_rate DESC;

-- 15. For each country, find the date with the highest daily new_cases
SELECT t1.location, t1.date, t1.new_cases
FROM CovidDeaths t1
WHERE t1.new_cases = (
    SELECT MAX(t2.new_cases)
    FROM CovidDeaths t2
    WHERE t2.location = t1.location
)
ORDER BY t1.new_cases DESC;
