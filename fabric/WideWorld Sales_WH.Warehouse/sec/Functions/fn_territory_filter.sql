CREATE FUNCTION sec.fn_territory_filter (@SalesTerritory AS VARCHAR(100))
RETURNS TABLE
WITH SCHEMABINDING
AS
RETURN SELECT 1 AS allowed
FROM sec.territory_access a
WHERE a.SalesTerritory = @SalesTerritory
  AND a.UserName = USER_NAME();

GO