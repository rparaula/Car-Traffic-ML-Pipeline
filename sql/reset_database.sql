-- 999_reset_dev_database.sql
-- WARNING: This deletes all project schemas and data.
-- Use only for local development.

DROP SCHEMA IF EXISTS features CASCADE;
DROP SCHEMA IF EXISTS core CASCADE;
DROP SCHEMA IF EXISTS staging CASCADE;
DROP SCHEMA IF EXISTS raw CASCADE;

CREATE SCHEMA raw;
CREATE SCHEMA staging;
CREATE SCHEMA core;
CREATE SCHEMA features;