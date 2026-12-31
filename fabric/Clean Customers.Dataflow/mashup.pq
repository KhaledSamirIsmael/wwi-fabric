[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "dimension_city_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared dimension_city = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "753a2ab0-ac09-40e5-aed8-f0e4b4990725"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f3c64c1d-fa8f-46bb-a8eb-922cd040c87b"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "dimension_city", ItemKind = "Table"]}[Data],
  #"Removed duplicates" = Table.Distinct(#"Navigation 2", {"WWICityID"}),
  #"Replaced value" = Table.ReplaceValue(#"Removed duplicates", "N/A", "Unknown", Replacer.ReplaceText, {"Subregion"}),
  #"Changed column type" = Table.TransformColumnTypes(#"Replaced value", {{"ValidFrom", type date}, {"ValidTo", type date}}, "ar-SA")
in
  #"Changed column type";
shared dimension_city_DataDestination = let
  Pattern = Fabric.Warehouse([HierarchicalNavigation = true, CreateNavigationProperties = false]),
  Navigation_1 = Pattern{[workspaceId = "753a2ab0-ac09-40e5-aed8-f0e4b4990725"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "9e878866-c908-4008-8ab7-9eb398c2cf12"]}[Data],
  Navigation_3 = Navigation_2{[Schema = "dbo"]}[Data],
  TableNavigation = Navigation_3{[Name = "dim_city_clean"]}?[Data]?
in
  TableNavigation;
