CREATE SECURITY POLICY [sec].[TerritoryPolicy]
    ADD FILTER PREDICATE [sec].[fn_territory_filter]([SalesTerritory]) ON [dbo].[dim_city_clean]
    WITH (STATE = OFF);


GO