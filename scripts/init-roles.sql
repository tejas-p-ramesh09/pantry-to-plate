\set ON_ERROR_STOP on
\set app_password `cat /run/secrets/app_password`
\set migration_password `cat /run/secrets/migration_password`
BEGIN;
SELECT length(:'app_password') > 0 AND length(:'migration_password') > 0
    AND :'app_password' <> :'migration_password' AS valid_passwords \gset
\if :valid_passwords
\else
    DO $$ BEGIN RAISE EXCEPTION 'Provide distinct nonempty role passwords'; END $$;
\endif

SELECT 'CREATE ROLE pantry_migrator LOGIN'
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'pantry_migrator') \gexec
SELECT 'CREATE ROLE pantry_app LOGIN'
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'pantry_app') \gexec
ALTER ROLE pantry_migrator PASSWORD :'migration_password';
ALTER ROLE pantry_app PASSWORD :'app_password';

REVOKE ALL ON DATABASE pantry FROM PUBLIC;
GRANT CONNECT ON DATABASE pantry TO pantry_migrator, pantry_app;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE, CREATE ON SCHEMA public TO pantry_migrator;
GRANT USAGE ON SCHEMA public TO pantry_app;
ALTER DEFAULT PRIVILEGES FOR ROLE pantry_migrator IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO pantry_app;
ALTER DEFAULT PRIVILEGES FOR ROLE pantry_migrator IN SCHEMA public
    GRANT USAGE ON SEQUENCES TO pantry_app;
COMMIT;
