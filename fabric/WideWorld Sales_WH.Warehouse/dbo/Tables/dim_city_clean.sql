CREATE TABLE [dbo].[dim_city_clean] (
    [CityKey]                  BIGINT                                                          NULL,
    [WWICityID]                BIGINT                                                          NULL,
    [City]                     VARCHAR (8000) MASKED WITH (FUNCTION = 'partial(1, "XXXX", 0)') NULL,
    [StateProvince]            VARCHAR (8000)                                                  NULL,
    [Country]                  VARCHAR (8000)                                                  NULL,
    [Continent]                VARCHAR (8000)                                                  NULL,
    [SalesTerritory]           VARCHAR (8000)                                                  NULL,
    [Region]                   VARCHAR (8000)                                                  NULL,
    [Subregion]                VARCHAR (8000)                                                  NULL,
    [Location]                 VARCHAR (8000)                                                  NULL,
    [LatestRecordedPopulation] BIGINT                                                          NULL,
    [ValidFrom]                DATE                                                            NULL,
    [ValidTo]                  DATE                                                            NULL,
    [LineageKey]               BIGINT                                                          NULL
);


GO