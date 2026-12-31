CREATE PROCEDURE dbo.usp_load_territory_summary
AS
BEGIN
    DELETE FROM dbo.territory_summary;
    INSERT INTO dbo.territory_summary
    SELECT SalesTerritory, Cities, Population, GETDATE()
    FROM dbo.vw_city_by_territory;
END;

GO