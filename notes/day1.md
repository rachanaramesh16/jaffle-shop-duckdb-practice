## Day 1 - dbt project files

- dbt_project.yml: This is the projects control file. It is read on the first run. It contains the project name, file locations, and how should models be built by default. It also contains the link to profiles.yml. 
- profiles.yml: This file contains the connection string to the database. with named targets like dev and prod. The profile name must match the one provided in the dbt_project.yml
- models/: This is the transformation layer. Each .sql file is a model. select statement that dbt turns into a view or a table. object name becomes table name for eg: customers.sql becomes a table or view called customers. ref() links models into a DAG. YAML files beside them hold tests and docs. staging cleans the raw data and final holds the business logic. 
- seeds/: Each csv is a table. the are loaded as part of dbt build. Good for small static data that rarely changes like postcodes, status codes etc
- targets/: dbt output folder. dbt writes compiled sql here. Never Edit it. Never commit it. dbt clean removes it. 


## Key commands

- dbt debug: Health check of the config files and the database connection. Builds nothing.
- dbt build: Seeds, models, snapshots and tests in DAG order. Skips anything downstream of a failure.
- dbt clean: Deletes generated folders (target/) to clear stale cache. safe, builds nothing.

## Problems I fixed today:
- 