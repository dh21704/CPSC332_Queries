-- Daniel Hernandez
-- 1
-- Countries with a higher average GNP than the global average
SELECT c.Name AS Country, c.GNP
FROM Country c
WHERE c.GNP > (
	Select AVG(GNP)
    FROM Country
)
ORDER BY c.GNP DESC;

-- Daniel Hernandez
-- 2
-- Correlation between GNP and Life Expectancy in Countries
SELECT c.Name AS Country, c.GNP, c.LifeExpectancy
FROM Country c
WHERE c.GNP > (
	SELECT AVG(GNP)
    FROM Country
)
	AND c.LifeExpectancy >(
    SELECT AVG(LifeExpectancy)
    FROM Country
    WHERE LifeExpectancy IS NOT NULL
)
ORDER BY c.GNP DESC;

-- Daniel Hernandez
-- 3
-- Top 5 cities with highest GNP per capita
SELECT ci.Name AS City, c.Name AS Country, (c.GNP / ci.Population) AS GNPPerCapita
FROM City ci
JOIN Country c ON ci.CountryCode = c.Code
ORDER BY GNPPerCapita DESC
LIMIT 5;

-- Daniel Hernandez
-- 4
-- Countries with an average air quality greater than the global average

SELECT c.Name AS Country, AVG(p.air_quality_index) AS AvgAirQualityIndex
FROM Country c
JOIN Pollution p ON c.Code = p.country_code
GROUP BY c.Name
HAVING AVG(p.air_quality_index) > (
    SELECT AVG(air_quality_index)
    FROM Pollution
)
ORDER BY AvgAirQualityIndex DESC;


-- Daniel Hernandez
-- 5
-- Countries with teh most common exercise types by country
SELECT c.Name AS Country, AVG(p.waste_per_capita) AS AvgWastePerCapita
FROM Country c
JOIN Pollution p ON c.Code = p.country_code
GROUP BY c.Name
HAVING AVG(p.waste_per_capita) > (
    SELECT AVG(waste_per_capita)
    FROM Pollution
)
ORDER BY AvgWastePerCapita DESC;
