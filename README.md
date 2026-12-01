# US Flights dbt

Companion code for the Dev Forge course **dbt by the Docs: US Flights with DuckDB and Postgres**.

Each lesson walks one section of the dbt docs (docs.getdbt.com, version menu on 1.12), then builds it in
[Rosetta DBT Studio](https://rosettadb.io/download-dbtstudio.html). One commit per lesson, tagged `ep-NN-slug`:
check out a tag to get the code exactly as it is at the end of that lesson.

| Target | Database | Used for |
|---|---|---|
| dev (default) | DuckDB file | building and testing while you work |
| prod | Postgres | the shared, finished tables |

Data: US domestic flights (BTS on-time performance), airports, the FAA aircraft register and NOAA daily weather,
January 2023 to November 2024. The data never goes into git; scripts download it.

## Lessons

- **Lesson 0 · Introduction**: the course, the data and the tools. No code yet.
- **Lesson 1 · What is dbt**: dbt v1 and v2, ELT, and what dbt does for you. No code yet.
- **Lesson 2 · Install dbt and Rosetta DBT Studio**: Studio's setup, the two adapters, Postgres. See `setup/INSTALL.md`.
- **Lesson 3 · profiles.yml and a DuckDB project**: the `us_flights` project as Rosetta DBT Studio creates it, with
  the DuckDB connection `us_flights_dev`. Studio writes `profiles.yml` into the project folder with an absolute
  path; yours will show your own projects folder.
- **Lesson 4 · Environments: Postgres as prod**: a `prod` target on Postgres (database `us_flights`, schema
  `analytics`). Create the user and database with `setup/postgres.sql`, copy `.env.example` to `.env`, then
  `dbt debug --target prod`.
