-- Запуск актуального набора данных SWU.
-- Выполнять через psql: psql -f MiniHttpServer/Application/Database/Sql/PopulateDatabase.sql
\set
ON_ERROR_STOP on
\ir ../seed_swu_cards.sql
