# End-to-end analytics on Microsoft Fabric

A hands-on project built in two days (Dec 30 to 31, 2026) while preparing for the Microsoft DP-600 exam (Fabric Analytics Engineer Associate). It covers ingestion, transformation, a warehouse, layered security, a Direct Lake semantic model, real-time analytics with KQL, and CI/CD with a deployment pipeline and Git.

Data: Microsoft's sample datasets in Fabric (NYC taxi trips in the warehouse, Wide World Importers cities in the lakehouse).

## Architecture

```
Copy job ──> Lakehouse (WWI_LH) ──> Dataflow Gen2 ──> Warehouse ──> Direct Lake model ──> Report
                 │                                       │              (TaxiModel)
                 └── OneLake shortcuts ─────────────────┘
Eventhouse (KQL database) <── OneLake shortcut to the lakehouse

Dev workspace ──> Deployment pipeline ──> Test workspace
      └── Git integration (this repository)
```

## What I built

1. **Ingestion.** A Copy job loaded 116,295 city rows into a schema-enabled lakehouse. A table shortcut reads a warehouse table without copying it.
2. **Transformation and orchestration.** A Dataflow Gen2 removes duplicates, cleans values and sets types (116,295 rows to 37,941), then writes to the warehouse. A data pipeline runs the dataflow and then a stored procedure, linked on success, on a daily schedule in local time.
3. **Warehouse.** A view, an inline table-valued function and an idempotent stored procedure (delete and insert) that builds a territory summary.
4. **Security.** Row-level security with a security policy and predicate function, column-level security with GRANT and DENY, and dynamic data masking. I tested how admin roles and missing mappings change what a user sees.
5. **Semantic model.** A Direct Lake model with measures, an inactive relationship used through USERELATIONSHIP, RANKX with Skip and Dense ties, a calculation group with a dynamic format string, and a model RLS role. I moved the model to a fixed-identity cloud connection so the role could be tested; it then showed 2,000 of 10,000 trips.
6. **Real-time analytics.** An eventhouse with a KQL database, a OneLake shortcut queried with external_table(), a table created with .set (116,295 rows stored in about a quarter of the original size), summarize queries, and SQL translated to KQL with explain.
7. **CI/CD.** A deployment pipeline from Dev to Test (including what a deployment does and does not copy, and deployment rules), and Git integration with GitHub: the workspace items in the `fabric/` folder of this repository, a committed change, and a feature workspace branched out from the main branch.

## Repository layout

- `fabric/` – item definitions committed by Fabric Git integration (semantic model as TMDL, report, pipeline, dataflow, copy job, lakehouse, eventhouse, KQL database).
- `images/` – screenshots of the working solution.

## Screenshots

**Copy job:** Wide World Importers sample data copied into the lakehouse.
![Copy job run](images/copy-job-run.png)

**Daily Load pipeline:** the dataflow runs first, then the stored procedure, linked on success.
![Daily Load pipeline](images/pipeline.png)

**Model RLS test:** viewing the report as the One County role shows 2,000 of 10,000 trips, with the calculation group items beside it.
![Model RLS test](images/rls-test.png)

**Eventhouse:** the WWI_EH KQL database with the CityKQL table and the dimension_city shortcut.
![Eventhouse overview](images/eventhouse-overview.png)
![CityKQL table](images/kql-table.png)
![dimension_city shortcut](images/kql-shortcut.png)

**KQL query:** population summed by sales territory, top 3.
![KQL query result](images/kql-query.png)

**Deployment pipeline:** Development deployed to Test.
![Deployment pipeline](images/deployment-pipeline.png)

**Git integration:** a change made in the WWI-Feature workspace, merged into master through a pull request.
![Git pull request](images/git-pull-request.png)

## Skills

Microsoft Fabric · Lakehouse · Data Warehouse (T-SQL) · Dataflow Gen2 · Data pipelines · Direct Lake · DAX · Row-level and column-level security · KQL · Deployment pipelines · Git integration
