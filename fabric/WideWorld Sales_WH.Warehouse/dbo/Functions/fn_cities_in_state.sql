CREATE FUNCTION dbo.fn_cities_in_state (@State VARCHAR(100))
RETURNS TABLE
AS
RETURN (
    SELECT City, LatestRecordedPopulation
    FROM dbo.dim_city_clean
    WHERE StateProvince = @State
);

GO