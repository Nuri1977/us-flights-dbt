-- Lesson 4: a login and a database for dbt. Run as the postgres user, e.g.
--   sudo -u postgres psql -f setup/postgres.sql        (Linux)
--   psql -U postgres -f setup/postgres.sql             (macOS Postgres.app, Windows EDB)
-- Pick your own password, and put the same one in .env as DBT_PG_PASSWORD.
create role dbt_user login password 'change-me';
create database us_flights owner dbt_user;
