# Install (Lesson 2)

## Rosetta DBT Studio 1.7.9

Download: https://rosettadb.io/download-dbtstudio.html

- **macOS**: Mac ARM64 (Apple silicon) or Mac Intel. Open the .dmg, drag Studio onto Applications, confirm the first-launch prompt.
- **Windows**: run the .exe installer, start Studio from the Start menu.
- **Linux**: `sudo apt install ./Rosetta-DBT-Studio-1.7.9-amd64.deb` (or the .rpm).

First-run setup: dbt 1.x, version 1.12.7, adapters **dbt-duckdb** and **dbt-postgres**, no optional tools.
Studio installs its own Python 3.10.17 and virtual environment; your system Python is not touched.

## The docs way (without Studio)

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install dbt-duckdb dbt-postgres
```

Installing an adapter installs dbt-core with it.

## Postgres

- **macOS**: Postgres.app (postgresapp.com), Initialize; port 5432.
- **Windows**: EDB installer from postgresql.org; set the postgres password; port 5432.
- **Linux**: `sudo apt install postgresql`.

The user and database for dbt are created in Lesson 4 (`setup/postgres.sql`).
