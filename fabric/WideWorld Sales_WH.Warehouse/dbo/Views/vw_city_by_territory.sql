CREATE VIEW dbo.vw_city_by_territory AS
SELECT SalesTerritory,
       COUNT(*) AS Cities,
       SUM(CAST(LatestRecordedPopulation AS BIGINT)) AS Population
FROM dbo.dim_city_clean
GROUP BY SalesTerritory;

GO