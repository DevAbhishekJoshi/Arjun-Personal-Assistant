--
-- PostgreSQL database cluster dump
--

\restrict bWYUqpa4cfstiPYZ0YCgdSvzkW9H12LjaD4DuBvFDzxAUXx8bBvpDC0eujPV5b6

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE anon;
ALTER ROLE anon WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE authenticated;
ALTER ROLE authenticated WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE authenticator;
ALTER ROLE authenticator WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE dashboard_user;
ALTER ROLE dashboard_user WITH NOSUPERUSER INHERIT CREATEROLE CREATEDB NOLOGIN REPLICATION NOBYPASSRLS;
CREATE ROLE pgbouncer;
ALTER ROLE pgbouncer WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE postgres;
ALTER ROLE postgres WITH NOSUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE service_role;
ALTER ROLE service_role WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION BYPASSRLS;
CREATE ROLE supabase_admin;
ALTER ROLE supabase_admin WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE supabase_auth_admin;
ALTER ROLE supabase_auth_admin WITH NOSUPERUSER NOINHERIT CREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE supabase_etl_admin;
ALTER ROLE supabase_etl_admin WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN REPLICATION NOBYPASSRLS;
CREATE ROLE supabase_read_only_user;
ALTER ROLE supabase_read_only_user WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION BYPASSRLS;
CREATE ROLE supabase_realtime_admin;
ALTER ROLE supabase_realtime_admin WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE supabase_replication_admin;
ALTER ROLE supabase_replication_admin WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN REPLICATION NOBYPASSRLS;
CREATE ROLE supabase_storage_admin;
ALTER ROLE supabase_storage_admin WITH NOSUPERUSER NOINHERIT CREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;

--
-- User Configurations
--

--
-- User Config "anon"
--

ALTER ROLE anon SET statement_timeout TO '3s';

--
-- User Config "authenticated"
--

ALTER ROLE authenticated SET statement_timeout TO '8s';

--
-- User Config "authenticator"
--

ALTER ROLE authenticator SET session_preload_libraries TO 'safeupdate';
ALTER ROLE authenticator SET statement_timeout TO '8s';
ALTER ROLE authenticator SET lock_timeout TO '8s';

--
-- User Config "postgres"
--

ALTER ROLE postgres SET search_path TO E'\\$user', 'public', 'extensions';

--
-- User Config "supabase_admin"
--

ALTER ROLE supabase_admin SET search_path TO '$user', 'public', 'auth', 'extensions';
ALTER ROLE supabase_admin SET log_statement TO 'none';

--
-- User Config "supabase_auth_admin"
--

ALTER ROLE supabase_auth_admin SET search_path TO 'auth';
ALTER ROLE supabase_auth_admin SET idle_in_transaction_session_timeout TO '60000';
ALTER ROLE supabase_auth_admin SET log_statement TO 'none';

--
-- User Config "supabase_read_only_user"
--

ALTER ROLE supabase_read_only_user SET default_transaction_read_only TO 'on';

--
-- User Config "supabase_storage_admin"
--

ALTER ROLE supabase_storage_admin SET search_path TO 'storage';
ALTER ROLE supabase_storage_admin SET log_statement TO 'none';


--
-- Role memberships
--

GRANT anon TO authenticator WITH INHERIT FALSE GRANTED BY supabase_admin;
GRANT anon TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT authenticated TO authenticator WITH INHERIT FALSE GRANTED BY supabase_admin;
GRANT authenticated TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT authenticator TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT authenticator TO supabase_storage_admin WITH INHERIT FALSE GRANTED BY supabase_admin;
GRANT pg_create_subscription TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_monitor TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_monitor TO supabase_etl_admin WITH INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_monitor TO supabase_read_only_user WITH INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_read_all_data TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_read_all_data TO supabase_etl_admin WITH INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_read_all_data TO supabase_read_only_user WITH INHERIT TRUE GRANTED BY supabase_admin;
GRANT pg_signal_backend TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT service_role TO authenticator WITH INHERIT FALSE GRANTED BY supabase_admin;
GRANT service_role TO postgres WITH ADMIN OPTION, INHERIT TRUE GRANTED BY supabase_admin;
GRANT supabase_realtime_admin TO postgres WITH INHERIT TRUE GRANTED BY supabase_admin;






\unrestrict bWYUqpa4cfstiPYZ0YCgdSvzkW9H12LjaD4DuBvFDzxAUXx8bBvpDC0eujPV5b6

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict BTNFrFCD2bygoFkdKiKIQADa6M4khTSU4PrmcwKCDDsksGbInwTUt5SeqjX9AKk

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.7 (Debian 17.7-3.pgdg12+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

\unrestrict BTNFrFCD2bygoFkdKiKIQADa6M4khTSU4PrmcwKCDDsksGbInwTUt5SeqjX9AKk

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict 5gyBGqQM7NTaUQjq6Wye2kcOHSKJZcnWgaNe9eiLDqh936fAHYamqOcJMDJ3TIm

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.7 (Debian 17.7-3.pgdg12+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_graphql; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_graphql WITH SCHEMA graphql;


--
-- Name: EXTENSION pg_graphql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_graphql IS 'pg_graphql: GraphQL support';


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: vector; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS vector WITH SCHEMA public;


--
-- Name: EXTENSION vector; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION vector IS 'vector data type and ivfflat and hnsw access methods';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
DECLARE
    func_is_graphql_resolve bool;
BEGIN
    func_is_graphql_resolve = (
        SELECT n.proname = 'resolve'
        FROM pg_event_trigger_ddl_commands() AS ev
        LEFT JOIN pg_catalog.pg_proc AS n
        ON ev.objid = n.oid
    );

    IF func_is_graphql_resolve
    THEN
        -- Update public wrapper to pass all arguments through to the pg_graphql resolve func
        DROP FUNCTION IF EXISTS graphql_public.graphql;
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language sql
        as $$
            select graphql.resolve(
                query := query,
                variables := coalesce(variables, '{}'),
                "operationName" := "operationName",
                extensions := extensions
            );
        $$;

        -- This hook executes when `graphql.resolve` is created. That is not necessarily the last
        -- function in the extension so we need to grant permissions on existing entities AND
        -- update default permissions to any others that are created after `graphql.resolve`
        grant usage on schema graphql to postgres, anon, authenticated, service_role;
        grant select on all tables in schema graphql to postgres, anon, authenticated, service_role;
        grant execute on all functions in schema graphql to postgres, anon, authenticated, service_role;
        grant all on all sequences in schema graphql to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on tables to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on functions to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on sequences to postgres, anon, authenticated, service_role;

        -- Allow postgres role to allow granting usage on graphql and graphql_public schemas to custom roles
        grant usage on schema graphql_public to postgres with grant option;
        grant usage on schema graphql to postgres with grant option;
    END IF;

END;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $_$
begin
    raise debug 'PgBouncer auth request: %', p_usename;

    return query
    select 
        rolname::text, 
        case when rolvaliduntil < now() 
            then null 
            else rolpassword::text 
        end 
    from pg_authid 
    where rolname=$1 and rolcanlogin;
end;
$_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
-- Regclass of the table e.g. public.notes
entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

-- I, U, D, T: insert, update ...
action realtime.action = (
    case wal ->> 'action'
        when 'I' then 'INSERT'
        when 'U' then 'UPDATE'
        when 'D' then 'DELETE'
        else 'ERROR'
    end
);

-- Is row level security enabled for the table
is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

subscriptions realtime.subscription[] = array_agg(subs)
    from
        realtime.subscription subs
    where
        subs.entity = entity_;

-- Subscription vars
roles regrole[] = array_agg(distinct us.claims_role::text)
    from
        unnest(subscriptions) us;

working_role regrole;
claimed_role regrole;
claims jsonb;

subscription_id uuid;
subscription_has_access bool;
visible_to_subscription_ids uuid[] = '{}';

-- structured info for wal's columns
columns realtime.wal_column[];
-- previous identity values for update/delete
old_columns realtime.wal_column[];

error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

-- Primary jsonb output for record
output jsonb;

begin
perform set_config('role', null, true);

columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'columns') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

old_columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'identity') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

for working_role in select * from unnest(roles) loop

    -- Update `is_selectable` for columns and old_columns
    columns =
        array_agg(
            (
                c.name,
                c.type_name,
                c.type_oid,
                c.value,
                c.is_pkey,
                pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
            )::realtime.wal_column
        )
        from
            unnest(columns) c;

    old_columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(old_columns) c;

    if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            -- subscriptions is already filtered by entity
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 400: Bad Request, no primary key']
        )::realtime.wal_rls;

    -- The claims role does not have SELECT permission to the primary key of entity
    elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 401: Unauthorized']
        )::realtime.wal_rls;

    else
        output = jsonb_build_object(
            'schema', wal ->> 'schema',
            'table', wal ->> 'table',
            'type', action,
            'commit_timestamp', to_char(
                ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
            ),
            'columns', (
                select
                    jsonb_agg(
                        jsonb_build_object(
                            'name', pa.attname,
                            'type', pt.typname
                        )
                        order by pa.attnum asc
                    )
                from
                    pg_attribute pa
                    join pg_type pt
                        on pa.atttypid = pt.oid
                where
                    attrelid = entity_
                    and attnum > 0
                    and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
            )
        )
        -- Add "record" key for insert and update
        || case
            when action in ('INSERT', 'UPDATE') then
                jsonb_build_object(
                    'record',
                    (
                        select
                            jsonb_object_agg(
                                -- if unchanged toast, get column name and value from old record
                                coalesce((c).name, (oc).name),
                                case
                                    when (c).name is null then (oc).value
                                    else (c).value
                                end
                            )
                        from
                            unnest(columns) c
                            full outer join unnest(old_columns) oc
                                on (c).name = (oc).name
                        where
                            coalesce((c).is_selectable, (oc).is_selectable)
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                    )
                )
            else '{}'::jsonb
        end
        -- Add "old_record" key for update and delete
        || case
            when action = 'UPDATE' then
                jsonb_build_object(
                        'old_record',
                        (
                            select jsonb_object_agg((c).name, (c).value)
                            from unnest(old_columns) c
                            where
                                (c).is_selectable
                                and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                        )
                    )
            when action = 'DELETE' then
                jsonb_build_object(
                    'old_record',
                    (
                        select jsonb_object_agg((c).name, (c).value)
                        from unnest(old_columns) c
                        where
                            (c).is_selectable
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                    )
                )
            else '{}'::jsonb
        end;

        -- Create the prepared statement
        if is_rls_enabled and action <> 'DELETE' then
            if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                deallocate walrus_rls_stmt;
            end if;
            execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
        end if;

        visible_to_subscription_ids = '{}';

        for subscription_id, claims in (
                select
                    subs.subscription_id,
                    subs.claims
                from
                    unnest(subscriptions) subs
                where
                    subs.entity = entity_
                    and subs.claims_role = working_role
                    and (
                        realtime.is_visible_through_filters(columns, subs.filters)
                        or (
                          action = 'DELETE'
                          and realtime.is_visible_through_filters(old_columns, subs.filters)
                        )
                    )
        ) loop

            if not is_rls_enabled or action = 'DELETE' then
                visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
            else
                -- Check if RLS allows the role to see the record
                perform
                    -- Trim leading and trailing quotes from working_role because set_config
                    -- doesn't recognize the role as valid if they are included
                    set_config('role', trim(both '"' from working_role::text), true),
                    set_config('request.jwt.claims', claims::text, true);

                execute 'execute walrus_rls_stmt' into subscription_has_access;

                if subscription_has_access then
                    visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
                end if;
            end if;
        end loop;

        perform set_config('role', null, true);

        return next (
            output,
            is_rls_enabled,
            visible_to_subscription_ids,
            case
                when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                else '{}'
            end
        )::realtime.wal_rls;

    end if;
end loop;

perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
    declare
      res jsonb;
    begin
      execute format('select to_jsonb(%L::'|| type_::text || ')', val)  into res;
      return res;
    end
    $$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
      /*
      Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
      */
      declare
          op_symbol text = (
              case
                  when op = 'eq' then '='
                  when op = 'neq' then '!='
                  when op = 'lt' then '<'
                  when op = 'lte' then '<='
                  when op = 'gt' then '>'
                  when op = 'gte' then '>='
                  when op = 'in' then '= any'
                  else 'UNKNOWN OP'
              end
          );
          res boolean;
      begin
          execute format(
              'select %L::'|| type_::text || ' ' || op_symbol
              || ' ( %L::'
              || (
                  case
                      when op = 'in' then type_::text || '[]'
                      else type_::text end
              )
              || ')', val_1, val_2) into res;
          return res;
      end;
      $$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql IMMUTABLE
    AS $_$
    /*
    Should the record be visible (true) or filtered out (false) after *filters* are applied
    */
        select
            -- Default to allowed when no filters present
            $2 is null -- no filters. this should not happen because subscriptions has a default
            or array_length($2, 1) is null -- array length of an empty array is null
            or bool_and(
                coalesce(
                    realtime.check_equality_op(
                        op:=f.op,
                        type_:=coalesce(
                            col.type_oid::regtype, -- null when wal2json version <= 2.4
                            col.type_name::regtype
                        ),
                        -- cast jsonb to text
                        val_1:=col.value #>> '{}',
                        val_2:=f.value
                    ),
                    false -- if null, filter does not match
                )
            )
        from
            unnest(filters) f
            join unnest(columns) col
                on f.column_name = col.name;
    $_$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS SETOF realtime.wal_rls
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
      with pub as (
        select
          concat_ws(
            ',',
            case when bool_or(pubinsert) then 'insert' else null end,
            case when bool_or(pubupdate) then 'update' else null end,
            case when bool_or(pubdelete) then 'delete' else null end
          ) as w2j_actions,
          coalesce(
            string_agg(
              realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
              ','
            ) filter (where ppt.tablename is not null and ppt.tablename not like '% %'),
            ''
          ) w2j_add_tables
        from
          pg_publication pp
          left join pg_publication_tables ppt
            on pp.pubname = ppt.pubname
        where
          pp.pubname = publication
        group by
          pp.pubname
        limit 1
      ),
      w2j as (
        select
          x.*, pub.w2j_add_tables
        from
          pub,
          pg_logical_slot_get_changes(
            slot_name, null, max_changes,
            'include-pk', 'true',
            'include-transaction', 'false',
            'include-timestamp', 'true',
            'include-type-oids', 'true',
            'format-version', '2',
            'actions', pub.w2j_actions,
            'add-tables', pub.w2j_add_tables
          ) x
      )
      select
        xyz.wal,
        xyz.is_rls_enabled,
        xyz.subscription_ids,
        xyz.errors
      from
        w2j,
        realtime.apply_rls(
          wal := w2j.data::jsonb,
          max_record_bytes := max_record_bytes
        ) xyz(wal, is_rls_enabled, subscription_ids, errors)
      where
        w2j.w2j_add_tables <> ''
        and xyz.subscription_ids[1] is not null
    $$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
      select
        (
          select string_agg('' || ch,'')
          from unnest(string_to_array(nsp.nspname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
        )
        || '.'
        || (
          select string_agg('' || ch,'')
          from unnest(string_to_array(pc.relname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
          )
      from
        pg_class pc
        join pg_namespace nsp
          on pc.relnamespace = nsp.oid
      where
        pc.oid = entity
    $$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    -- Generate a new UUID for the id
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    -- Attempt to insert the message
    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      -- Capture and notify the error
      RAISE WARNING 'ErrorSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
    /*
    Validates that the user defined filters for a subscription:
    - refer to valid columns that the claimed role may access
    - values are coercable to the correct column type
    */
    declare
        col_names text[] = coalesce(
                array_agg(c.column_name order by c.ordinal_position),
                '{}'::text[]
            )
            from
                information_schema.columns c
            where
                format('%I.%I', c.table_schema, c.table_name)::regclass = new.entity
                and pg_catalog.has_column_privilege(
                    (new.claims ->> 'role'),
                    format('%I.%I', c.table_schema, c.table_name)::regclass,
                    c.column_name,
                    'SELECT'
                );
        filter realtime.user_defined_filter;
        col_type regtype;

        in_val jsonb;
    begin
        for filter in select * from unnest(new.filters) loop
            -- Filtered column is valid
            if not filter.column_name = any(col_names) then
                raise exception 'invalid column for filter %', filter.column_name;
            end if;

            -- Type is sanitized and safe for string interpolation
            col_type = (
                select atttypid::regtype
                from pg_catalog.pg_attribute
                where attrelid = new.entity
                      and attname = filter.column_name
            );
            if col_type is null then
                raise exception 'failed to lookup type for column %', filter.column_name;
            end if;

            -- Set maximum number of entries for in filter
            if filter.op = 'in'::realtime.equality_op then
                in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
                if coalesce(jsonb_array_length(in_val), 0) > 100 then
                    raise exception 'too many values for `in` filter. Maximum 100';
                end if;
            else
                -- raises an exception if value is not coercable to type
                perform realtime.cast(filter.value, col_type);
            end if;

        end loop;

        -- Apply consistent order to filters so the unique constraint on
        -- (subscription_id, entity, filters) can't be tricked by a different filter order
        new.filters = coalesce(
            array_agg(f order by f.column_name, f.op, f.value),
            '{}'
        ) from unnest(new.filters) f;

        return new;
    end;
    $$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: add_prefixes(text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.add_prefixes(_bucket_id text, _name text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    prefixes text[];
BEGIN
    prefixes := "storage"."get_prefixes"("_name");

    IF array_length(prefixes, 1) > 0 THEN
        INSERT INTO storage.prefixes (name, bucket_id)
        SELECT UNNEST(prefixes) as name, "_bucket_id" ON CONFLICT DO NOTHING;
    END IF;
END;
$$;


ALTER FUNCTION storage.add_prefixes(_bucket_id text, _name text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: delete_leaf_prefixes(text[], text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.delete_leaf_prefixes(bucket_ids text[], names text[]) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_rows_deleted integer;
BEGIN
    LOOP
        WITH candidates AS (
            SELECT DISTINCT
                t.bucket_id,
                unnest(storage.get_prefixes(t.name)) AS name
            FROM unnest(bucket_ids, names) AS t(bucket_id, name)
        ),
        uniq AS (
             SELECT
                 bucket_id,
                 name,
                 storage.get_level(name) AS level
             FROM candidates
             WHERE name <> ''
             GROUP BY bucket_id, name
        ),
        leaf AS (
             SELECT
                 p.bucket_id,
                 p.name,
                 p.level
             FROM storage.prefixes AS p
                  JOIN uniq AS u
                       ON u.bucket_id = p.bucket_id
                           AND u.name = p.name
                           AND u.level = p.level
             WHERE NOT EXISTS (
                 SELECT 1
                 FROM storage.objects AS o
                 WHERE o.bucket_id = p.bucket_id
                   AND o.level = p.level + 1
                   AND o.name COLLATE "C" LIKE p.name || '/%'
             )
             AND NOT EXISTS (
                 SELECT 1
                 FROM storage.prefixes AS c
                 WHERE c.bucket_id = p.bucket_id
                   AND c.level = p.level + 1
                   AND c.name COLLATE "C" LIKE p.name || '/%'
             )
        )
        DELETE
        FROM storage.prefixes AS p
            USING leaf AS l
        WHERE p.bucket_id = l.bucket_id
          AND p.name = l.name
          AND p.level = l.level;

        GET DIAGNOSTICS v_rows_deleted = ROW_COUNT;
        EXIT WHEN v_rows_deleted = 0;
    END LOOP;
END;
$$;


ALTER FUNCTION storage.delete_leaf_prefixes(bucket_ids text[], names text[]) OWNER TO supabase_storage_admin;

--
-- Name: delete_prefix(text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.delete_prefix(_bucket_id text, _name text) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    -- Check if we can delete the prefix
    IF EXISTS(
        SELECT FROM "storage"."prefixes"
        WHERE "prefixes"."bucket_id" = "_bucket_id"
          AND level = "storage"."get_level"("_name") + 1
          AND "prefixes"."name" COLLATE "C" LIKE "_name" || '/%'
        LIMIT 1
    )
    OR EXISTS(
        SELECT FROM "storage"."objects"
        WHERE "objects"."bucket_id" = "_bucket_id"
          AND "storage"."get_level"("objects"."name") = "storage"."get_level"("_name") + 1
          AND "objects"."name" COLLATE "C" LIKE "_name" || '/%'
        LIMIT 1
    ) THEN
    -- There are sub-objects, skip deletion
    RETURN false;
    ELSE
        DELETE FROM "storage"."prefixes"
        WHERE "prefixes"."bucket_id" = "_bucket_id"
          AND level = "storage"."get_level"("_name")
          AND "prefixes"."name" = "_name";
        RETURN true;
    END IF;
END;
$$;


ALTER FUNCTION storage.delete_prefix(_bucket_id text, _name text) OWNER TO supabase_storage_admin;

--
-- Name: delete_prefix_hierarchy_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.delete_prefix_hierarchy_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    prefix text;
BEGIN
    prefix := "storage"."get_prefix"(OLD."name");

    IF coalesce(prefix, '') != '' THEN
        PERFORM "storage"."delete_prefix"(OLD."bucket_id", prefix);
    END IF;

    RETURN OLD;
END;
$$;


ALTER FUNCTION storage.delete_prefix_hierarchy_trigger() OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    SELECT _parts[array_length(_parts,1)] INTO _filename;
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
_parts text[];
BEGIN
	select string_to_array(name, '/') into _parts;
	return _parts[array_length(_parts,1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_level(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_level(name text) RETURNS integer
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
SELECT array_length(string_to_array("name", '/'), 1);
$$;


ALTER FUNCTION storage.get_level(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_prefix(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_prefix(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $_$
SELECT
    CASE WHEN strpos("name", '/') > 0 THEN
             regexp_replace("name", '[\/]{1}[^\/]+\/?$', '')
         ELSE
             ''
        END;
$_$;


ALTER FUNCTION storage.get_prefix(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_prefixes(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_prefixes(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE STRICT
    AS $$
DECLARE
    parts text[];
    prefixes text[];
    prefix text;
BEGIN
    -- Split the name into parts by '/'
    parts := string_to_array("name", '/');
    prefixes := '{}';

    -- Construct the prefixes, stopping one level below the last part
    FOR i IN 1..array_length(parts, 1) - 1 LOOP
            prefix := array_to_string(parts[1:i], '/');
            prefixes := array_append(prefixes, prefix);
    END LOOP;

    RETURN prefixes;
END;
$$;


ALTER FUNCTION storage.get_prefixes(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint) as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(name COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(name from length($1) + 1)) > 0 THEN
                        substring(name from 1 for length($1) + position($2 IN substring(name from length($1) + 1)))
                    ELSE
                        name
                END AS name, id, metadata, updated_at
            FROM
                storage.objects
            WHERE
                bucket_id = $5 AND
                name ILIKE $1 || ''%'' AND
                CASE
                    WHEN $6 != '''' THEN
                    name COLLATE "C" > $6
                ELSE true END
                AND CASE
                    WHEN $4 != '''' THEN
                        CASE
                            WHEN position($2 IN substring(name from length($1) + 1)) > 0 THEN
                                substring(name from 1 for length($1) + position($2 IN substring(name from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                name COLLATE "C" > $4
                            END
                    ELSE
                        true
                END
            ORDER BY
                name COLLATE "C" ASC) as e order by name COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_token, bucket_id, start_after;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text) OWNER TO supabase_storage_admin;

--
-- Name: lock_top_prefixes(text[], text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.lock_top_prefixes(bucket_ids text[], names text[]) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_bucket text;
    v_top text;
BEGIN
    FOR v_bucket, v_top IN
        SELECT DISTINCT t.bucket_id,
            split_part(t.name, '/', 1) AS top
        FROM unnest(bucket_ids, names) AS t(bucket_id, name)
        WHERE t.name <> ''
        ORDER BY 1, 2
        LOOP
            PERFORM pg_advisory_xact_lock(hashtextextended(v_bucket || '/' || v_top, 0));
        END LOOP;
END;
$$;


ALTER FUNCTION storage.lock_top_prefixes(bucket_ids text[], names text[]) OWNER TO supabase_storage_admin;

--
-- Name: objects_delete_cleanup(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.objects_delete_cleanup() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_bucket_ids text[];
    v_names      text[];
BEGIN
    IF current_setting('storage.gc.prefixes', true) = '1' THEN
        RETURN NULL;
    END IF;

    PERFORM set_config('storage.gc.prefixes', '1', true);

    SELECT COALESCE(array_agg(d.bucket_id), '{}'),
           COALESCE(array_agg(d.name), '{}')
    INTO v_bucket_ids, v_names
    FROM deleted AS d
    WHERE d.name <> '';

    PERFORM storage.lock_top_prefixes(v_bucket_ids, v_names);
    PERFORM storage.delete_leaf_prefixes(v_bucket_ids, v_names);

    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.objects_delete_cleanup() OWNER TO supabase_storage_admin;

--
-- Name: objects_insert_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.objects_insert_prefix_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    NEW.level := "storage"."get_level"(NEW."name");

    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.objects_insert_prefix_trigger() OWNER TO supabase_storage_admin;

--
-- Name: objects_update_cleanup(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.objects_update_cleanup() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    -- NEW - OLD (destinations to create prefixes for)
    v_add_bucket_ids text[];
    v_add_names      text[];

    -- OLD - NEW (sources to prune)
    v_src_bucket_ids text[];
    v_src_names      text[];
BEGIN
    IF TG_OP <> 'UPDATE' THEN
        RETURN NULL;
    END IF;

    -- 1) Compute NEW−OLD (added paths) and OLD−NEW (moved-away paths)
    WITH added AS (
        SELECT n.bucket_id, n.name
        FROM new_rows n
        WHERE n.name <> '' AND position('/' in n.name) > 0
        EXCEPT
        SELECT o.bucket_id, o.name FROM old_rows o WHERE o.name <> ''
    ),
    moved AS (
         SELECT o.bucket_id, o.name
         FROM old_rows o
         WHERE o.name <> ''
         EXCEPT
         SELECT n.bucket_id, n.name FROM new_rows n WHERE n.name <> ''
    )
    SELECT
        -- arrays for ADDED (dest) in stable order
        COALESCE( (SELECT array_agg(a.bucket_id ORDER BY a.bucket_id, a.name) FROM added a), '{}' ),
        COALESCE( (SELECT array_agg(a.name      ORDER BY a.bucket_id, a.name) FROM added a), '{}' ),
        -- arrays for MOVED (src) in stable order
        COALESCE( (SELECT array_agg(m.bucket_id ORDER BY m.bucket_id, m.name) FROM moved m), '{}' ),
        COALESCE( (SELECT array_agg(m.name      ORDER BY m.bucket_id, m.name) FROM moved m), '{}' )
    INTO v_add_bucket_ids, v_add_names, v_src_bucket_ids, v_src_names;

    -- Nothing to do?
    IF (array_length(v_add_bucket_ids, 1) IS NULL) AND (array_length(v_src_bucket_ids, 1) IS NULL) THEN
        RETURN NULL;
    END IF;

    -- 2) Take per-(bucket, top) locks: ALL prefixes in consistent global order to prevent deadlocks
    DECLARE
        v_all_bucket_ids text[];
        v_all_names text[];
    BEGIN
        -- Combine source and destination arrays for consistent lock ordering
        v_all_bucket_ids := COALESCE(v_src_bucket_ids, '{}') || COALESCE(v_add_bucket_ids, '{}');
        v_all_names := COALESCE(v_src_names, '{}') || COALESCE(v_add_names, '{}');

        -- Single lock call ensures consistent global ordering across all transactions
        IF array_length(v_all_bucket_ids, 1) IS NOT NULL THEN
            PERFORM storage.lock_top_prefixes(v_all_bucket_ids, v_all_names);
        END IF;
    END;

    -- 3) Create destination prefixes (NEW−OLD) BEFORE pruning sources
    IF array_length(v_add_bucket_ids, 1) IS NOT NULL THEN
        WITH candidates AS (
            SELECT DISTINCT t.bucket_id, unnest(storage.get_prefixes(t.name)) AS name
            FROM unnest(v_add_bucket_ids, v_add_names) AS t(bucket_id, name)
            WHERE name <> ''
        )
        INSERT INTO storage.prefixes (bucket_id, name)
        SELECT c.bucket_id, c.name
        FROM candidates c
        ON CONFLICT DO NOTHING;
    END IF;

    -- 4) Prune source prefixes bottom-up for OLD−NEW
    IF array_length(v_src_bucket_ids, 1) IS NOT NULL THEN
        -- re-entrancy guard so DELETE on prefixes won't recurse
        IF current_setting('storage.gc.prefixes', true) <> '1' THEN
            PERFORM set_config('storage.gc.prefixes', '1', true);
        END IF;

        PERFORM storage.delete_leaf_prefixes(v_src_bucket_ids, v_src_names);
    END IF;

    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.objects_update_cleanup() OWNER TO supabase_storage_admin;

--
-- Name: objects_update_level_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.objects_update_level_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Ensure this is an update operation and the name has changed
    IF TG_OP = 'UPDATE' AND (NEW."name" <> OLD."name" OR NEW."bucket_id" <> OLD."bucket_id") THEN
        -- Set the new level
        NEW."level" := "storage"."get_level"(NEW."name");
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.objects_update_level_trigger() OWNER TO supabase_storage_admin;

--
-- Name: objects_update_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.objects_update_prefix_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    old_prefixes TEXT[];
BEGIN
    -- Ensure this is an update operation and the name has changed
    IF TG_OP = 'UPDATE' AND (NEW."name" <> OLD."name" OR NEW."bucket_id" <> OLD."bucket_id") THEN
        -- Retrieve old prefixes
        old_prefixes := "storage"."get_prefixes"(OLD."name");

        -- Remove old prefixes that are only used by this object
        WITH all_prefixes as (
            SELECT unnest(old_prefixes) as prefix
        ),
        can_delete_prefixes as (
             SELECT prefix
             FROM all_prefixes
             WHERE NOT EXISTS (
                 SELECT 1 FROM "storage"."objects"
                 WHERE "bucket_id" = OLD."bucket_id"
                   AND "name" <> OLD."name"
                   AND "name" LIKE (prefix || '%')
             )
         )
        DELETE FROM "storage"."prefixes" WHERE name IN (SELECT prefix FROM can_delete_prefixes);

        -- Add new prefixes
        PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    END IF;
    -- Set the new level
    NEW."level" := "storage"."get_level"(NEW."name");

    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.objects_update_prefix_trigger() OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: prefixes_delete_cleanup(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.prefixes_delete_cleanup() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_bucket_ids text[];
    v_names      text[];
BEGIN
    IF current_setting('storage.gc.prefixes', true) = '1' THEN
        RETURN NULL;
    END IF;

    PERFORM set_config('storage.gc.prefixes', '1', true);

    SELECT COALESCE(array_agg(d.bucket_id), '{}'),
           COALESCE(array_agg(d.name), '{}')
    INTO v_bucket_ids, v_names
    FROM deleted AS d
    WHERE d.name <> '';

    PERFORM storage.lock_top_prefixes(v_bucket_ids, v_names);
    PERFORM storage.delete_leaf_prefixes(v_bucket_ids, v_names);

    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.prefixes_delete_cleanup() OWNER TO supabase_storage_admin;

--
-- Name: prefixes_insert_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.prefixes_insert_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.prefixes_insert_trigger() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql
    AS $$
declare
    can_bypass_rls BOOLEAN;
begin
    SELECT rolbypassrls
    INTO can_bypass_rls
    FROM pg_roles
    WHERE rolname = coalesce(nullif(current_setting('role', true), 'none'), current_user);

    IF can_bypass_rls THEN
        RETURN QUERY SELECT * FROM storage.search_v1_optimised(prefix, bucketname, limits, levels, offsets, search, sortcolumn, sortorder);
    ELSE
        RETURN QUERY SELECT * FROM storage.search_legacy_v1(prefix, bucketname, limits, levels, offsets, search, sortcolumn, sortorder);
    END IF;
end;
$$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_legacy_v1(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_legacy_v1(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
declare
    v_order_by text;
    v_sort_order text;
begin
    case
        when sortcolumn = 'name' then
            v_order_by = 'name';
        when sortcolumn = 'updated_at' then
            v_order_by = 'updated_at';
        when sortcolumn = 'created_at' then
            v_order_by = 'created_at';
        when sortcolumn = 'last_accessed_at' then
            v_order_by = 'last_accessed_at';
        else
            v_order_by = 'name';
        end case;

    case
        when sortorder = 'asc' then
            v_sort_order = 'asc';
        when sortorder = 'desc' then
            v_sort_order = 'desc';
        else
            v_sort_order = 'asc';
        end case;

    v_order_by = v_order_by || ' ' || v_sort_order;

    return query execute
        'with folders as (
           select path_tokens[$1] as folder
           from storage.objects
             where objects.name ilike $2 || $3 || ''%''
               and bucket_id = $4
               and array_length(objects.path_tokens, 1) <> $1
           group by folder
           order by folder ' || v_sort_order || '
     )
     (select folder as "name",
            null as id,
            null as updated_at,
            null as created_at,
            null as last_accessed_at,
            null as metadata from folders)
     union all
     (select path_tokens[$1] as "name",
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
     from storage.objects
     where objects.name ilike $2 || $3 || ''%''
       and bucket_id = $4
       and array_length(objects.path_tokens, 1) = $1
     order by ' || v_order_by || ')
     limit $5
     offset $6' using levels, prefix, search, bucketname, limits, offsets;
end;
$_$;


ALTER FUNCTION storage.search_legacy_v1(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_v1_optimised(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v1_optimised(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
declare
    v_order_by text;
    v_sort_order text;
begin
    case
        when sortcolumn = 'name' then
            v_order_by = 'name';
        when sortcolumn = 'updated_at' then
            v_order_by = 'updated_at';
        when sortcolumn = 'created_at' then
            v_order_by = 'created_at';
        when sortcolumn = 'last_accessed_at' then
            v_order_by = 'last_accessed_at';
        else
            v_order_by = 'name';
        end case;

    case
        when sortorder = 'asc' then
            v_sort_order = 'asc';
        when sortorder = 'desc' then
            v_sort_order = 'desc';
        else
            v_sort_order = 'asc';
        end case;

    v_order_by = v_order_by || ' ' || v_sort_order;

    return query execute
        'with folders as (
           select (string_to_array(name, ''/''))[level] as name
           from storage.prefixes
             where lower(prefixes.name) like lower($2 || $3) || ''%''
               and bucket_id = $4
               and level = $1
           order by name ' || v_sort_order || '
     )
     (select name,
            null as id,
            null as updated_at,
            null as created_at,
            null as last_accessed_at,
            null as metadata from folders)
     union all
     (select path_tokens[level] as "name",
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
     from storage.objects
     where lower(objects.name) like lower($2 || $3) || ''%''
       and bucket_id = $4
       and level = $1
     order by ' || v_order_by || ')
     limit $5
     offset $6' using levels, prefix, search, bucketname, limits, offsets;
end;
$_$;


ALTER FUNCTION storage.search_v1_optimised(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    sort_col text;
    sort_ord text;
    cursor_op text;
    cursor_expr text;
    sort_expr text;
BEGIN
    -- Validate sort_order
    sort_ord := lower(sort_order);
    IF sort_ord NOT IN ('asc', 'desc') THEN
        sort_ord := 'asc';
    END IF;

    -- Determine cursor comparison operator
    IF sort_ord = 'asc' THEN
        cursor_op := '>';
    ELSE
        cursor_op := '<';
    END IF;
    
    sort_col := lower(sort_column);
    -- Validate sort column  
    IF sort_col IN ('updated_at', 'created_at') THEN
        cursor_expr := format(
            '($5 = '''' OR ROW(date_trunc(''milliseconds'', %I), name COLLATE "C") %s ROW(COALESCE(NULLIF($6, '''')::timestamptz, ''epoch''::timestamptz), $5))',
            sort_col, cursor_op
        );
        sort_expr := format(
            'COALESCE(date_trunc(''milliseconds'', %I), ''epoch''::timestamptz) %s, name COLLATE "C" %s',
            sort_col, sort_ord, sort_ord
        );
    ELSE
        cursor_expr := format('($5 = '''' OR name COLLATE "C" %s $5)', cursor_op);
        sort_expr := format('name COLLATE "C" %s', sort_ord);
    END IF;

    RETURN QUERY EXECUTE format(
        $sql$
        SELECT * FROM (
            (
                SELECT
                    split_part(name, '/', $4) AS key,
                    name,
                    NULL::uuid AS id,
                    updated_at,
                    created_at,
                    NULL::timestamptz AS last_accessed_at,
                    NULL::jsonb AS metadata
                FROM storage.prefixes
                WHERE name COLLATE "C" LIKE $1 || '%%'
                    AND bucket_id = $2
                    AND level = $4
                    AND %s
                ORDER BY %s
                LIMIT $3
            )
            UNION ALL
            (
                SELECT
                    split_part(name, '/', $4) AS key,
                    name,
                    id,
                    updated_at,
                    created_at,
                    last_accessed_at,
                    metadata
                FROM storage.objects
                WHERE name COLLATE "C" LIKE $1 || '%%'
                    AND bucket_id = $2
                    AND level = $4
                    AND %s
                ORDER BY %s
                LIMIT $3
            )
        ) obj
        ORDER BY %s
        LIMIT $3
        $sql$,
        cursor_expr,    -- prefixes WHERE
        sort_expr,      -- prefixes ORDER BY
        cursor_expr,    -- objects WHERE
        sort_expr,      -- objects ORDER BY
        sort_expr       -- final ORDER BY
    )
    USING prefix, bucket_name, limits, levels, start_after, sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text NOT NULL,
    code_challenge_method auth.code_challenge_method NOT NULL,
    code_challenge text NOT NULL,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'stores metadata for pkce logins';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: conversations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conversations (
    id bigint NOT NULL,
    user_id text NOT NULL,
    room_name text,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at timestamp with time zone DEFAULT timezone('utc'::text, now()) NOT NULL
);


ALTER TABLE public.conversations OWNER TO postgres;

--
-- Name: conversations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.conversations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.conversations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.messages (
    id bigint NOT NULL,
    conversation_id bigint NOT NULL,
    role text NOT NULL,
    content text NOT NULL,
    embedding public.vector(384),
    "timestamp" timestamp with time zone DEFAULT timezone('utc'::text, now()) NOT NULL
);


ALTER TABLE public.messages OWNER TO postgres;

--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.messages ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_knowledge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_knowledge (
    id bigint NOT NULL,
    user_id text NOT NULL,
    fact_type text NOT NULL,
    fact_key text NOT NULL,
    fact_value text NOT NULL,
    confidence double precision DEFAULT 1.0,
    source_message_id bigint,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at timestamp with time zone DEFAULT timezone('utc'::text, now()) NOT NULL
);


ALTER TABLE public.user_knowledge OWNER TO postgres;

--
-- Name: user_knowledge_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.user_knowledge ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_knowledge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL
);


ALTER TABLE realtime.subscription OWNER TO supabase_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    level integer
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: prefixes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.prefixes (
    bucket_id text NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    level integer GENERATED ALWAYS AS (storage.get_level(name)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE storage.prefixes OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
\.


--
-- Data for Name: conversations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conversations (id, user_id, room_name, created_at, updated_at) FROM stdin;
1	test_user	debug_room	2025-11-27 23:04:58.560633+00	2025-11-27 23:04:58.560633+00
2	default_user	default-room	2025-11-27 23:14:01.263318+00	2025-12-03 17:15:58.483553+00
\.


--
-- Data for Name: messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.messages (id, conversation_id, role, content, embedding, "timestamp") FROM stdin;
1	2	user	Hello	[-0.06277182,0.05495885,0.052164827,0.08579001,-0.08274893,-0.07457298,0.06855474,0.018396396,-0.082011394,-0.037384827,0.012124947,0.0035183905,-0.004134336,-0.04378447,0.021807315,-0.005102723,0.019546596,-0.04234874,-0.11035958,0.0054245456,-0.055734944,0.028052496,-0.023158668,0.028481463,-0.05370964,-0.052601613,0.033939313,0.04538862,0.023718528,-0.07312084,0.054777794,0.017047301,0.08136034,-0.0028627208,0.011958111,0.07355855,-0.09423755,-0.081362106,0.04001539,0.00069214177,-0.013393283,-0.054538038,0.005151336,-0.026139844,0.036807027,-0.033959605,0.021093136,0.055948902,0.057781328,-0.0054184333,-0.068413205,-0.09023707,-0.042866826,0.023652645,0.12149356,0.032392815,-0.022659443,-0.023281783,0.04886606,-0.059351552,-0.034066014,0.035962615,-0.08115783,-0.02197948,0.013187931,-0.045855485,-0.07041992,-0.052603327,-0.04802923,-0.07454615,-0.028731756,0.012831798,-0.042921696,0.0053662807,-0.03909762,0.015919356,0.02024351,0.0052667405,0.009581305,-0.004767642,0.048087742,-0.073096566,-0.050344553,0.009653053,0.01349656,0.00043027458,0.019725263,0.06249543,-0.018227207,0.031097203,-0.08885386,0.048132326,0.026074268,-0.011494051,-0.09936174,-0.027338207,0.076215364,-0.0020966616,-0.1235887,0.29806525,0.056306396,0.0784801,0.011043557,0.05240005,-0.0011879792,0.00096576154,-0.054327294,0.026764685,-0.012194156,0.010717053,-3.7194375e-05,-0.03556564,-0.03208552,0.016168773,0.08674971,0.018139428,-0.0110174995,0.049740296,0.022581061,-2.2364427e-05,0.0149390595,-0.0111762965,0.00565934,-0.004114813,0.0031826769,0.023864971,0.01805109,-5.850476e-33,0.05610703,-0.03449848,0.03311174,0.16772287,-0.031038081,-0.0048354007,-0.06106495,-0.06271104,0.02742655,0.06364004,0.043340404,0.060829412,-0.018160818,0.042804115,0.019024156,0.087977946,-0.039132778,0.0441426,-0.004940989,0.051052675,-0.054319076,0.011173145,0.0266991,0.07509662,0.048690215,-0.04354276,0.013338743,-0.10262991,0.052156687,0.022232395,-0.029741721,-0.04227064,0.022984536,0.039574414,0.009094863,0.020864723,0.005092681,-0.062764086,-0.050217602,-0.005224962,-0.053498216,0.029773468,0.02175362,-0.020677958,0.023866154,0.005806612,-0.0012138687,0.022660295,0.0031566247,0.030960428,-0.052968077,0.018676946,-0.14015342,0.04147822,-0.010278186,-0.011593199,-0.03345825,-0.05058887,0.046867877,0.024715118,0.033496816,0.111707635,-0.040348567,-0.004284519,-0.08074369,-0.056112204,0.03833861,0.011508367,0.06873789,-0.038117286,-0.04598826,-0.016439557,0.024412928,0.011722152,0.008168548,0.03903684,0.026186554,0.010481773,0.042860202,-0.04638155,0.0064811986,0.044423383,-0.018837655,0.007263401,0.056179553,0.05347792,-0.021483827,-0.084485725,-0.012813943,-0.03947559,-0.058026526,0.031333957,0.045417354,0.011839145,-0.017906267,4.586216e-33,0.1315079,0.079328135,-0.0949596,-0.024472203,-0.05581625,-0.009145215,-0.032090455,0.11379319,-0.14441635,0.008509635,0.030667048,-0.012414874,0.07017048,0.028179785,0.04082211,0.019590896,0.14295043,0.05686997,-0.040122133,-0.017843962,-0.061384447,0.0008760912,-0.054906067,-0.0071025193,-0.00049413054,-0.013119328,-0.0022669104,0.058566704,-0.099715136,-0.025532443,0.07856465,0.020517731,-0.004633373,0.030302614,0.016833317,0.091437556,0.016769681,-0.079802915,0.042510305,-0.084397376,-0.023859037,0.047019456,0.0024148768,0.10931789,-0.03390537,-0.06402094,-0.03772382,0.029074695,-0.042449303,0.01586189,-0.0906065,-0.05576635,0.022608776,0.008000312,-0.02246998,0.022058245,-0.025199104,0.030339602,0.010110777,-0.01854739,0.01698953,0.07631009,0.041620586,0.08752064,-0.012092754,0.031135183,-0.032190464,0.012798013,0.01353873,-0.029752422,0.03678993,-0.005846071,-0.011055585,0.03867036,-0.020741418,-0.011265095,-0.02376753,-0.009984557,-0.023108358,0.012011306,-0.010644548,0.051360656,-0.02773402,-0.00021139724,0.0009463179,-0.031582613,0.051229227,0.044328563,-0.0037734606,-0.04166805,0.028954597,0.033061296,-0.01518424,-0.00015772131,-0.044124383,-1.48035e-08,-0.008695881,0.00013003444,0.016471129,0.059228875,0.04553873,0.03312675,-0.093358465,-0.039027292,-0.020656172,0.012607512,0.06953954,0.07919185,-0.07191089,-0.0047849757,0.08800475,0.047588486,-0.052192725,-0.007525613,-0.05771185,-0.09295851,-0.0045015584,0.0011780538,0.024447203,-0.064039655,-0.003227544,-0.02796537,-0.03540759,0.025036765,-0.009852727,0.013252409,0.0011385321,0.17805432,-0.036146276,-0.007625851,-0.03220121,-0.042293202,0.0047744615,0.028531766,0.07472298,-0.014894043,-0.056220707,0.02723575,-0.01119946,-0.10166787,-0.019529235,0.027246423,0.03508112,-0.081605636,-0.0013377811,-0.0763519,-0.03995738,0.0407819,0.06012862,0.0725458,0.06967504,0.089091316,0.015957808,-0.014873604,-0.046741575,-0.013411331,0.06513468,0.050906006,0.051483568,0.007092133]	2025-11-27 23:14:32.178802+00
2	2	assistant	Hello, how can I help you today? What's on your mind?	[-0.008409398,0.052983634,0.062009715,-0.0046543195,0.03263559,0.010969089,0.10271354,-0.043280616,-0.111835666,-0.052012157,-0.022143329,0.0049757333,-0.07204947,0.07346365,0.022811146,0.019052222,0.009984361,-0.061718237,-0.15779579,0.10052559,-0.09599536,-0.0036966647,0.0042381445,0.04887662,-0.065473706,0.0954688,0.022729175,-0.042020872,-0.053020865,-0.10402495,-0.023135282,0.039961398,-0.06676483,0.0015529323,-0.0033322282,0.04338862,0.011154479,-0.023445927,0.02655154,-0.0017317949,0.029402412,-0.036761593,0.031095156,0.030696245,0.012277533,-0.05323304,-0.037803516,0.05103523,0.10715338,-0.10723456,-0.07551541,0.032069147,-0.042126633,0.0556693,0.053485278,0.08148007,0.03138961,0.042881604,0.01560662,0.044343006,0.020666793,0.015631162,-0.030883376,-0.0057053864,-0.0118754115,-0.012141672,-0.088681884,0.018726293,-0.07775229,-0.0069807586,-0.016766857,0.021421473,0.04823339,-0.023281766,0.0033541408,-0.025530457,0.004526118,-0.053410284,0.06004472,-0.033853494,0.029444927,0.032930296,-0.030234762,0.04661944,-0.0022815275,0.03238335,0.02474564,0.062157612,0.036415845,0.027469577,-0.07096902,-0.01287543,0.022267053,-0.023276774,0.0113571,-0.024049757,-0.0471933,0.034907226,-0.12688413,0.070452325,0.11902355,0.0549627,0.011334721,-0.023966113,-0.0025277585,0.045328185,-0.120578095,0.08832168,-0.053672127,-0.06753418,-0.047614653,0.028990766,-0.075295545,-0.04741685,0.014694165,0.012452476,0.020386843,0.025643174,0.042130418,0.03948461,0.03288883,0.02331617,0.028412681,0.007938914,0.028391859,0.034918517,-0.026636364,-8.464892e-33,0.1276832,-0.010686725,0.05969957,0.08683905,0.0069610425,0.0022926026,-0.07963856,0.029819483,-0.038397733,0.040592227,0.06962116,0.02602007,0.009732715,0.026945563,-0.07970404,0.0033280684,-0.0698756,-0.0030352322,-0.043013122,0.02151565,-0.0069585904,-0.0065088263,0.019395307,0.06261676,0.06841284,-0.04566497,-0.014203284,-0.07303542,0.121549845,0.00046656068,-0.06491006,0.013129541,0.048928022,0.0074980156,-0.05770905,-0.00031010102,-0.010864441,-0.035734534,-0.06046154,-0.04979085,-0.031241035,0.0674998,0.05827179,-0.022730198,-0.061412428,-0.009382666,0.05662977,-0.018964227,-0.019075101,0.031924512,-0.09850255,0.0040243124,-0.04688625,-0.019438721,-0.041725453,-0.08086576,-0.051785797,0.053074118,0.0022372461,-0.037500016,0.05075936,-0.040053073,-0.012511625,-0.027008628,-0.008084297,-0.012129551,-0.04134985,-0.011915628,0.06295651,-0.024908347,-0.01608931,-0.025093807,0.080574624,0.07601063,0.024584135,0.039045155,0.03204476,-0.11719218,0.02462973,-0.0021250732,0.08941272,0.0073699304,-0.045248814,0.04199102,0.03680726,0.018395063,-0.0051762415,0.01830168,-0.00728728,-0.066846184,-0.076593585,0.07351766,0.007741458,-0.05801327,-0.06391378,5.939245e-33,0.08955126,-0.018877892,-0.003725072,-0.005496609,0.012069088,-0.078928284,0.01937407,0.028137553,-0.031750735,0.0704734,0.004784897,0.018153567,0.02608081,0.012020395,-0.0302607,-0.042070165,-0.045332734,0.0128503,-0.030050777,0.024623582,-0.12825683,0.109799124,0.024421988,0.013288558,-0.00088887097,0.0710218,0.08662438,0.042723157,-0.014920714,-0.042095494,0.029143263,-0.04573042,0.023569243,0.035099134,-0.022278408,0.11385277,0.012834263,-0.10185139,-0.06155686,-0.09110135,-0.08871678,-0.003529932,0.0494248,-0.008549265,-0.011072358,0.053790968,-0.044215664,0.03683953,-0.06848628,0.04111934,0.009217713,-0.009108654,0.04762513,-0.012999944,0.064580165,-0.016378006,-0.036739036,-0.045959093,-0.0043526767,-0.00041502062,-0.102234654,-0.005036287,0.028605917,0.030377181,-0.03588836,-0.031083988,-0.019561943,0.004568065,0.0156023055,-0.055597294,0.076425396,0.0745211,-0.006344641,-0.07782175,-0.021532463,0.04781671,0.04496322,-0.08239261,-0.034327894,-0.049098924,-0.043963507,-0.036616728,0.06434651,-0.13656348,-0.026351271,-0.020928625,0.057657402,0.07353896,0.01020086,-0.029392723,-0.09733598,0.06523962,0.0048316577,0.10097442,0.022104623,-2.4595565e-08,0.002992337,-0.045283865,-0.111511886,0.03869235,0.0058673765,0.0140891075,-0.04597286,0.041782863,-0.017689496,-0.02300616,0.05472614,0.041279413,-0.03743607,0.0013473505,0.07674876,-0.042221446,0.018672459,0.018872717,-0.0025443416,-0.0726073,0.12254283,0.08279567,0.002449665,0.087503985,0.024313591,0.04008543,0.047253497,0.10459079,-0.047825016,0.03981438,0.04207116,0.06946225,-0.08656888,0.00419682,0.0072972993,-0.10638546,0.009877092,-0.06943621,-0.041124444,-0.06476695,-0.0006594562,-0.028373914,-0.02702452,0.01564402,0.008574865,-0.011757161,-0.021183107,-0.04658268,-0.07700503,0.010515683,0.04659857,0.072278984,0.070179336,0.036036696,0.04359341,0.0491219,0.0053393277,0.008273163,-0.0054603694,0.04241908,0.0435452,0.03689012,-0.07512413,0.011318605]	2025-11-27 23:14:36.796409+00
3	2	user	My name is abhishek	[-0.06571024,0.011041574,-0.019954078,0.042743675,-0.04586751,-0.07210118,0.15831259,0.042014454,0.039249666,-0.010436265,-0.042911015,-0.1722928,0.089786865,-0.08427878,-0.008728893,0.032256037,-0.0014228139,0.040987637,-0.07999869,-0.13969202,-0.05807221,0.029502103,-0.0029802392,-0.015559295,-0.0756471,-0.0017840918,0.018406224,0.06388965,-0.033657618,-0.06847003,-0.009384032,-0.05198285,0.046564937,0.032117464,-0.0016959233,0.03917142,-0.10418125,0.03293978,0.04497353,0.011948152,-0.007121275,-0.031208958,-0.021153005,-0.0063503976,-0.06150686,0.031601083,-0.0064679636,0.05026521,0.026447456,0.080648616,-0.009562725,-0.04629862,-0.05316101,0.059003275,0.04852501,-0.016394153,-0.060048744,0.03015873,0.017861241,0.031527236,-0.030295968,0.023800334,-0.033543147,-0.0148350075,-0.0028087508,0.015131087,-0.008680979,-0.0050478117,0.010974338,0.018747857,-0.026412193,0.0020987042,0.046811584,0.060652442,0.0011991499,-0.091507405,0.000228307,-0.01092573,0.03601774,0.052788056,-0.113603905,-0.08836968,-0.060255818,-0.0066717784,-0.066542365,0.019968148,0.024711747,-0.0027947782,-0.1343075,-0.08965606,0.044869076,-0.082350165,0.005030944,-0.0073854853,-0.020207295,0.015334968,0.045445785,0.003129657,-0.10356301,0.13477857,-0.07237885,-0.00755811,0.036908213,0.026089758,-0.010067362,0.020106832,-0.008415788,-0.013889067,0.0955441,-0.07567213,-0.020613791,-0.05190161,0.005895801,0.054066826,0.022386039,0.06344266,0.0011625397,-0.027278176,0.019585144,-0.05137912,0.043981038,0.070361726,-0.05284247,0.04153923,-0.048023485,-0.021811115,0.04826251,-2.6466363e-34,-0.06528371,0.040103372,0.00102445,0.042153113,-0.035793293,-0.019692894,-0.0035297307,0.04480703,-0.034753125,-0.09646203,0.048617437,-0.017017154,-0.030474259,-0.02764999,-0.014599934,0.04920253,0.005864914,-0.012329984,-0.015144995,0.08038688,-0.04220242,-0.07300794,0.0022338196,0.037085164,-0.06774923,-0.0476517,0.035287667,-0.026507102,0.037466124,0.050557673,0.0627764,0.075061485,-0.059041794,0.00020850461,0.022195725,-0.041783873,0.024446016,-0.07199457,-0.051645987,0.06257584,0.009143002,-0.021862764,-0.09818975,0.013127371,0.051518492,-0.020338256,0.023037694,0.02198496,-0.029735334,-0.0037712913,-0.05266694,-0.00069644436,0.0198303,-0.019218987,-0.06795595,0.0063185613,0.023724495,-0.06361148,-0.037220377,-0.007853152,0.050799806,-0.01479732,-0.020562895,0.055969156,-0.033246372,0.0035168398,0.052438624,0.004094637,0.029470488,-0.037688296,-0.036419928,-0.032928694,0.02540865,0.13650353,-0.0072199497,0.047099795,0.013190133,0.019587837,-0.0431097,0.06292216,0.011485264,0.06376488,-0.002044926,-0.0467537,0.047903687,-0.014872772,-0.018060768,-0.09537117,-0.04882531,-0.026982125,-0.09141336,0.02310999,0.04638494,-0.017037949,-0.08330565,-1.3332182e-33,0.010686405,0.013748576,-0.029233018,-0.011664542,-0.019374005,-0.022764495,0.121582486,0.16087958,0.008332557,0.07454623,0.04860166,0.025437662,-0.0023625838,-0.012381074,0.09800782,0.07350836,0.012855327,0.057432834,-0.020364802,-0.043338142,-0.09543321,0.098580815,-0.11719501,-0.0072327387,-0.0031711888,-0.03345408,-0.013685591,0.010166531,-0.010595628,0.031189835,-0.035167117,-0.0085346,-0.11782258,0.01566028,-0.049213316,-0.036834724,0.022924831,-0.068391524,-0.07104592,-0.059827235,-0.037344996,0.042679437,-0.051955767,0.021842325,0.011245957,-0.04392563,-0.045008533,0.05175235,0.012926758,0.009465805,0.011406709,-0.024973959,0.03971482,-0.054499384,0.05800664,0.03082727,0.045880947,0.03699359,-0.00096227444,-0.0069596604,-0.069493584,0.02334887,0.10858455,0.12125107,0.06581652,-0.013605049,-0.05406931,-0.02147186,-0.044745855,-0.03774201,0.038391616,-0.027070502,-0.109102584,0.010679964,-0.007928069,0.03391044,0.07193415,0.052314915,-0.0689562,0.048165046,0.0045524747,0.068680435,0.01011614,0.010049942,-0.06615887,0.02931729,0.055847563,0.06627073,-0.009950149,-0.05210274,-0.031254422,0.05676495,0.051666107,-0.017231794,0.0007982656,-2.0801647e-08,-0.0005049436,0.04305122,0.06124943,0.044470746,0.037281916,0.0407703,-0.035131183,0.02415475,-0.043727692,-0.013610536,-0.04796253,0.033210866,0.03194779,0.025494,0.06421168,-0.04135,0.077376485,0.06335873,-0.012723687,-0.018341562,-0.009683961,-0.019293776,0.04785282,-0.0077328174,0.06129544,-0.004946063,0.05521853,-0.00069443375,-0.053463835,0.060761977,-0.015171155,0.090836085,0.01895302,0.027788239,-0.03380837,0.038140632,-0.0828582,0.0026837718,-0.024573984,-0.01247043,0.040637504,0.09244218,0.16104193,0.01578868,-0.047539506,0.035026085,0.042859457,-0.08181967,-0.01953039,0.02263475,-0.014467681,-0.04676443,0.11313676,0.026975026,0.016056146,-0.009161154,-0.017335888,0.036137924,0.0036238143,-0.042837705,0.15963446,-0.014036278,-0.03833232,-0.024160448]	2025-11-27 23:15:47.231269+00
4	2	assistant	Nice to meet you Abhishek, what brings you here today?	[-0.09222413,0.1110353,0.10218459,0.03693708,0.003469676,-0.038212236,0.14286073,-0.043060124,-0.006676126,-0.04307603,-0.018873025,-0.11558231,0.03454937,-0.034550916,0.017293042,-0.0032583014,-0.02852958,-0.08558956,-0.085109636,-0.060534377,-0.06885175,0.039912764,0.040639646,0.09819291,-0.057816315,0.0072381715,0.035480715,0.065043084,0.015573006,-0.09927228,-0.06732063,-0.013327624,-0.037589177,0.024118796,-0.0291752,0.06833545,0.026319684,-0.07313813,0.025988115,-0.01198058,0.01898262,0.029520947,0.07085942,0.0496425,-0.058735184,-0.020563781,-0.03339521,0.071621425,0.048401147,-0.009355009,-0.0340229,0.074781515,-0.053025376,0.03509413,0.05248536,0.021472191,-0.04311524,-0.00095131807,0.012957161,0.014317319,0.027078336,0.0148902945,0.032210533,0.041736767,-0.038281035,-0.087754056,-0.05660554,-0.044281773,-0.018017098,0.039454937,-0.07741763,-0.00097029004,-0.0032648484,-0.012120985,-0.040716656,-0.11191465,-0.0053270813,-0.0836436,0.0046788375,-0.03302489,0.01587279,-0.029870668,-0.014325045,0.025848618,-0.062228646,-0.030437551,0.0062564993,0.000914841,-0.06752551,-0.03274217,-0.0012318115,-0.027663447,-0.07120707,-0.048307255,-0.073918946,-0.05633891,-0.007333837,0.051960748,-0.049615826,0.08776717,0.0315773,0.109151,0.044657763,0.054486535,-0.020520873,-0.0069237268,-0.09381196,0.028915377,0.009719136,-0.05642906,-0.033626027,0.020525413,-0.055241764,-0.017160185,0.06878651,0.080262914,0.025898786,0.022082295,-0.028437033,0.04153188,0.015034989,0.061337918,0.024438675,0.08175329,-0.015671248,0.0033097372,0.02399986,-5.3913795e-33,0.04941141,0.008132134,0.053608157,0.06398231,0.01705135,-0.00027114304,-0.060101464,0.007971946,-0.0014810443,-0.015550298,0.027174337,0.07343211,0.028267793,0.07990656,-0.07370044,0.0005195534,-0.039001476,0.0068330346,-0.026473531,0.079388626,0.0007179711,-0.03306126,0.022702917,0.058315434,0.008461019,-0.02131612,0.06444187,-0.0046332716,0.010043024,0.012406602,-0.008381581,0.0671763,0.03636509,0.02502358,-0.022117563,-0.0029583257,-0.086600184,-0.10860552,0.017834919,0.0474186,0.03718237,-0.05730584,0.031950697,-0.04429728,-0.04198536,-0.006574408,0.0016571272,0.1431667,-0.022400081,-0.05818543,-0.11411325,0.021171123,0.03397019,0.0051536714,-0.023615077,-0.008305507,-0.053143602,-0.034820512,0.028512059,0.010582416,0.03605596,-0.03262828,0.0066704424,-0.062774494,-0.013731985,-0.0873477,0.010823395,-0.018997528,0.018307168,0.032842487,0.018846294,0.010995529,-0.00040599477,0.07043079,-0.017817538,0.057951305,0.0409429,-0.042522743,0.031718854,0.04094159,0.032289404,-0.0017056077,-0.027760524,-0.05497223,0.07087383,0.043145046,-0.026882512,-0.13884115,-0.035912313,0.010670727,-0.036934298,-0.020568658,0.1021469,-0.025368072,-0.06608584,2.6322547e-33,0.092797376,-0.0018931312,-0.04799615,0.035118174,0.0095406305,-0.05961182,0.03466504,0.11255793,-0.019647162,0.11752993,0.015961954,0.09535585,0.03556172,0.010107763,-0.014513897,0.020898774,0.08416098,0.020365635,-0.008954532,-0.03250063,-0.023923473,0.12005705,-0.046725657,0.0001596741,-0.017149113,-0.009043854,-0.0022753994,0.026350256,-0.03399366,-0.039110456,0.03262601,-0.017862855,-0.073685795,-0.002631866,0.02128529,0.054287758,0.090265065,-0.116436645,-0.013198529,-0.028234683,-0.04608611,0.030426316,0.002396146,0.057332337,0.06810681,0.020508777,-0.06229003,0.0037944315,-0.07244405,-0.036382977,-0.029412745,-0.041275114,0.06664373,-0.05303073,0.031096093,-0.0051272586,-0.04852613,-0.015865285,0.029724136,-0.04297936,-0.14275694,0.026194628,0.01497716,0.091198206,-0.0015063793,-0.044370983,0.017785212,0.03845992,-0.08921192,-0.020166429,0.022941755,-0.07445279,-0.0721255,-0.021176035,0.0034842284,0.065042034,0.051173367,-0.027366577,-0.05310683,-0.006484668,-0.059067223,0.057866145,0.042329647,-0.115524866,0.007974675,-0.05925571,0.010546679,0.012486424,0.053201344,-0.009514923,-0.028006025,0.05552967,-0.053380687,0.006058046,0.015767358,-1.923612e-08,-0.017174428,0.09415256,-0.1495542,-0.0031885048,0.10779155,-0.0140675055,0.017073462,0.028570337,-0.10149787,-0.026267495,0.017898872,0.05158588,0.009294815,0.015966311,0.14227642,0.04916874,0.040566072,0.023583373,-0.0037832276,-0.100531176,0.07466216,0.03757339,0.012027078,0.05030853,0.022698341,-0.00031790804,-0.009318167,0.024743445,0.0017745439,0.037159156,-0.027474275,0.11596296,-0.07547592,0.011899977,-0.021102656,0.01652037,-0.06274518,-0.05604901,-0.01114718,-0.04635106,-0.024541328,0.016083775,0.03030465,-0.018899685,-0.030512173,-0.061146952,0.01875337,-0.052079897,-0.09890313,0.027694054,-0.03434261,-0.015126674,0.0650217,0.069583036,0.050078504,0.0072749276,-0.05924255,-0.019518644,0.0406413,-0.016107833,0.093840964,0.048343692,-0.038125567,0.017267825]	2025-11-27 23:15:50.83945+00
5	2	user	Nothing just wanted to say i am a software developer	[0.014243584,-0.005702632,0.04751415,-0.017439086,0.030673442,-0.11520229,0.032631814,0.07307685,0.020861655,-0.004041399,-0.07787243,-0.084183216,0.012039563,-0.04997555,-0.0016482191,0.073641665,-0.004341011,-0.09169619,-0.0007082957,-0.043959305,-0.05310806,0.028289158,-0.027304437,0.019985318,-0.014586989,0.033771094,0.027064871,0.015612096,0.08299819,0.036881562,-0.081431754,0.030599818,0.10472772,0.038888186,-0.0008307743,0.03208475,0.011076286,-0.065344684,-0.011069178,-0.07575233,-0.07359215,-0.01714364,-0.0108836135,-0.0025248944,-0.007246704,-0.093199365,-0.0022825496,-0.08218528,0.035362273,-0.010135063,-0.022877948,-0.060767554,-0.0637357,-0.038817458,0.03274984,0.035677068,0.0040084254,0.041863516,0.013916046,-0.0138633195,0.055701975,-0.047212005,-0.021203894,0.07197821,0.012886836,-0.016295532,-0.052781735,0.025220178,-0.030390259,-0.09353589,-0.031730566,-0.034104127,0.0032045073,0.083989166,0.0014399671,-0.08802715,0.045482017,0.021522567,0.090128556,0.027259357,0.021296002,-0.054857824,-0.07847749,0.052915324,-0.059304025,-0.002543762,0.0663525,0.06379525,0.004559926,0.021301389,0.026431352,0.022407135,0.013219931,0.0072610327,-0.03445515,-0.027377652,0.035791542,-0.03419348,-0.08374247,0.092194,-0.003341152,-0.012444945,0.03269854,-0.06873417,-0.077237725,0.07791529,-0.0011013066,0.049901877,-0.026377691,-0.0077824136,-0.058460698,0.00047792192,-0.08318669,-0.043240253,0.05343232,0.04342361,-0.09464102,0.09698358,0.028442105,0.033365805,-0.031494528,0.09611756,-0.14087589,0.0046340264,0.01710064,-0.03500927,-0.027672084,-6.365118e-33,0.06472424,0.035353526,0.002777594,0.10639978,-0.04046002,-0.044121332,-0.009258229,0.064182274,-0.027578536,0.0022950468,0.122980945,-0.02266946,-0.05263293,0.028412327,0.061752643,0.04471948,-0.0016356664,0.01869676,0.011927416,0.0015383677,-0.046422184,-0.06807052,-0.045176316,0.047681402,0.024040552,0.09045776,0.01054083,-0.09384765,0.06567889,0.0070246393,-0.044299234,0.009678218,0.022522777,-0.06699475,0.044702023,0.016163062,-0.034912813,-0.06849695,0.028772306,0.025615973,-0.062266134,0.0063801627,-0.015768882,-0.056321006,0.075737484,-0.018960392,0.029708335,-0.015268626,-0.054418445,0.078753494,-0.042626627,0.042255096,0.046955045,0.08729817,-0.031297155,-0.015732387,-0.030967383,0.031899247,-0.0044202358,0.07682576,-0.03138555,0.017763885,-0.08968656,-0.06782217,-0.07634418,0.00063316885,0.05816785,0.06685808,0.17325398,-0.034941766,-0.02772609,-0.018913288,0.08499897,0.052025225,-0.07843012,0.0051955213,-0.059410725,-0.023980416,-0.023708068,0.027392834,0.0012530605,0.07597781,-0.030001659,-0.03609253,0.009136709,0.07339672,-0.0102718575,0.048308983,-0.0020850182,0.056053713,-0.021375917,0.0283687,0.0005905171,0.027929537,-0.04058466,3.0223128e-33,-0.049681537,0.010004087,-0.0384731,0.0030679759,-0.0068822023,0.032860074,0.040029354,0.07101614,0.03327557,0.10315418,0.05466787,0.047452632,-0.048686005,-0.0131700905,0.0019762705,0.0023522582,0.00084398314,-0.018149145,-0.057075147,-0.032228377,-0.09975333,0.11783751,-0.060990557,-0.029777333,0.06770565,-0.027634311,-0.021784546,0.025817424,0.0137766395,-0.0029252179,0.098640114,0.053288437,-0.16394953,0.020075904,0.072315715,-0.028100535,0.06445258,-0.06978812,0.013033392,-0.010961777,0.013565305,-0.04121986,-0.009668727,-0.047420148,-0.033805385,-0.066251285,0.013968316,-0.015472513,0.09535462,-0.04418873,-0.025381556,-0.0008766061,0.09102078,-0.06695894,0.0128644295,-0.003433563,0.003780752,-0.033063196,0.049154237,-0.05783967,-0.05571816,0.043212634,0.072766334,0.013508563,-0.04600063,0.028264184,0.022186402,0.030919537,-0.08433361,-0.101786286,0.04904808,-0.0062065544,-0.044671636,-0.022483133,-0.07209951,-0.065967366,0.006086074,-0.10908298,-0.08165646,-0.019792423,0.04348605,0.046363138,0.030485203,0.01953575,-0.059892077,0.009079331,0.010612448,-0.0183561,-0.02080428,-0.03951287,-0.068692856,0.08917602,-0.034200385,-0.0021645252,-0.016868876,-2.0654587e-08,0.005496899,0.01022551,-0.004243821,0.020240052,-0.037422683,0.04356917,-0.041083097,-0.003952667,-0.016908672,-0.03789859,-0.0027276694,-0.049575735,-0.11903492,0.021748886,0.15024187,0.020173347,0.005541699,-0.012991352,-0.0072428035,-0.09817001,0.039463315,0.073516116,-0.03539774,0.05784985,0.026342902,-0.029471472,0.05901931,0.09744857,-0.01929911,0.03630966,0.023099896,0.053983368,-0.017668134,-0.011249491,0.07488284,-0.04772988,0.09315848,0.005147539,0.036392648,0.0064696455,-0.066368416,0.04446939,0.06664009,0.06617326,-0.114247456,0.02746835,0.0042760316,-0.05078841,-0.021557935,-0.035226557,-0.007978084,-0.026368335,-0.021652604,0.008172958,0.032381326,0.072710626,-0.065921456,-0.022495473,-0.050739665,-0.02530981,0.050320234,0.030715134,0.012832654,0.02862538]	2025-11-27 23:16:17.292698+00
6	2	assistant	That's interesting, Abhishek, what kind of projects have you been working on as a software developer?	[-0.05986227,-0.026798781,0.017813677,0.021501036,0.039599873,-0.095781416,0.01763556,0.027167708,-0.035716306,0.012545873,-0.07696706,-0.02147123,0.024156345,0.0028075776,0.02334132,0.06870638,-0.047656465,-0.06452729,0.044133604,-0.07809146,-0.05525881,0.0028887999,0.04146993,0.03925247,0.056408476,0.051810205,0.07214268,-0.012591378,0.007571611,-0.08200892,-0.06652868,0.030239051,0.032291252,0.027801387,-0.00019281753,0.09216689,0.0010807685,-0.044023972,-0.01813269,-0.06661862,-0.060348503,0.025099425,0.068843156,-0.029984666,0.0007385828,-0.15522791,0.029616112,-0.07073365,-0.023847017,-0.050315678,-0.018004151,-0.09256868,-0.08231782,0.02339872,0.004555657,-0.08075876,-0.019204207,0.049671497,0.03906027,-0.032176208,0.04460029,0.035276618,-0.06098607,0.05051748,-0.007547294,0.07262709,-0.045823045,0.09684927,0.022800568,-0.05169441,-0.0476271,-0.011852795,-0.034790363,0.055863615,0.04061353,-0.08824237,0.018084934,-0.01453586,0.047471363,-0.09554016,0.010873587,0.003157612,-0.024083273,0.07780555,-0.021491878,-0.006008755,0.04590096,0.082596704,0.0010612253,-0.017925726,0.0008650281,-0.024311958,0.067128256,-0.015580404,-0.02710136,-0.030083088,0.052372023,-0.027461655,0.019710341,0.05247132,-0.081673846,-0.02816676,0.048352305,-0.042697243,-0.03701068,0.048191015,0.049742825,-0.040581383,0.016214516,0.0018870662,-0.07427759,-0.009471107,-0.046158805,-0.044704475,-0.0006592351,0.028500874,-0.04177176,0.048678957,-0.008656899,0.08128465,0.018547421,0.10471774,-0.077762514,-0.024583615,-0.018640345,0.034072448,-0.036438115,-4.0276734e-33,0.052066565,-0.030455545,-0.05186051,0.1283588,0.05511998,-0.100316614,0.024113907,0.10869534,-0.03212875,0.048671413,0.12231872,0.057372283,-0.057740152,0.06637671,0.09349949,-0.08487239,-0.035978023,0.003996749,-0.05783789,-0.030636866,-0.048409097,-0.047835577,0.027158383,0.08099219,0.09696434,0.050186507,0.04405961,-0.05561615,0.07518634,0.029510599,0.039686397,0.07884919,-0.019747458,0.0075388364,-0.05138657,0.057994552,-0.03235038,-0.11331163,0.09139748,0.09207227,-0.08769633,0.014667034,0.010857445,-0.08286261,0.050495595,-0.06451235,0.005261821,0.021472013,-0.024204783,0.01850969,-0.03843041,0.057341654,0.0012522865,0.013023215,0.047568433,-0.030435387,-0.010000298,-0.07215447,0.0066585196,0.093606964,-0.026034681,0.061147444,-0.041500695,-0.07599739,-0.07035289,0.07947659,0.028459078,-0.0037457286,0.08903352,-0.018499495,-0.028103331,0.019287001,0.034978624,-0.014233042,-0.068902865,0.0037461251,-0.097846575,-0.043868933,-0.085443236,0.05157315,-0.048415057,0.027231399,0.023827316,-0.030670874,-0.013624442,0.06411157,-0.0005576442,-0.023420628,-0.03651604,0.017794676,-0.018753428,-0.02592465,-0.0074716844,0.0016273267,0.008120037,7.4236247e-34,-0.081822395,-0.03336488,-0.0726988,0.029937018,0.059923943,-0.010446992,0.018137181,0.0133330105,-0.00092758215,0.061766192,0.02983858,-0.03199454,-0.015613013,0.021396311,-0.036428027,-0.025788113,-0.034164988,-0.048773635,-0.021944715,-0.0246885,-0.049116865,0.12092159,-0.013864214,-0.015609768,0.07410982,0.014511277,-0.0726534,-0.07801558,0.0011513375,-0.0054122983,0.009176126,0.018956756,-0.07982442,-0.06519869,-0.016549341,0.02764227,0.030833706,-0.064095594,-0.025057765,-0.07818785,0.06459264,-0.05194736,0.02841726,0.014132415,0.023293912,-0.011588413,-0.07413344,0.06142704,0.0045923768,-0.120311566,0.014752943,-0.013175906,-0.009765627,-0.095459886,0.0321247,0.05095853,0.051232003,-0.032733515,0.03681906,0.024802163,-0.038499184,-0.028705806,0.11292939,0.027285945,-0.0680894,-0.011198262,-0.008508421,0.017622136,-0.09010575,-0.057560064,0.06910557,-0.021934051,-0.04291177,0.033547726,-0.11811389,-0.04484016,0.042784993,-0.034043234,-0.08129235,0.006294904,0.035299357,-0.026313152,0.05853429,0.0129759265,-0.0335848,0.0456291,-0.06525621,-0.029192338,0.0027024883,0.020961115,-0.08896686,0.07653509,-0.0013724208,0.048387114,0.021324584,-2.7166106e-08,0.03301213,0.0904249,-0.031554196,-0.0011236395,0.014133192,0.022659741,-0.038634695,0.07924589,-0.03314532,-0.02864419,0.02141684,-0.019832956,-0.021783905,0.07543323,0.07156088,-0.031364568,0.09496919,0.047166158,-0.02699222,-0.10659506,0.03993155,0.1144171,-0.0064590885,-0.0031910746,-0.052062232,-0.059545435,0.022940231,0.019537184,0.012230137,0.009736086,-0.00075813784,0.115164846,-0.020436998,-0.010153729,0.08656977,0.017116195,0.08291743,0.011318655,-0.028785726,0.030008512,0.0010668887,0.05198932,0.044929884,0.058054887,-0.020623252,-0.00781524,-0.06646774,-0.031673502,0.01058587,-0.006786749,0.007506939,0.015666142,-0.04165307,0.009222332,0.078479946,0.022661448,-0.026655298,-0.07595192,-0.046819985,0.015802916,0.052073922,-0.015183623,-0.026199836,0.0792291]	2025-11-27 23:16:23.048477+00
7	2	user	My name js Abhishek. I am a software deveoper and i love coding.	[-0.11540795,-0.065577604,0.0016192453,0.0016165314,0.03239275,-0.09965267,0.1125145,0.054390185,0.0009772237,0.01791601,-0.08465579,-0.07332023,0.037646282,-0.04476599,0.04003863,0.02275379,-0.10081336,0.017947359,-0.01030554,-0.0963284,-0.012535767,-0.04962701,-0.021887802,-0.038123026,0.030014444,0.041431233,0.041856393,0.028088788,0.007882792,-0.07143446,-0.030111736,-0.018186033,0.080594584,0.0644782,0.08767082,0.06716286,-0.06558547,-0.080100365,-0.011843233,-0.012361232,-0.10914902,0.022898866,0.0022605078,-0.016743874,-0.039854035,-0.058870662,-0.038820047,-0.03092195,0.034049135,0.057287637,-0.006716716,-0.04919689,-0.0005765509,-0.045392428,-0.0065441453,-0.0030618745,0.023850702,0.020251844,0.0064588464,-0.0032235223,-0.016697198,0.04637282,-0.030943222,0.0525547,0.040060766,-0.00745201,-0.013609704,0.048227686,-0.009519976,-0.026249925,-0.072054274,0.014262444,0.009098338,0.0599138,0.05545935,-0.10256234,0.033690155,-0.005240706,0.06358147,0.032443233,-0.0741014,-0.048190743,-0.1030365,0.06309705,-0.046395678,0.043388005,0.044480592,0.09908539,0.0072626555,0.01713541,-0.032794256,-0.061918523,0.040395737,-0.023468893,-0.08142478,0.009729599,0.105523214,-0.01130491,-0.074014716,0.027839882,-0.055844452,-0.00069852575,0.04073229,0.039864827,-0.031389657,0.07256484,0.013448596,0.08114927,0.06426998,-0.052982382,-0.012108042,0.01639006,-0.04464585,-0.07228522,0.07249928,0.047520082,-0.007869188,0.015184543,0.08601738,-0.0066303546,0.06472602,0.08534292,-0.15666158,0.010836975,-0.008846279,-0.0057035177,0.011815135,-2.9272495e-33,0.033300668,0.008092583,-0.013334416,0.06063808,0.0038630553,-0.040544584,0.006568281,0.0914689,-0.14500524,-0.016712375,0.030427942,-0.024439812,-0.019221462,0.06447945,-0.03463501,-0.009368312,0.0144866835,-0.012220869,-0.01879329,0.042936776,-0.022617279,-0.08821073,0.0041274168,0.13443244,-0.017483817,0.016369078,0.01856404,-0.028955538,0.038008552,0.030404117,0.0060303784,-0.015963888,-0.06922613,-0.02450223,0.024844635,-0.03882144,-0.01762369,-0.03690486,-0.039795514,0.09546907,0.017666249,0.005988548,-0.07684732,-0.028580591,0.09804958,-0.043242175,0.035628114,-0.04859346,0.011742255,0.015635695,-0.05436605,0.040887244,0.042333633,0.07377006,-0.038653936,-0.0257917,0.028558223,-0.064280525,0.007619219,0.033316925,-0.004202683,0.047481894,-0.0125104515,-0.011133203,-0.023673493,0.0027670444,0.058858614,-0.0070520286,0.053844687,0.0028614444,-0.050161134,-0.019209184,0.069417804,0.10966105,-0.04756464,0.06413333,-0.0043235878,0.0037023877,-0.06042666,0.0060403263,-0.0146939745,0.047216866,-0.030057063,-0.015393286,0.10999234,0.052845333,-0.035694737,-0.06461464,-0.026328793,0.025921518,-0.006323327,-0.009789616,0.031243892,-0.04084579,-0.044817694,6.048204e-34,-0.008365446,0.00064569426,-0.07350197,0.030248193,-0.057859555,-0.08582191,0.0077446164,0.07696437,0.023366986,0.08231844,0.019026693,-0.013891561,-0.028328128,0.027439674,0.013373064,0.045140937,-0.08147821,0.0049011214,-0.07115872,-0.04439811,-0.039686676,0.11718711,-0.0507749,-0.027684873,0.05281925,-0.049782462,-0.041713525,0.06994224,0.013009224,0.016447958,0.035282828,0.019742958,-0.084013805,-0.071825735,0.047469385,-0.07456414,-0.010560838,-0.05215197,-0.0061761555,-0.010716704,0.0045591528,-0.02690015,-0.04908118,-0.031099563,-0.0018921916,-0.009217453,-0.027631652,-0.0017251458,0.021280842,-0.078908555,-0.0077574803,-0.0052617057,0.048995886,-0.115058996,0.0561441,0.004063841,0.046434015,0.008699386,0.027972197,0.018516265,-0.066945784,0.0027778589,0.13778353,0.06006172,0.06309383,-0.039872218,-0.043434344,0.017671715,-0.029736934,-0.14906892,0.020093061,-0.00094530085,-0.021892395,0.03114485,-0.08872734,-0.03376539,0.028246703,-0.0448933,-0.046999156,0.0490015,0.07808463,0.07347771,0.016731873,-0.007695242,-0.049795747,0.056025863,0.06241048,0.0392597,-0.08102261,-0.09086892,-0.021266688,0.12123768,0.082575835,-0.043904435,-0.061086275,-2.2314163e-08,-0.062224634,0.0114519885,0.018677061,-0.032760635,-0.017652538,0.054637086,-0.054170232,0.0073298765,0.042635094,-0.04211691,0.064963095,-0.010034831,-0.0065534757,0.068424076,0.14890054,-0.008228336,0.036543712,0.07129243,9.158688e-05,-0.012957455,0.05023101,0.028303318,-0.03422895,0.020233369,-0.022499355,-0.014711602,0.10893909,0.012385444,-0.010368855,0.032090545,-0.049011387,0.061406065,0.038016118,0.0058049806,0.035861425,-0.04563144,0.042948864,-0.03295329,-0.0358118,0.0050803022,0.021743461,0.0674993,0.0709585,-0.006967601,-0.11171453,0.043591894,0.03795812,-0.09758468,-0.03239984,-0.019295309,-0.044027697,-0.023206282,0.0026759019,0.043363046,0.07448487,-0.014043715,-0.07898321,-0.0029480818,0.02904254,0.012472356,0.031197386,0.10211878,-0.0032181812,-0.011750431]	2025-11-27 23:16:50.588616+00
8	2	assistant	Abhishek, it sounds like you have a real passion for coding, what programming languages do you enjoy working with the most?	[-0.047560293,-0.07288751,-0.002562817,0.038493916,-0.032481045,-0.07830258,0.08220644,0.036817923,-0.041343488,0.010436262,-0.082971424,-0.06982255,-0.010939229,0.02421911,0.08986222,0.044057008,-0.06453757,-0.056977473,0.029427107,-0.077569954,-0.029598184,-0.040041275,-0.011584415,-0.0070818462,0.12587559,0.08735394,-0.00087147,-0.008677412,0.0514542,-0.06766752,-0.09872937,0.055062674,0.05754621,0.068254635,0.039967358,0.018122124,0.037835058,-0.122138806,-0.020193573,-0.05036984,-0.11284676,0.12337599,0.094926916,-0.042473726,0.012376846,-0.031092463,0.0021459348,0.008614448,-0.059622094,0.037464768,-0.05212004,-0.06163434,-0.033696394,0.0024249787,0.0018690616,-0.04570281,-0.00658038,0.03492984,-0.025512403,-0.08024551,-0.040186293,0.012222352,-0.008498569,0.058171585,-0.06224244,-0.002620302,-0.012664134,0.07599381,0.014363544,-0.024343494,-0.09082104,-0.019252436,-0.039079867,0.12176205,0.112360984,-0.0984363,0.054750208,-0.06882482,0.028502267,-0.044390097,0.044479933,0.03625435,-0.12006974,0.05419574,0.0174611,-0.005760626,0.035523154,0.10778823,-0.020722799,-0.007979222,-0.0130455475,-0.047208432,0.06794498,-0.008566034,-0.04119456,0.051103283,0.098826244,0.01936955,-0.030308247,-0.004908819,-0.052936804,-0.066360936,-0.0071289088,0.015936173,-0.03371843,0.01346847,0.025305996,0.020454235,0.016761824,-0.0034393016,-0.0110026635,0.014524698,-0.019807506,-0.033766083,0.034601904,0.063126706,-0.01947354,0.04115907,0.07590197,0.05863474,-0.034585737,0.06264862,-0.1253865,0.049994566,-0.019972187,0.0023475385,-0.0057702153,-4.447127e-33,0.014933485,-0.020284085,-0.03919528,0.011106459,0.045712106,-0.025608176,0.07109951,0.046695568,-0.080176055,0.034396775,0.015419777,0.046631876,-0.042499397,0.09132622,0.02217252,-0.05314255,0.03836187,0.006970652,-0.0511218,-0.0024330446,0.025311291,0.061232723,0.024237659,0.088668466,-0.0025114196,-0.012029055,0.050941862,-0.014422422,-0.010334436,0.011813017,-0.011973962,0.002385869,-0.07184719,-0.0029452133,0.011528053,-0.013643989,-0.015070015,-0.056990918,0.06291941,0.029402778,-0.012558607,0.055049405,-0.012243041,0.0048044333,0.05376531,-0.010505524,0.0066738715,-0.018200673,-0.06273051,0.03905521,-0.078520566,0.056918226,0.025924088,0.07799809,-0.0062518925,-0.013527376,0.030788856,0.001562458,-0.03997794,0.07212676,-0.07535105,0.044816058,0.03810319,-0.056676846,0.03614824,0.06140682,0.0037701046,0.0049744346,0.05199553,-0.013199499,-0.045485422,0.025597228,0.04204683,0.04389211,-0.095504105,0.052718654,0.005978053,-0.06483564,-0.0039105914,0.045275323,-0.03791387,0.010038676,-0.01401763,0.006903199,0.031142257,0.04655696,0.04132856,-0.033346504,-0.016437415,0.03885671,0.015831675,-0.08648088,0.09806978,0.006359862,-0.00015628048,1.771666e-33,0.022358324,-0.024421304,-0.017798934,0.03988177,-0.04516148,-0.050287325,0.057352748,-0.017663887,-0.018746177,0.0472264,0.0398486,-0.04476048,0.011164461,0.100962915,-0.0027419375,0.0029231305,-0.07156477,-0.041038226,-0.015331673,0.0243101,-0.05316754,0.09169826,-0.054996204,-0.006665413,0.023229275,-0.031057438,-0.11531423,-0.050791424,0.0026982606,0.03399269,-0.022122113,0.039889287,0.022334116,-0.06514773,0.07546137,-0.045793135,-0.0010412808,-0.030426368,0.01917426,0.017247025,0.05991353,-0.0429211,0.026161367,0.05316389,0.03410091,-0.00029892763,-0.078232236,0.03680251,-0.022644099,-0.072429076,-0.027783768,-0.03667672,0.050973214,-0.14045413,0.067574956,-0.039065927,0.01874158,-0.061224665,-0.034660723,-0.009753981,-0.071573436,-0.015543213,0.12916607,-0.0014076926,-0.026950598,-0.026479125,-0.066837505,-0.021149961,-0.05662255,-0.12389738,0.07234186,0.025375495,-0.022247517,0.032886297,-0.12109513,-0.044579137,-0.00018773772,0.0056686983,-0.03725233,0.05841802,0.068286814,0.007912928,-0.01608998,0.059499048,-0.014084384,0.118019424,-0.036477588,-0.025126342,-0.020642793,-0.042001996,-0.032097377,0.13798971,0.058105193,-0.03515954,-0.021749396,-2.2950845e-08,-0.013344602,-0.029559854,-0.037475094,-0.014829144,0.010783222,0.030304583,-0.024823492,-0.01613054,-0.082692906,-0.025720794,0.07264461,0.0064410847,-0.022488572,0.008950813,0.07394956,0.020655591,0.04138384,-0.039543137,0.028364995,0.013913397,0.060843058,0.014178493,-0.051077582,0.043196395,-0.10796825,-0.076848485,0.060099162,0.011329692,0.0651323,-0.011811233,-0.052826036,0.003129137,0.016307482,0.0098020695,0.020521771,-0.054661803,0.033583246,-0.057726484,-0.068655565,0.012751373,0.08737735,0.007881907,0.011569173,-0.018324135,-0.031016024,-0.038534347,0.03678792,-0.11822808,-0.0032319436,-0.054959744,-0.025501832,-0.06523572,-0.008060055,0.057084728,0.10683278,0.028535774,-0.13914475,0.0061765565,-0.022439798,0.10565414,0.016564673,0.056231797,0.010393129,0.0639843]	2025-11-27 23:16:57.89128+00
9	2	user	Naah i was just kidding	[-0.038240343,-0.040281393,0.029066289,0.0129957115,0.022708964,-0.015057901,0.021219242,-0.019805001,0.0399033,-0.024578875,0.024290979,-0.03906746,0.020494482,0.0069764024,0.014119296,-0.0603222,0.037770305,-0.00972671,-0.05546887,0.032017197,0.033578027,0.11875523,-0.06147839,0.01611815,-0.0056059044,-0.051387545,-0.012173405,-0.020779809,-0.011356251,0.050544366,-0.020727005,-0.0048571434,-0.024430167,0.02072952,-0.09378391,-0.070806,-0.02782433,0.07211148,0.0021616623,-0.031038232,0.0505202,-0.015543566,0.043270912,-0.0361234,0.07494524,0.0063512265,-0.034601036,0.03339959,0.009495693,0.013213969,-0.0587569,-0.033538047,0.0042398344,0.003783144,0.07510318,0.0028404226,-0.056343842,-0.047086634,0.02006853,0.0018137585,0.026447574,-0.020502353,-0.034041315,-0.046047524,0.05792414,-0.04914745,-0.0696744,-0.02696454,0.02058838,0.025059838,0.06660729,-0.04658773,0.0026084844,0.057598207,0.006190557,0.009546451,0.022079129,0.04250787,0.0347523,0.08034539,-0.003244791,-0.19546337,0.039997432,-0.013612995,-0.04829851,0.030326445,-0.0070448546,-0.08073819,0.0027764866,-0.042932637,0.008527334,0.053882685,-0.021306556,-0.0032951979,0.014744742,-0.109747626,0.0042069294,0.046049014,-0.060261697,0.1292394,-0.010944099,0.0149194915,0.14045838,0.0747082,-0.023687236,0.043350924,0.012018727,0.07352248,-0.033843312,-0.054417074,-0.032093763,0.06100457,-0.06572773,-0.008330462,0.036385838,0.024877984,-0.023687115,0.034924544,0.046874426,-0.04947703,0.039877377,0.004594177,-0.04800716,0.10043472,0.017898453,-0.027070671,0.017243374,-1.7763968e-33,-0.010125196,0.057662636,0.0538035,0.050158393,-0.027930489,-0.031947944,-0.065541245,0.05653969,-0.098239094,-0.13155006,0.12631424,0.07238713,-0.062033713,0.019655874,0.059952214,0.03033436,-0.063367635,-0.042140994,0.043969817,0.020485286,-0.037568446,0.00073976605,0.01453334,-0.068848595,-0.020920023,0.026789492,-0.045895305,-0.023639807,0.042591467,0.03570586,-0.048267215,-0.016829943,-0.07626707,-0.053323038,-0.007224761,0.028160155,0.028978651,-0.07559824,-0.023327777,0.028253436,0.005665501,0.011741132,0.018861912,0.01628941,-0.006472289,0.025180412,-0.08363912,-0.010084942,-0.028995385,0.0366847,-0.011438543,0.031381916,0.035370965,-0.044904955,0.062369585,-0.008445258,-0.013267897,0.06621548,0.15932903,0.083319485,-0.0013775947,-0.012307408,0.008893086,-0.035346076,-0.11292569,-0.029268982,0.011791331,0.099182636,0.021939266,-0.008742869,-0.0023787138,-0.036756273,0.040115353,0.011176717,-0.04255352,-0.011622154,-0.06680119,0.07300481,-0.022770438,0.0046857987,0.060244873,0.045072194,-0.028368093,-0.030500464,-0.0931473,-0.05644102,0.028453914,-0.020487234,-0.046018258,0.023482313,-0.042517226,-0.013520426,0.07660829,-0.09565758,0.0019991598,3.4371903e-34,0.04633244,0.041863702,-0.020629596,0.06951949,0.046998713,0.033793345,0.076753624,0.103693515,0.039173488,-0.011542392,0.0013504602,-0.0071376334,0.033446793,0.02651842,0.0963823,-0.075974636,0.060605835,0.027790124,-0.08027932,-0.06742215,-0.031756464,0.007271566,-0.008850721,-0.039294578,0.043567523,-0.01816987,-0.065324344,0.08951246,-0.11548269,0.040743694,0.0032518539,-0.00087998627,-0.16506718,-0.016066246,-0.015717404,-0.08515132,0.0055029066,0.02182612,-0.066757225,-0.08348318,-0.03840316,-0.09715564,-0.021875123,0.049345076,0.019855198,-0.07375908,0.061840408,0.06938687,0.019518398,0.07332688,-0.038675323,-0.025794193,0.0057358313,-0.021344552,-0.0575262,0.010138656,0.005999721,0.0022445768,0.03693318,-0.03584415,0.028578125,0.013486645,-0.054034937,-0.10151085,-0.052021846,-0.007888235,0.007838385,0.03563482,-0.054474913,0.0054391064,0.028726876,0.13633338,-0.031430155,-0.05855286,0.0048108376,-0.06815742,-0.017632186,0.02717415,-0.009632042,-0.051933266,-0.0116293235,-0.00584778,-0.0026646361,0.060565762,-0.005314089,-0.0057100886,0.05030513,-0.044053823,0.010321464,0.0154879205,0.042665977,-0.0010992545,-0.009634574,0.052966226,-0.05493067,-2.2870426e-08,0.054388452,0.12622279,0.052943844,0.00613592,-0.10378115,-0.011559019,0.065036535,-0.012055778,-0.0038321489,0.05463826,0.13151765,0.10954218,0.053167805,-0.036681183,-0.0010971854,0.057146538,-0.0009422793,0.022938637,0.03452338,-0.040180065,0.016903225,0.049541682,-0.031280674,0.03834484,-0.024405753,0.002991665,-0.013388322,-0.006182988,-0.0042960644,-0.021838648,-0.0073182536,-0.027761798,-0.022003336,0.022958161,-0.022162031,-0.04806271,0.107078254,0.074227445,0.0027728807,-0.080863245,0.014338009,-0.0692756,-0.010890257,0.07246069,-0.059159067,-0.05556843,0.0897928,-0.012232317,0.055705115,-0.0923919,-0.021932708,-0.0025455966,-0.002866395,0.06992166,0.09364494,-0.060185753,0.0160276,-0.04705402,-0.01194128,-0.03789711,0.08942819,-0.1211555,-0.012871119,-0.0012155502]	2025-11-27 23:17:18.901254+00
10	2	assistant	You were just joking, so what do you actually do, Abhishek?	[0.03213869,0.04721108,0.026465217,0.019003952,-0.062196326,-0.08578616,0.045453716,-0.0075083557,-0.024835162,-0.0012686446,0.006395811,-0.14241001,-0.0073734056,-0.06694045,0.023763124,0.022521697,0.0025207892,-0.013477007,-0.07495438,-0.079393454,-0.009836694,-0.010913326,0.038946312,0.045541104,-0.010809255,-0.020478226,0.03367746,-0.011889378,-0.021574678,-0.05414193,0.007122439,-0.0036923992,-0.020966278,0.02863853,-0.13022666,0.11452923,0.027302157,0.08160093,0.06379621,-0.043518335,0.09000656,-0.034609087,-0.006574786,-0.038502626,-0.043501414,0.049080353,-0.013324087,0.0725634,-0.00023859667,-0.011531565,0.048766423,0.024943028,-0.07184812,0.10834097,0.049227346,0.0052256035,-0.08882217,0.0066195657,0.015699359,0.025005499,0.061493497,0.047228083,0.008584045,0.06699049,-0.0055127805,-0.034889597,-0.050975543,0.043908354,0.008266516,0.060516737,0.043890376,-0.07662721,0.0075862845,0.041991707,0.003718415,-0.11217455,0.0067644943,-0.059221506,0.064006954,0.029299606,-0.078641,-0.117215104,0.053106744,0.06918951,-0.033477698,0.03894951,0.03412913,-0.019584363,-0.05739681,-0.0031083848,0.050465014,-0.09731744,0.030331895,-0.024500119,-0.07234427,0.01886412,-0.0019409688,0.027252842,-0.07196756,0.09735843,-0.048153646,-0.03068924,0.09894244,-0.028637677,-0.054813456,-0.020704597,-0.035200004,-0.005113348,0.057748687,-0.07888421,-0.036967427,-0.023495656,-0.053069882,-0.012375103,0.0028693408,0.13094614,-0.029339025,0.025104942,-0.0076949084,0.002349074,0.051917706,0.08791812,0.036836512,0.121537,-0.007281002,-0.025105536,0.023894204,-3.839743e-33,-0.005831273,0.030329341,0.029464388,0.060854044,-0.07201134,0.021364536,-0.016450146,0.01728019,0.010101423,-0.01055668,0.10098468,-0.05374073,-0.026747106,0.038900666,0.009513926,0.018147174,-0.08848023,-0.023883605,-0.000599646,-0.015205396,0.10944932,-0.066737786,0.0021482015,0.07561165,-0.027836112,0.02995294,0.00886814,0.009738462,0.023813153,0.033237398,-0.02106829,0.10692777,-0.118580855,-0.009914267,-0.04403025,0.01657076,0.027962863,-0.0713756,-0.060693383,-0.032422904,-0.055440314,-0.0008843797,-0.06620367,0.05190767,0.0047543496,-0.016981415,-0.007092968,0.05222323,-0.04426159,0.09001251,0.030497678,0.06554197,0.11857112,-0.06560296,-0.03275428,0.013729573,0.0143581135,-0.11176595,0.09273913,0.026407328,0.07477078,-0.042423397,-0.0487834,0.064827345,-0.10664292,-0.006352306,0.009243814,0.02644066,0.051138062,-0.1166956,-0.021881394,0.05250293,0.013548801,0.083370626,-0.117254004,0.005815984,0.028350914,0.0051994985,-0.03036562,-0.010766539,0.05735504,0.05808471,-0.02559064,-0.0015216891,0.033360288,-0.07840202,0.0002991981,-0.024306398,0.038352076,-0.020149173,-0.12772456,0.06507392,0.026671827,-0.026882378,-0.03330676,2.4095636e-33,0.04565257,-0.009951858,-0.067021966,0.037087243,-0.022588806,-0.007566656,0.040451024,0.049848616,0.018007627,0.0588682,-0.012287997,0.053735062,0.012629511,-0.0023180447,0.050510354,-0.025804918,0.001877307,0.0030548691,-0.059050675,-0.025366731,-0.030355806,0.05535333,-0.0068963976,0.017858664,-0.056961406,-0.01014168,0.02353408,0.02048063,-0.09631276,0.00037454613,0.01643429,-0.014963398,-0.06756782,-0.09590867,-0.047979943,0.020415613,-0.008525183,-0.06823544,-0.072800964,-0.07154619,0.012753676,-0.031393968,-0.097883075,0.050448645,0.029083092,0.020638127,-0.03441224,-0.004709629,-0.06493663,-0.03826541,0.034071073,-0.052606463,0.0020443257,-0.068322666,0.03520366,0.024389738,-0.046655506,0.021601746,-0.03770597,-0.05360588,-0.019756872,-0.0045654043,0.05373653,0.07586274,-0.09111685,-0.0030206132,-0.03344208,0.024257548,-0.0039519956,0.025342789,0.04754809,-0.025387488,0.0014952708,-0.012745903,0.001319081,0.016425481,0.0224752,-0.002294888,-0.042364668,-0.019224614,0.038333766,0.018640283,0.04464819,-0.0305323,-0.07875846,-0.0076657617,-0.019820808,0.0058751875,0.013926537,-0.022089174,-0.034659564,0.01933621,0.03436109,0.060349967,0.08379419,-2.7336148e-08,-0.026358824,0.02519708,0.067635536,-0.0074078804,-0.020895265,0.052819353,-0.024809718,0.028335147,0.00429372,-0.111595646,-0.0007206841,-0.041719127,0.071704164,0.018896021,0.18027925,0.020254543,0.14349471,0.054364048,-0.048763365,-0.028101148,-0.0570468,0.023491502,0.07413332,0.046842277,0.035326075,0.028813748,0.05842094,0.03098179,-0.01549272,0.084082745,-0.019145455,-0.0225669,-0.045004997,0.014844311,-0.032733098,0.024217032,0.011743761,0.043534484,-0.0027480556,0.05369588,0.0049252613,0.029134218,0.11544854,0.04750019,-0.040266696,-0.00083668885,-0.034575652,-0.048783,-0.006197841,0.021609407,0.0017588817,-0.10326154,0.014650767,0.087755375,0.007876803,-0.08264516,-0.036944505,-0.06024055,-0.039239507,-0.02426222,0.08752819,-0.05326071,0.029025562,0.01817058]	2025-11-27 23:17:22.54149+00
11	2	user	Arjun, do you remember what i do?	[0.014696696,0.039146874,-0.079491094,0.052621823,-0.028838424,0.031786975,0.125991,0.008371298,-0.011371752,-0.034255873,-0.014489622,-0.039366852,0.0071783736,-0.00018708572,0.022826632,-0.005680137,-0.031349976,0.058485813,-0.055332944,-0.08629136,-0.11271353,-0.019241642,0.045842722,0.027586572,-0.01803466,-0.036226884,0.019001618,-0.060676835,-0.022642585,-0.1019313,0.0411513,-0.0334424,0.0047163707,0.034249738,-0.014251487,0.12007326,-0.095159575,0.010134891,0.0051090373,-0.115478076,0.092015006,0.054014925,-0.012863348,-0.018239066,0.07279705,0.050897203,-0.042128764,-0.029485054,0.039817244,-0.00045172506,0.0068842354,0.042128738,-0.0337874,0.027463993,0.059700616,0.00074973115,0.080399774,-0.0067071915,0.064712375,0.054450527,-0.10173237,0.008388039,0.020749614,0.023006199,-0.05573763,-0.03446766,-0.01206141,-0.047129903,-0.008485448,0.051765397,0.02130892,-0.016221948,0.018986074,-0.018732063,-0.13045818,-0.09107468,-0.06770572,-0.039250575,0.028750941,0.010889563,-0.009410891,-0.010644351,-0.0045622247,0.07492375,-0.006237654,0.05844637,0.055748343,-0.05829695,-0.017221827,-0.06866352,0.06280287,0.016694006,0.058870982,0.0557716,-0.021942286,-0.048544113,0.02502623,0.040718272,-0.09724487,0.06762044,0.030118834,0.019831114,-0.019821258,-0.024069542,-0.10408626,0.0083631305,0.009225634,-0.013565351,0.027468136,0.018544277,-0.069925904,0.034712903,-0.013019196,-0.002616927,0.049746946,-0.032453213,-0.021168891,0.001678853,-0.062197603,0.040222432,-0.019458635,0.06763857,0.06116169,0.10194577,-0.063768275,-0.10088408,0.07058676,-5.4517782e-33,-0.018919889,-0.05679324,-0.03584629,0.038587615,-0.049809035,0.0030672296,0.008806021,-0.015495914,-0.06020181,0.017701395,0.007261528,-0.026601622,-0.035785463,0.048928354,-0.020742161,0.043566715,-0.04457676,0.02120336,0.044550207,-0.0042955955,0.020708548,0.06564843,0.04030903,-0.024319204,0.06486051,-0.04503192,0.040207583,-0.033668496,0.06535505,0.037237477,0.031221075,0.08749346,-0.07869962,0.0024327748,-0.0028314327,-0.044089485,0.017600363,-0.04195013,-0.094868556,-0.0028850527,0.014209017,0.0016948112,-0.014406961,-0.080110595,-0.049340837,-0.03609901,0.11666921,0.064629555,0.019787597,0.008299953,-0.035346273,0.022334414,-0.025782296,0.0013835654,-0.022076607,0.020058764,0.032299478,-0.046562225,0.004752671,0.0653667,0.046088208,-0.03096102,-0.055862274,0.025499102,-0.05437829,-0.011704633,-0.07158409,0.009398446,0.07305111,-0.0640029,-0.012352441,-0.052187853,-0.06977946,0.016125334,0.013378747,-0.022801116,0.012008584,0.05378452,-0.09829158,-0.010068832,0.05634975,0.002673327,0.014756058,0.03622894,0.14867584,-0.06407061,0.076652616,-0.07707768,-0.027489955,0.062448505,0.013076418,0.028278435,0.10984768,0.0025070554,-0.09716144,2.581241e-33,0.006928466,-0.0035090179,0.020506276,-0.032245416,0.07233418,-0.07004843,-0.027719952,-0.04685939,-0.026434388,0.02107289,0.062830634,0.0007620049,-0.05140866,-0.0008661425,0.05392211,0.019558227,-0.017517777,0.09272421,-0.089568295,-0.02627187,-0.087148055,-0.03227854,0.039104212,-0.01951851,-0.02491405,0.051056683,0.06503906,0.043700702,0.00592272,0.003075136,-0.09450849,-0.02566205,-0.11011933,0.0063590207,-0.036464803,-0.037911505,-0.027884398,-0.08896924,-0.002052526,-0.017102227,-0.03844588,0.10338309,-0.024874637,0.06307498,0.01571076,-0.07796338,-0.0068192226,0.09557223,-0.012786137,-0.0052941767,0.04968771,-0.013650541,0.022833342,-0.06481237,0.040322613,0.011977334,0.06941795,-0.027219623,-0.0027413582,-0.059216883,0.011484703,-0.0046732565,0.061669298,0.035347015,0.033048224,0.002684008,0.04858411,0.0025404755,-0.008266287,0.008461871,0.06583078,-0.033401318,-0.06792326,-0.04053893,-0.026057318,0.072564915,-0.06084208,0.07761642,0.016296102,-0.048453894,0.026565688,0.042967267,0.053701214,-0.008173649,0.016857704,0.005757178,0.009436837,-0.04845005,0.0974829,0.0040370245,-0.017850485,0.06855968,0.11265488,-0.043389197,0.049363,-1.4920714e-08,-0.13464125,-0.022079378,0.04619761,-0.034539334,0.06600832,-0.024390241,-0.13139644,0.02312094,-0.037046466,0.0027604774,0.041101385,0.060591094,-0.023025423,0.0011425854,0.07496711,0.014479583,0.12853412,-0.009752148,0.009977025,-0.10861093,0.008253964,-0.0013834742,0.05705358,0.014918366,-0.029871203,-0.019087382,0.017719008,0.06454465,0.0020369138,0.08745858,0.03347397,-0.0045998413,-0.07654289,-0.12680161,0.00822755,-0.0023036036,0.012327287,-0.053518884,0.04292218,0.01640423,0.016526463,0.01847981,0.12863567,0.057017423,-0.021003727,0.042555656,-0.03480914,-0.063549735,-0.022072671,-0.10458029,-0.0445135,0.030577485,0.014121524,0.04828713,0.08289522,-0.025919791,-0.029781103,-0.032613214,-0.027674196,-0.015579377,0.06989577,0.011029876,-0.10044093,-0.054060046]	2025-11-27 23:21:18.197236+00
12	2	assistant	You're a software developer, Abhishek, and you mentioned you love coding, right?	[-0.007850925,-0.015534189,0.015149538,-0.003824466,-0.00079124136,-0.10372788,0.04797903,0.044088922,-0.08009443,0.020369157,-0.10247785,-0.05076147,0.039562844,-0.038353946,0.056086633,0.085718594,-0.1360475,-0.053135484,-0.0153445285,-0.04045754,-0.064314805,0.012766244,0.004869738,0.042278156,0.06618668,0.015833559,0.055295687,0.012289206,0.02440125,-0.013348943,-0.056516368,0.07858871,0.03412508,0.05777259,0.047260582,0.09115902,-0.01857842,-0.058927104,-0.008430813,-0.024833968,-0.07328852,0.052641787,0.054846313,-0.005513471,-0.04832178,-0.08422126,-0.009601734,-0.06257956,-0.03904507,-0.047758948,0.0046099164,-0.008422348,-0.0473053,-0.027712185,0.06154696,0.010735264,0.03314686,-0.0022760006,-0.021022525,0.006432489,0.021650793,0.05780241,-0.031485483,0.10258562,0.04598439,0.022869237,-0.014497953,0.012784949,-0.02561344,0.0118563045,-0.06084592,-0.012269484,0.059571743,0.07974242,0.1085366,-0.08802382,-0.0024518394,0.0132118035,0.04949637,-0.025698358,0.0133887855,-0.035303693,-0.035789445,0.071075246,-0.08278143,-0.019507857,0.07022856,0.060491268,-0.009901608,-0.011213623,0.032944124,-0.041834865,0.07441811,-0.0074189757,-0.043943893,-0.009951485,0.03906015,-0.005392322,-0.10932066,0.00022469128,-0.07848605,-0.040011883,-0.009314177,-0.033959888,-0.06859891,0.031501863,0.0076931873,0.07612034,0.03196429,-0.067414604,-0.037428744,0.0115139885,0.008149338,-0.048456013,0.07136057,0.101849966,-0.049464095,0.017541444,0.0859769,0.060941055,0.041542005,0.10516435,-0.08799309,0.05095786,-0.038260967,-0.11110018,0.045485366,-5.972337e-33,-0.017938182,0.007199076,-0.0043316185,0.061296698,-0.0074237376,-0.05184177,0.013478475,0.0647044,-0.10865951,0.031222055,0.022509519,0.019566573,-0.013195719,0.07841613,0.035812974,-0.00072554755,-0.025998944,0.00047118892,-0.048937496,-0.042605005,-0.0036498748,-0.067085735,-0.015089605,0.066561505,-0.00037283436,0.0125308065,0.048773646,-0.023394017,0.10958755,0.035334714,-0.03949855,0.029119976,-0.08530115,-0.033678763,-0.024591649,-0.015199362,-0.025939442,-0.02393815,0.012687176,0.038581014,-0.068087645,0.010313109,-0.05151816,-0.0061768214,0.1012422,-0.022503633,0.022454346,0.011460947,0.0028752626,0.060065523,-0.026566615,0.07702144,0.111857876,0.047695346,-0.010593547,-0.027660012,0.011287955,-0.059921585,0.056658853,0.08660616,-0.039371666,0.03531456,-0.026287673,-0.058775216,-0.042923804,0.02981404,0.038856316,0.00019141965,0.12063581,0.0037673658,-0.047001395,0.020976495,0.045862097,0.04268221,-0.09319802,0.009681225,-0.0064386223,-0.016558757,-0.04938234,-0.012971901,0.00066119636,0.053536188,0.026559684,-0.03914015,-2.7567792e-06,0.008166025,0.033585314,-0.054026514,0.055094983,0.02174078,-0.035964727,-0.023325298,0.029471742,-0.024810364,-0.04480443,3.2317804e-33,-0.029366745,-0.009997781,-0.018456293,-0.024058752,-0.041665006,-0.037545525,0.05021846,0.03613865,0.0015554364,0.12102681,0.06493581,-0.01977551,-0.094803944,0.012064029,-0.009011816,-0.02720084,-0.092343666,-0.04500744,-0.042277858,-0.047419015,-0.060245983,0.09730991,-0.05152778,-0.036024425,0.02764177,0.008359904,-0.018051773,0.034082163,0.026299577,-0.0074550686,0.040301144,0.00051267364,-0.08411236,-0.08726757,0.0077967653,-0.07794674,0.0144450655,-0.056787252,-0.018213982,-0.010239629,0.009007901,-0.014827683,-0.020691376,0.006289607,0.016162986,-0.011808479,0.025380632,-0.023590473,0.014446278,-0.07133207,-0.018707795,0.023663994,0.067384325,-0.14646241,0.016952584,0.018049527,0.057465497,-0.00606727,0.018912416,-0.023366507,-0.055636678,-0.025213132,0.14673512,-0.0068765907,0.034745973,-0.043797635,-0.0075406656,-0.01494391,-0.02572339,-0.094081104,0.0540111,-0.011976467,-0.083424054,0.013206999,-0.071947,-0.02860975,0.024081921,-0.033795148,-0.10398696,-0.0028673785,0.03547863,0.040471226,0.054146692,0.015449599,-0.096937954,0.03508612,-0.038310364,-0.0522523,-0.047779057,-0.038512576,-0.07106859,0.12519765,0.031171218,-0.05042197,0.028734291,-2.3562567e-08,-0.05530544,0.05040718,0.0110077355,-0.012080683,0.039990168,0.0758265,-0.043030806,0.030195517,-0.065273464,-0.04796727,0.08139015,-0.029247928,-0.023833813,0.07586886,0.1349082,0.03288017,0.10405294,0.010420571,-0.027611064,-0.03967584,0.0622018,0.107477754,-0.011056726,0.041111458,-0.08999758,-0.01923196,0.048312195,0.019644728,0.010863421,0.025915178,0.006561295,0.05975959,0.017716246,-0.012116026,0.056170445,-0.07644297,0.019937323,-0.028199552,-0.054415736,0.01746134,-0.01145934,0.038915712,0.08195713,0.028131027,-0.050022088,-0.06385964,0.046013836,-0.107960455,0.012945358,-0.037431434,-0.01925631,-0.021561315,-0.038540475,0.04793244,0.12531704,-0.015882453,-0.10276325,-0.05356583,-0.007978841,0.010389111,0.06379979,0.045730997,0.05856154,0.02885408]	2025-11-27 23:21:22.810997+00
13	2	user	Hello	[-0.06277182,0.05495885,0.052164827,0.08579001,-0.08274893,-0.07457298,0.06855474,0.018396396,-0.082011394,-0.037384827,0.012124947,0.0035183905,-0.004134336,-0.04378447,0.021807315,-0.005102723,0.019546596,-0.04234874,-0.11035958,0.0054245456,-0.055734944,0.028052496,-0.023158668,0.028481463,-0.05370964,-0.052601613,0.033939313,0.04538862,0.023718528,-0.07312084,0.054777794,0.017047301,0.08136034,-0.0028627208,0.011958111,0.07355855,-0.09423755,-0.081362106,0.04001539,0.00069214177,-0.013393283,-0.054538038,0.005151336,-0.026139844,0.036807027,-0.033959605,0.021093136,0.055948902,0.057781328,-0.0054184333,-0.068413205,-0.09023707,-0.042866826,0.023652645,0.12149356,0.032392815,-0.022659443,-0.023281783,0.04886606,-0.059351552,-0.034066014,0.035962615,-0.08115783,-0.02197948,0.013187931,-0.045855485,-0.07041992,-0.052603327,-0.04802923,-0.07454615,-0.028731756,0.012831798,-0.042921696,0.0053662807,-0.03909762,0.015919356,0.02024351,0.0052667405,0.009581305,-0.004767642,0.048087742,-0.073096566,-0.050344553,0.009653053,0.01349656,0.00043027458,0.019725263,0.06249543,-0.018227207,0.031097203,-0.08885386,0.048132326,0.026074268,-0.011494051,-0.09936174,-0.027338207,0.076215364,-0.0020966616,-0.1235887,0.29806525,0.056306396,0.0784801,0.011043557,0.05240005,-0.0011879792,0.00096576154,-0.054327294,0.026764685,-0.012194156,0.010717053,-3.7194375e-05,-0.03556564,-0.03208552,0.016168773,0.08674971,0.018139428,-0.0110174995,0.049740296,0.022581061,-2.2364427e-05,0.0149390595,-0.0111762965,0.00565934,-0.004114813,0.0031826769,0.023864971,0.01805109,-5.850476e-33,0.05610703,-0.03449848,0.03311174,0.16772287,-0.031038081,-0.0048354007,-0.06106495,-0.06271104,0.02742655,0.06364004,0.043340404,0.060829412,-0.018160818,0.042804115,0.019024156,0.087977946,-0.039132778,0.0441426,-0.004940989,0.051052675,-0.054319076,0.011173145,0.0266991,0.07509662,0.048690215,-0.04354276,0.013338743,-0.10262991,0.052156687,0.022232395,-0.029741721,-0.04227064,0.022984536,0.039574414,0.009094863,0.020864723,0.005092681,-0.062764086,-0.050217602,-0.005224962,-0.053498216,0.029773468,0.02175362,-0.020677958,0.023866154,0.005806612,-0.0012138687,0.022660295,0.0031566247,0.030960428,-0.052968077,0.018676946,-0.14015342,0.04147822,-0.010278186,-0.011593199,-0.03345825,-0.05058887,0.046867877,0.024715118,0.033496816,0.111707635,-0.040348567,-0.004284519,-0.08074369,-0.056112204,0.03833861,0.011508367,0.06873789,-0.038117286,-0.04598826,-0.016439557,0.024412928,0.011722152,0.008168548,0.03903684,0.026186554,0.010481773,0.042860202,-0.04638155,0.0064811986,0.044423383,-0.018837655,0.007263401,0.056179553,0.05347792,-0.021483827,-0.084485725,-0.012813943,-0.03947559,-0.058026526,0.031333957,0.045417354,0.011839145,-0.017906267,4.586216e-33,0.1315079,0.079328135,-0.0949596,-0.024472203,-0.05581625,-0.009145215,-0.032090455,0.11379319,-0.14441635,0.008509635,0.030667048,-0.012414874,0.07017048,0.028179785,0.04082211,0.019590896,0.14295043,0.05686997,-0.040122133,-0.017843962,-0.061384447,0.0008760912,-0.054906067,-0.0071025193,-0.00049413054,-0.013119328,-0.0022669104,0.058566704,-0.099715136,-0.025532443,0.07856465,0.020517731,-0.004633373,0.030302614,0.016833317,0.091437556,0.016769681,-0.079802915,0.042510305,-0.084397376,-0.023859037,0.047019456,0.0024148768,0.10931789,-0.03390537,-0.06402094,-0.03772382,0.029074695,-0.042449303,0.01586189,-0.0906065,-0.05576635,0.022608776,0.008000312,-0.02246998,0.022058245,-0.025199104,0.030339602,0.010110777,-0.01854739,0.01698953,0.07631009,0.041620586,0.08752064,-0.012092754,0.031135183,-0.032190464,0.012798013,0.01353873,-0.029752422,0.03678993,-0.005846071,-0.011055585,0.03867036,-0.020741418,-0.011265095,-0.02376753,-0.009984557,-0.023108358,0.012011306,-0.010644548,0.051360656,-0.02773402,-0.00021139724,0.0009463179,-0.031582613,0.051229227,0.044328563,-0.0037734606,-0.04166805,0.028954597,0.033061296,-0.01518424,-0.00015772131,-0.044124383,-1.48035e-08,-0.008695881,0.00013003444,0.016471129,0.059228875,0.04553873,0.03312675,-0.093358465,-0.039027292,-0.020656172,0.012607512,0.06953954,0.07919185,-0.07191089,-0.0047849757,0.08800475,0.047588486,-0.052192725,-0.007525613,-0.05771185,-0.09295851,-0.0045015584,0.0011780538,0.024447203,-0.064039655,-0.003227544,-0.02796537,-0.03540759,0.025036765,-0.009852727,0.013252409,0.0011385321,0.17805432,-0.036146276,-0.007625851,-0.03220121,-0.042293202,0.0047744615,0.028531766,0.07472298,-0.014894043,-0.056220707,0.02723575,-0.01119946,-0.10166787,-0.019529235,0.027246423,0.03508112,-0.081605636,-0.0013377811,-0.0763519,-0.03995738,0.0407819,0.06012862,0.0725458,0.06967504,0.089091316,0.015957808,-0.014873604,-0.046741575,-0.013411331,0.06513468,0.050906006,0.051483568,0.007092133]	2025-11-28 06:34:55.823211+00
14	2	assistant	Hello again, Abhishek, what's new with your coding projects?	[-0.12841463,-0.03423122,-0.045539565,-0.003090502,0.02176002,-0.06412693,0.020033363,0.00052530103,-0.09181214,0.023848196,-0.008517642,-0.018454721,0.014477734,-0.07188343,0.004620137,0.061979715,-0.017362785,-0.06651901,-0.038004477,-0.08526445,-0.033937592,-0.05338835,-0.002370048,0.04601844,0.019504365,0.06774371,0.033849552,0.0026664452,0.03245167,-0.04840643,-0.04157119,0.06772201,0.08966124,0.023680093,0.023735968,0.08767843,0.040530354,-0.0379545,-0.06915484,-0.04190092,-0.10968574,-0.010441513,0.006199048,0.018342774,0.019018374,-0.057184335,0.011144101,-0.015710339,-0.011381068,-0.054687906,-0.027285673,-0.060813915,-0.04407761,-0.050682757,0.052939333,-0.07611165,0.0099676745,-0.016371941,-0.0105546815,-0.06305777,0.059551112,0.03078167,-0.059756283,0.07762873,0.043047052,-0.056866646,-0.04200456,0.07221705,0.00966897,-0.014045596,-0.09342843,0.021021897,-0.018834207,0.08044608,0.037565432,-0.10505654,-0.026528042,-0.005609966,0.029331516,-0.084226094,-0.0059042154,-0.052052554,-0.023985416,0.086818606,0.02635127,0.046678793,0.03195633,0.07218722,-0.07106501,-0.012035991,0.018872315,-0.010682862,0.06643627,0.029023057,-0.036872048,-0.005747244,0.033491816,-0.037451938,-0.030979365,0.071172416,-0.07375988,1.3464523e-05,0.05851936,-0.035013683,-0.018346697,0.027167043,0.047949564,0.036412027,0.011731939,-0.034424055,-0.046533678,0.0012544489,-0.039672982,-0.08310989,0.042093407,0.019160949,-0.0060001877,-0.002155905,0.020274265,0.08811504,0.038378604,0.018319068,-0.10883839,-6.8104084e-05,-0.043889083,0.04599537,-0.086680874,-4.3178865e-33,0.053924855,0.03056327,-0.07822726,0.15620948,0.053280976,-0.07512216,-0.0061311214,0.06263207,-0.0716224,0.022649154,0.097738735,0.0601831,-0.00030363415,0.1254487,0.028663034,-0.11091304,-0.013963299,0.010221208,0.007440373,-0.018204119,-0.036428977,-0.0290988,0.07844801,0.09999654,0.081717044,0.078863166,0.037740253,-0.050740995,0.040061243,0.029259196,-0.0227765,0.019627683,-0.061679374,0.01200545,-0.031343363,0.042530995,-0.02756675,-0.12870862,0.02474737,0.040720746,-0.07256002,0.005267686,-0.037609804,-0.05936487,0.091716506,-0.057032723,-0.014466837,0.050164826,-0.015017944,0.027236152,-0.02522511,0.083357766,-0.05676521,0.056107737,0.010493847,-0.030929696,-0.042981956,-0.124567635,0.062528044,0.06787144,0.0010519484,0.047629498,-0.036857147,-0.02836989,-0.011433921,0.0943279,0.035233278,-0.015208456,0.112181194,0.0087426985,-0.057241388,0.012211657,-0.012504998,0.02913863,0.0022600428,0.036614656,-0.03453364,-0.08764779,-0.021493688,-0.027758075,0.0010450595,0.04135661,-0.011733214,-0.029692955,-0.014869836,0.002743565,0.030686352,-0.060549438,-0.06423313,0.03151948,-0.032135252,-0.026261529,0.035748858,-0.011812681,0.061465725,1.8794748e-33,-0.004041615,0.056545597,-0.099619105,0.025333187,-0.026873644,-0.039690405,0.03228847,-0.0057901368,0.020472825,0.059146754,-0.011310371,-0.05465994,-0.021693492,0.056069534,0.03931842,0.0005213373,-0.03925797,-0.045874797,-0.033142198,0.014735529,-0.008458,0.16297427,-0.060713276,-0.054252096,0.004700665,0.015390965,-0.08112402,-0.022948166,0.009342815,-0.06722133,-0.02314543,-0.033120837,-0.047187846,-0.05579642,0.021985179,0.009545382,0.055154815,-0.05564712,-0.024837572,-0.04519276,0.068523735,-0.039624482,0.020210683,0.03630299,0.0040451195,-0.007729607,-0.111792006,0.07353962,-0.008354483,-0.043018065,0.026128558,-0.03755555,0.024909606,-0.05895241,0.0412623,0.017468745,-0.020679748,0.0016408106,0.046792563,0.08104643,-0.07237708,-0.017750707,0.08923944,0.047420062,-0.015497061,-0.06955108,-0.04650616,0.044459812,-0.0114654135,-0.058444813,0.012103928,0.011032277,-0.09378745,-0.002159049,-0.10033275,0.0018942055,0.031432368,-0.01942186,-0.054581568,0.055178024,0.009722136,0.010614754,0.05190863,0.027298665,-0.010569079,0.07316358,0.051357534,0.021216035,-0.017342418,-0.013653171,-0.0622964,0.089339785,0.008780316,0.101597436,-0.013434909,-2.2570475e-08,-0.025535427,0.0756923,-0.07790978,-0.04488712,0.028379185,0.007629463,-0.046914168,0.045368347,-0.03636627,-0.009875753,0.107440636,0.03380617,-0.034649547,0.09625263,0.10295506,0.014110949,0.019911893,-0.031385366,-0.030279282,-0.062377963,0.019962205,0.08439063,0.019280225,0.036707688,-0.08275079,-0.057228897,0.043128785,0.03835846,0.026627794,0.0121240495,0.0018530585,0.10882801,0.053970158,0.025726996,-0.0060617942,-0.018524794,-0.024596546,-0.0030173685,-0.021670049,-0.03017676,0.05543911,0.039233964,0.009345701,0.006297552,-0.027493238,-0.02342355,0.017331008,-0.060943227,-0.04870133,-0.046841856,-0.07352665,0.047007438,-0.020168247,0.03101114,0.13627551,0.063824855,-0.050306138,-0.035034377,0.027319366,0.07661745,0.0034363456,0.044740066,-0.020392142,0.061570194]	2025-11-28 06:35:24.785857+00
15	2	user	they	[-0.14413413,0.075739585,0.0076885647,-0.0027599565,-0.010722831,-0.027831618,0.14952435,-0.011688395,0.0019819238,0.019490574,0.0078083198,-0.022771267,0.002793511,-0.036640264,0.0009815393,-0.026681483,-0.13564698,-0.04822846,-0.120589785,0.022564406,-0.15307534,0.056117848,-0.018674761,0.04819095,-0.015558016,0.037020832,0.008744733,-0.014541187,0.07240162,0.000432474,-0.035680488,0.003846282,0.10185926,0.015464853,0.01667982,0.00398587,-0.026010545,-0.0071442043,0.042361964,-0.028915888,0.0269104,-0.04412868,0.013498797,0.022510946,0.0548206,-0.08109907,0.028337838,-0.05434305,-0.0028969254,0.046256177,0.03305506,-0.027257554,-0.0038856855,-0.0700403,-0.030900322,-0.052469533,-0.017599044,-0.003702643,0.07008085,-0.008192596,-0.002762588,-0.0026036433,-0.16193222,0.07333717,-0.031685922,0.06785545,-0.048268404,0.06211566,-0.030977182,-0.026645847,0.005846015,-0.040117323,0.00039329607,-0.021265516,0.036532413,0.07787904,-0.01937612,0.017222578,0.0047017,-0.09239327,0.009000177,-0.039677426,-0.0640755,-0.01092918,0.04974894,0.02451721,0.015255345,-0.0076739467,-0.013647772,0.025558451,-0.06062533,-0.08330684,0.026474526,0.015006457,-0.032922428,-0.016518176,-0.0015084812,0.0017927714,-0.0013345818,0.2545285,-0.010819412,-0.0005523705,0.026775224,0.069946885,-0.04325101,-0.0018269445,-0.097306825,0.02270917,0.032357372,0.035010807,-0.07164936,0.008916953,0.052960236,0.017221643,0.016905192,0.05990984,-0.001947588,0.004350973,-0.0019444088,-0.09009498,-0.032770086,0.02785361,0.032055106,0.0092029385,0.045682345,-0.027852265,-0.08300406,-4.0524745e-33,0.032778244,0.051909946,0.030315885,-0.032039046,-0.013914098,0.042808685,-0.018076418,-0.01089945,0.0047146617,0.004951686,-0.09194822,-0.035769135,0.0012412934,-0.05228321,0.12487952,-0.009394364,-0.056602947,-0.010763928,-0.08136007,-0.0047767465,0.014686657,0.13926917,0.013290253,0.04736708,-0.047151,-0.045712546,-0.020799063,-0.020428356,-0.0112992,0.05039205,0.008263796,-0.045506433,-0.061037287,0.012751606,-0.008747364,0.009102756,0.058810756,0.0072076046,0.015279716,0.017306928,0.0134966625,0.02734181,-0.047378805,0.0416006,-0.0058863834,0.1060781,0.042278625,0.006405919,0.025172621,0.004575843,-0.019470468,0.039186265,-0.08037743,0.010553592,0.035404347,0.021305151,-0.02469443,0.025821343,0.020294823,-0.0124874385,0.02792268,0.09046646,-0.040368393,-0.048406366,-0.0032566537,-0.010075072,0.041044936,0.025159016,-0.0041567935,0.0046438286,-0.07042798,0.019395659,0.019188728,0.004489036,-0.006312283,-0.011996395,-0.033269987,0.058576174,0.06722806,0.036156457,0.07082678,-0.08378354,-0.026013728,0.017577637,-0.03805071,-0.087444775,-0.0285831,-0.031399474,0.046049178,-0.078674115,-0.053615138,0.027022878,0.04155808,0.029458402,-0.02046827,1.8634513e-33,-0.021193221,0.037462257,-0.08987546,0.086552456,0.005030008,0.005629487,0.028556285,0.018725391,0.029942637,0.034053043,-0.10159242,-0.08447875,-0.076823205,-0.0032094996,0.032196987,-0.009584662,0.12464337,-0.020023894,-0.032495838,-0.030046804,-0.01781615,-0.099138685,0.018190017,-0.049875833,-0.011359086,0.08162329,0.08622101,0.049780317,-0.062022556,0.0049485625,0.08626433,-0.0002961769,-0.096669205,0.028874302,0.056088034,0.03008985,-0.1438952,0.062367685,0.05435654,0.009081732,0.004867117,-0.058412384,-0.10396797,0.07845154,-0.03863322,-0.00049829535,-0.0016204681,0.03912089,-0.025348218,0.039560374,0.004615183,0.0142861325,-0.014996807,0.02645657,-0.11039852,-0.014351874,0.02999601,0.03183017,0.037323777,0.036287367,-0.0063443743,-0.0020593656,0.047173347,0.06824106,-0.04216848,0.02522277,0.02230003,-0.08610829,0.0027054343,-0.004648544,0.06694379,-0.03321404,-0.08907595,-0.010148903,-0.08173369,-0.0046845083,-0.054551203,-0.008619538,-0.021837607,-0.07630001,0.03320248,-0.01828664,-0.015041871,0.052685287,-0.028726466,0.003991931,0.08126577,0.036480684,-0.04640166,-0.021762481,-0.021990858,0.08387164,0.08336802,-0.028688284,-0.012827963,-1.4802842e-08,-0.03468702,0.019879175,-0.022529805,-0.013781737,0.06799058,0.017945677,-0.020037973,0.034122568,-0.007204976,0.09713468,0.16774496,0.0074321153,0.03796141,0.068764105,0.078148514,0.03604846,-0.040184554,-0.010619725,-0.027154155,-0.03263957,-0.019334715,-0.012521616,0.020845423,-0.00667661,-0.026840184,-0.020708384,-0.05052296,0.0101280995,0.08917491,0.039781835,-0.020517888,-0.013634809,0.015231496,-0.011204994,0.043963864,-0.030954815,-0.0779127,-0.0028825046,0.03777767,-0.029306388,-0.071166895,-0.028326016,0.0018889678,0.00781483,-0.027063744,-0.05575856,-0.0338759,0.029990382,-0.0470159,-0.06873477,0.059182853,-0.0026306983,-0.05574162,0.08626935,0.046302322,-0.027414411,0.052202757,0.028854871,-0.052914694,0.02079696,0.10354212,0.07099501,0.11158609,0.06029893]	2025-11-28 06:35:29.259404+00
16	2	user	say hello	[-0.03315324,0.062524915,0.06198549,0.0009533808,-0.047782913,-0.10146516,0.09310745,-0.02438035,-0.029415688,-0.07465977,-0.022635413,-0.0207917,-0.026618563,-0.048103828,0.08892695,-0.0031850648,0.054314993,0.0372622,-0.082113,0.03294792,0.058437016,0.020830473,-0.018334175,0.039427347,-0.06168309,0.009247505,0.024258787,0.008787893,0.058150418,0.018404089,0.0059893886,0.05227848,0.057988096,-0.01215128,-0.016973833,0.10190997,-0.012528439,-0.05891977,-0.061771892,0.0007579902,-0.040989175,-0.018223261,-0.008731661,0.024482261,-0.03448309,-0.07249799,-0.00895143,0.02025478,0.11206396,-0.041244652,-0.04728047,-0.016620636,-0.05149838,0.040576123,0.10046812,0.053057026,-0.04318387,0.003107764,0.03507253,0.0007964685,-0.08464845,-0.019617869,0.04160785,-0.05505437,0.021859957,-0.015373513,-0.024752744,0.035173386,-0.07992591,-0.010546484,-0.04250532,0.008738284,-0.017778777,0.040473394,-0.05495216,0.04792586,0.054427117,0.04753655,0.047827598,-0.016030563,-0.029222824,-0.08626974,-0.07244085,0.011050079,-0.022177737,0.009443738,0.026323142,0.044623043,-0.034267742,0.0059944866,-0.063731186,0.014774241,-0.049118273,-0.029691882,-0.078975454,-0.024083683,0.014300276,0.013051729,-0.10772476,0.24244627,0.05349916,0.047191374,-0.038166277,0.0066171153,-0.012031042,0.05768193,-0.041019518,0.03360952,-0.022611095,0.008770119,-0.0026536647,-0.027691254,-0.02006436,-0.02157267,0.0879599,-0.039036304,0.037926078,0.019707583,0.01838569,0.005224489,0.038955096,0.0041360096,-0.008488111,0.03879217,-0.01989523,-0.009614424,0.015240457,-3.952847e-33,0.06455428,0.07001325,0.06590712,0.17368661,-0.046817765,0.0014457824,-0.0070237303,-0.05105892,0.05940197,0.011651963,0.02364414,-0.0760051,0.0092591895,-0.052046172,-0.056029446,0.033234138,-0.055615988,-0.00043706474,-0.057520792,0.030478682,0.008344068,-0.008787207,0.02410272,0.077398814,0.07803407,-0.040116064,0.0013232322,-0.12653041,0.059028924,-0.014500122,0.0066074845,-0.049063433,0.041575864,-0.00374721,-0.014079689,-0.06819745,-0.010524576,-0.0069627305,-0.06046063,-0.02166758,-0.030381532,0.036262207,-0.03434231,-0.09258376,0.04628935,0.017092448,0.0098293135,0.018477384,-0.0038307281,0.05158401,-0.034994155,0.022473643,-0.12751444,0.03513595,-0.07705051,-0.02055725,0.015915481,0.0055508595,0.03904978,0.009995847,0.049457576,0.04859029,-0.040357336,0.011687422,-0.0005181914,-0.06650902,0.02329084,0.055466324,0.06237964,-0.018252885,0.02414369,0.040109303,-0.05136278,0.07060046,-0.057698827,0.035512477,0.031277668,-0.06496743,0.048603714,-0.06297978,0.058324315,0.022403678,-0.0675232,0.013460075,0.06498379,0.09691289,-0.068864994,-0.025461575,-0.023094798,0.029769115,-0.071148716,0.032911304,0.088079795,-0.03485794,-0.070088096,3.6335827e-33,0.19249842,0.062164843,-0.12378512,-0.049363524,-0.09127488,-0.0029853892,0.0037612123,0.11849433,-0.014069365,0.052381583,0.041391317,0.028777203,0.06694731,0.0025821945,0.05791897,-0.02182966,0.12183496,0.055181734,-0.016039545,0.0076498436,-0.060685545,-0.021964282,-0.052143972,0.032428842,0.021908907,-0.024421971,-0.007425381,0.054805033,-0.06974662,-0.051634945,0.00037062654,0.06142632,-0.009145333,0.06310817,0.022414492,0.07495327,-0.011834435,-0.015981747,0.00328947,0.019019786,0.013825103,0.016747763,0.029045273,-0.025153046,-0.034838945,-0.03416064,-0.020648738,0.0041784826,0.0007644467,0.060788654,-0.04444908,-0.035457507,0.01742382,0.027229741,-0.02627365,-0.0624849,-0.014257173,0.017978912,-0.026332423,-0.045229323,0.004636529,0.0562838,0.039693076,0.07959507,-0.040711906,0.036920663,-0.029449975,-0.0075633163,0.098048866,-0.0698845,0.060869254,-0.030182801,-0.012807581,-0.023558045,0.0025004002,0.052542355,-0.0040121833,-0.10203792,-0.036853433,-0.031581365,-0.0018207614,0.040095,-0.053676385,-0.015234499,0.020126948,0.021348407,0.06221518,0.03673236,-0.01902861,-0.082666576,-0.055345003,0.065981984,0.031930365,-0.0037978347,-0.05665016,-1.5821646e-08,-0.032913696,-0.013669259,0.041633725,0.044193335,-0.012839121,-0.006109486,-0.044218563,-0.032495167,-0.048475057,-0.0366756,0.019978115,0.009482133,-0.10580206,-0.02082074,0.08970863,0.03412279,-0.0035707431,-0.059662618,-0.0330089,-0.0014021731,-0.07254012,0.01559138,0.03442418,0.06173012,0.019026702,-0.057412382,-0.020752056,0.054432947,0.0054254173,0.074017234,-0.028226797,0.09106018,-0.02022738,-0.027302708,-0.013483059,-0.038829226,0.040404912,0.037991475,0.09383023,-0.08136899,-0.06272656,0.061338276,-0.017222298,-0.10629805,0.026794432,0.08384148,0.072816014,-0.123966515,-0.072854765,-0.08926901,-0.020331213,0.017001154,0.061322466,0.030691078,-0.0014283404,0.115892686,-0.03257511,0.03916514,0.0029085074,0.012324809,0.011115612,-0.008344038,0.013394581,-0.01238067]	2025-11-28 06:35:30.301566+00
17	2	user	again	[-0.049168937,-0.048684634,-0.087687515,0.055041343,0.03987055,-0.12402908,0.07552758,0.035177294,-0.003182631,-0.08559005,-0.01720642,-0.029674536,-0.019485615,0.029549178,-0.12521766,0.06550595,0.06429492,-0.08257402,-0.039153177,0.007855162,0.013836254,0.038031176,-0.008930475,0.045630515,0.011038024,-0.037788678,0.042009726,0.097094186,-0.0063194395,-0.004372878,-0.008377231,0.05344486,0.011233537,0.018367095,-0.014302361,0.028995253,-0.045361422,0.011122361,0.017641144,0.060592223,0.036564674,-0.023783594,-0.041095838,-0.071786776,0.03303775,0.018619731,0.017728878,-0.03868431,0.04599261,0.016751608,-0.04416567,-0.015623202,-0.07723049,0.009505036,0.049166176,0.028469175,0.010941706,-0.026539218,0.057206813,0.017372342,0.06582233,0.011134548,-0.087398775,0.058587786,0.0011649089,-0.05451144,-0.06660804,-0.057139125,-0.018320885,0.049736507,0.12345248,0.06163823,-0.0069738836,-0.04945775,0.012017995,0.0015939621,-0.01964431,-0.066858664,-0.0073754685,0.012025664,-0.041920636,-0.07971143,-0.099689685,-0.03571962,-0.10637975,-0.053131152,0.031945217,-0.09349229,-0.015773596,0.06590937,-0.05874104,-0.03148447,0.08481756,-0.01128896,-0.043546893,-0.058264222,0.052655328,0.025141833,-0.14692481,0.25895298,-0.004231992,0.027816968,0.04579597,0.03313896,-0.038306527,-0.035983358,-0.00068450166,0.051307604,-0.0032382829,0.019056266,-0.021430396,-0.06103514,-0.020249467,0.0152957225,0.0039405,0.055175815,-0.019168952,0.0130855525,0.08860614,-0.007064453,0.015680412,0.024031073,-0.010342386,0.010073859,-0.025508216,-0.089808255,0.048311733,1.5784203e-34,-0.087809235,0.0065714032,-0.03982259,-0.0051068706,0.097418234,0.009456397,0.068577334,0.002113859,-0.017978683,-0.012846454,0.027740477,-0.06384555,0.02935141,0.038362324,0.023818975,0.08493785,0.022251777,0.04225274,0.03819288,0.06834829,-0.014651478,0.08578851,0.07447716,-0.024718601,-0.033324756,0.04972528,0.066622496,-0.022889871,0.052847493,-0.01812376,0.045620486,0.02141412,-0.04418247,0.003357649,-0.009458676,0.060745284,0.02367928,-0.013259584,-0.095569186,0.047079343,-0.069545925,-0.01446246,-0.079191886,-0.011084589,0.10975781,0.0520997,0.052191682,0.0039737085,0.009249049,0.019905385,-0.026015745,0.04191832,-0.044909906,0.0015550433,-0.039806537,0.017561143,0.002750695,0.051627126,-0.008210128,0.083176374,-0.029567264,0.013292356,-0.045950975,-0.064503215,-0.025539381,-0.03377252,0.008946573,0.008654228,0.009285886,0.043703135,-0.004393775,-0.026002808,0.04777668,0.0013461541,0.039234612,-0.0878506,0.027890464,0.051236395,0.059318393,-0.0027500417,0.026012035,-0.06791298,-0.05324604,0.0031840326,0.020755509,0.020464547,0.08394806,-0.03907054,-0.066059746,0.026253114,-0.06471809,0.03936278,0.016670562,0.034313176,-0.028327454,1.8943825e-34,-0.009698463,0.06948164,-0.00061923533,0.024820779,0.047495563,-0.043555487,0.015786158,-0.0042890254,-0.050002202,0.0033532088,0.020611206,-0.0009662013,0.07051206,-0.040080164,0.0314944,0.012070183,0.015194374,0.019149125,-0.08504139,0.045246016,-0.042315792,-0.0029258807,-0.011799066,-0.0068778708,-0.02794158,0.07005414,0.033025045,0.027256392,0.016040439,0.02517765,0.103175335,-0.036278557,-0.07581228,0.018981028,0.09299028,0.045994606,0.10449045,-0.030110154,0.035812695,0.03517239,0.0413621,0.0035014374,0.0140021825,0.011250399,-0.039978456,-0.0045041833,-0.015389512,-0.0035130067,0.06914731,0.003709279,-0.08658719,-0.06967231,-0.05332407,-0.051586352,-0.0817188,0.007716467,-0.029055502,0.0021003718,0.050657015,-0.033827234,-0.07999031,-0.027994493,-0.10889601,0.1048597,-0.01095108,0.048436735,-0.02815239,0.048917413,0.009331862,-0.006324974,0.03312239,-0.070845515,-0.15042233,-0.035314765,-0.008674557,0.018651303,-0.03625475,-0.021492153,-0.039612282,-0.01337741,-0.045539472,-0.030725274,-0.00060171733,-0.058448855,-0.013615624,-0.013334175,0.14703368,-0.010800924,0.05223754,-0.036885668,-0.051994894,0.045008108,0.06542826,0.108163744,0.029992333,-1.6421302e-08,0.01830661,-0.03929091,0.05896491,-0.031475533,0.07695761,0.11369183,0.051724203,-0.013280278,0.030731246,0.015877293,0.04963582,0.022933023,0.032554835,0.041877523,-0.008126076,0.010191333,-0.006978778,0.011560453,-0.009344489,-0.031030742,-0.07693054,-0.00966415,-0.029765807,0.057081576,0.044079803,-0.002961034,-0.032615457,0.03200939,-0.015181505,0.0020876557,-0.037547935,-0.07751928,0.008376123,-0.054349102,-0.07894476,-0.06575595,-0.07008528,0.033972315,0.0509089,0.02415748,0.010859773,-0.05095591,0.07753545,0.024450049,-0.02358667,-0.04050976,-0.05936839,0.025122935,-0.038178556,-0.026124528,-0.039809864,-0.015141419,-0.015948039,0.01785029,0.13983956,0.06719317,-0.03101916,0.028842371,-0.027221162,0.028740967,0.16647531,0.019520842,0.086492784,-0.0026182006]	2025-11-28 06:35:32.040997+00
18	2	assistant	Hello once again, Abhishek, is everything going well with your coding?	[-0.04573539,-0.020803303,-0.025749331,0.0053646713,-0.05586435,-0.043493465,-0.03603307,-0.043673582,-0.14497666,-0.013354297,0.023155253,0.0065822164,0.035390634,-0.094919614,-0.01750668,0.11955752,-0.044518653,-0.07111072,-0.13322486,-0.023001617,-0.05618675,-0.10301893,-0.0042000753,0.0012618154,0.012482223,0.008924139,0.040028095,0.027774304,-0.0023307828,-0.069532424,0.01387063,-0.016140632,0.076348595,0.013964069,0.090325855,0.045274284,-0.014153882,-0.07742976,-0.072168745,0.026869465,-0.06386712,-0.027370354,-0.00041161175,0.021892397,-0.011902825,0.0022011977,-0.012016413,0.022197386,0.021202942,-0.064341694,-0.026715402,-0.041779455,0.018749325,-0.013670179,0.049708094,0.059329066,-0.013972097,-0.026368542,0.0071249716,-0.06858644,0.0724632,0.04664452,-0.031496175,0.07339579,0.11647336,-0.06068832,-0.067846216,-0.06557753,-0.0042014043,0.014649785,-0.10284777,0.028048914,0.0043093055,0.074398406,0.0045144027,-0.038310945,-0.03549683,-0.009514686,0.026854614,-0.050102625,0.001400952,-0.04961062,-0.042283647,0.035615034,0.03621505,-0.039674785,0.083665445,0.04192313,-0.029369524,0.003296259,0.057085387,0.009887606,0.10566476,-0.020492025,0.0001271256,0.100042075,0.04711338,-0.06698894,-0.07505026,0.063962944,-0.043459367,0.027247254,-0.01713011,-0.07019521,-0.024023002,-0.028296772,0.054759342,0.07856741,-0.00028272913,-0.063746125,0.019437764,0.038658038,0.007862948,-0.01042997,0.014498867,0.056731224,-0.017168717,-0.016712895,0.02820889,0.06757526,0.06634931,-0.028009946,-0.05927491,0.018220844,-0.065056995,0.014691845,0.05399341,-8.5920246e-35,-0.0019089959,0.0003775764,-0.105182715,0.09383883,-0.008848932,-0.007970563,-0.029069345,0.030126084,-0.06641296,0.0048668054,0.018947162,-0.0019907777,-1.186161e-05,0.06682896,-0.035065822,-0.041349716,0.06150927,0.009308446,-0.011938163,-0.013381301,0.0061968523,-0.11833607,-0.019609187,0.015453346,0.082917385,0.11851534,0.040611114,-0.021191161,0.060228363,0.015882833,-0.035016857,-0.013409711,-0.13033915,-1.1003253e-05,0.024200847,0.008218102,-0.023203097,-0.010742794,-0.0013534882,0.0101751685,-0.0580352,0.007187013,2.3719162e-05,-0.07455941,0.020136002,0.006275051,-0.019914685,0.06358727,-0.06918771,0.07890816,-0.06725081,0.045433667,-0.013004565,0.026839022,-0.023165546,0.014734922,-0.048041865,-0.054333895,0.061220907,0.07017839,0.09339151,0.017976088,0.00032058154,-0.088618934,0.020781003,0.03120261,-0.003210383,-0.025053747,0.12636143,0.0022248542,-0.0063103614,-0.00013532629,0.04421841,0.065055326,0.04063031,0.10856321,0.009469425,-0.062627725,-0.04120499,-0.058864247,0.054898832,0.09799788,0.02474222,-0.021884957,0.014987081,-0.002424755,0.06530221,-0.044069804,-0.028485434,0.14336942,0.0038306413,0.036788527,0.051594734,-0.025379898,0.0019533779,-2.505934e-34,0.009603128,0.12741344,-0.0044571394,-0.015184274,-0.0767962,-0.012410022,0.04798398,0.06619756,0.014443401,0.058822125,0.036462124,-0.02118856,-0.08217785,-0.03441343,0.025256136,0.016650572,-0.031236961,-0.02566756,-0.000822152,-0.032831382,-0.06813598,0.15180983,-0.09709947,-0.057014275,-0.063983686,0.040062856,-0.02573859,0.015455416,-0.04102597,-0.039649613,0.026225092,-0.021555535,-0.05332817,0.044960186,0.017896518,-0.054013595,0.101846404,-0.026623623,-0.025557613,-0.055804458,-0.013273885,-0.017139249,-0.117647134,0.0012604751,0.059168853,-0.05567529,0.017666413,0.009411933,0.0020268587,0.012198219,-0.0063965595,-0.05423787,0.0042522955,-0.047230735,0.055323623,0.011979939,-0.009456782,0.00045523324,-0.038943436,-0.029888943,-0.07700903,-0.025431348,0.16599631,-0.035608564,0.06586854,-0.123652756,0.02297312,0.008255016,0.044295646,-0.030450037,-0.007593848,-0.06932816,-0.025405794,-0.024125181,0.06832149,-0.0032120992,0.06671543,-0.034945555,-0.031132787,0.06765506,-0.04137403,0.0628669,0.03692525,-0.035701737,-0.0021151614,-0.010534687,0.050922766,0.030425286,0.0038001023,0.006459695,-0.038390774,0.11029267,0.10398887,0.027046578,0.026816351,-2.5590644e-08,-0.008636267,0.023727335,-0.07576992,0.029499296,-0.032112464,-0.030402392,-0.02058583,-0.0424536,-0.061092056,-0.06395429,0.080400616,-0.040224105,-0.042509,0.05627944,0.008546828,0.0030606606,0.046940736,-0.014612956,-0.049709965,-0.028459642,0.014657199,0.067453116,0.032143805,0.06376488,-0.012397325,-0.0045780377,0.060152635,0.023846086,-0.026683144,-0.037840944,0.007827832,0.07744213,0.03296712,0.017493404,-0.035184395,-0.07137988,-0.03786323,0.0016051255,0.031616576,-0.031557765,0.102716655,-0.035675965,0.02319093,0.029365763,0.02649381,-0.030612128,0.095926665,-0.08938955,0.0041138567,-0.04871579,-0.08239372,0.014016163,-0.0143021075,0.010033845,0.12559782,-0.045257192,0.015078792,0.006983697,0.04296084,0.061043035,-0.02471675,0.009176614,-0.047732864,0.018897394]	2025-11-28 06:35:39.171057+00
19	2	user	voice	[-0.09532265,-0.031507827,-0.027049396,-0.03951174,-0.08791901,0.02818185,0.12216253,-0.05932337,0.048421185,-0.08163489,-0.044139273,-0.057973232,-0.022524543,-0.027082922,-0.008576763,-0.004760117,0.07260552,0.06294399,-0.020841515,-0.055265397,-0.005862956,0.09261088,-0.034345973,0.028724618,0.031339195,0.058948413,-0.060235042,-0.006459234,0.059067108,-0.1128786,0.0447243,0.040460028,0.08880301,0.018486327,-0.054636993,0.04314349,0.021941135,0.009694393,0.0018315106,-0.10208166,-0.0005019618,-0.0100276135,0.03365672,-0.021124313,-0.009929054,-0.0780754,-0.03868158,-0.013262414,0.009450677,0.059265655,-0.07188229,-0.029714389,-0.0014834907,0.035519127,-0.02987771,0.031704254,0.07597283,0.06149641,-0.0043188147,0.0012203725,-0.053299826,-0.034990143,-0.03642705,0.037105095,-0.018923387,0.0409559,-0.036462903,-0.040119875,-0.015644891,-0.002293831,-0.022412531,0.029837878,0.036584817,-0.07722424,0.06363286,-0.055978343,0.067763,-0.1359336,0.075666726,0.020754777,0.08930961,-0.03460741,-0.015429513,-0.022233998,0.0012323566,-0.038862683,-0.022525344,-0.04082297,-0.055199362,0.061985444,-0.06828055,0.02376716,0.033010736,0.040983867,-0.067604825,0.06267346,-0.014198966,-0.070928164,-0.010619995,0.23978814,-0.034141365,-0.036202464,-0.007615549,-0.04857767,-0.025505958,-0.06340398,0.010999374,0.01415145,-0.03216265,0.010706342,-0.025255807,-0.034167096,-0.08522174,0.062542714,0.09285819,-0.027649835,-0.012036526,-0.023757843,-0.030958284,0.012635562,0.0016014094,0.07241197,-0.0652816,0.048448857,-0.015518215,-0.02936695,-0.020519726,-4.4332576e-33,0.010073219,-0.004538094,0.06693784,0.03708122,0.06430966,0.03198449,-0.012051974,-0.0025401057,-0.020265684,-0.0031154277,-0.02201245,-0.048614483,-0.12500297,-0.0088888975,0.039043944,0.04975483,-0.080572546,0.09613003,-0.049265243,-0.051109616,0.029805519,0.109061666,0.021779729,0.1147863,0.056573987,-0.033652246,0.02734557,-0.0923875,-0.0034710504,0.0092108,-0.05163053,0.009995603,0.020316437,-0.0062605124,-0.00049122825,-0.013655336,0.025476657,-0.046658725,-0.009159014,0.016861018,-0.0072015533,0.019058315,-0.019258827,-0.03834265,-0.030354656,-0.013204034,-0.0029208332,0.06361259,-0.025267594,0.092445254,-0.04249253,-0.011333431,-0.036005888,0.02903987,0.048212554,-0.075521246,0.025521832,-0.010958831,0.020790556,0.012888733,0.043449756,0.03902605,0.04210866,-0.04672737,0.050716635,-0.04991145,0.019477112,-0.008446766,0.068934545,-0.06068964,-0.048377592,-0.03287585,0.053537037,0.016484348,-0.07282482,0.0367126,0.0025764655,-0.020613588,-0.007969443,0.061289135,-0.0021830045,0.044658687,-0.05914984,0.065662086,0.04491361,-0.052178953,-0.0634827,-0.06375833,0.051231254,0.06113072,-0.032442834,-0.01816789,-0.010262648,0.043148074,-0.0670136,3.8963068e-33,-0.030577665,0.086259454,0.081726216,0.10969707,-0.0068829637,0.01922633,0.07128099,0.03314527,-0.00592058,0.04833,-0.038808353,-0.046605572,0.12735167,-0.041519284,-0.0051382924,0.031048398,0.055258468,0.0010810727,0.033941314,0.047415268,-0.025000926,-0.008948898,-0.0071181995,0.02816751,-0.04081182,-0.00029684123,-0.04982073,-0.0065116347,0.033214673,0.01757108,0.022343349,0.042926755,-0.05012574,-0.01810315,-0.0149690155,0.12258149,0.06255268,0.044888243,0.010676073,-0.042517062,0.040057767,-0.030438935,0.02330591,0.06732003,0.052101996,-0.04254864,0.03637611,0.06971452,-0.06351549,0.0045626857,-0.06907901,-0.015393483,0.031187057,0.034770086,-0.08027467,-0.008596235,0.04025922,-0.016357906,0.074450664,0.00028033066,-0.013069826,0.040159144,-0.023079937,-0.081123434,0.039536193,0.036131907,-0.011523414,-0.02088652,0.008400478,-0.02091057,0.06270198,0.015871333,0.0018755158,0.027196642,-0.09507918,-0.008491349,-0.16293596,-0.056107365,-0.05415581,-0.11101195,0.0051422003,0.0024213693,-0.015708528,0.024052499,0.0110274125,0.06433747,0.08562432,-0.054782994,0.025639944,-0.0040538805,-0.037968125,0.13176523,-0.027203647,-0.012072138,-0.02557933,-1.197516e-08,-0.054771747,-0.009886267,0.035738803,-0.10078108,0.03077082,-0.08482929,0.07532363,-0.033765227,0.04749574,0.05063157,0.04420948,-0.044488236,0.050433207,0.026701258,0.041560452,-0.024442907,-0.047816902,0.098101065,-0.01089698,-0.016197646,0.018850528,-0.0029105218,-0.003951905,-0.03413341,-0.02378813,-0.08512726,0.0035378886,0.07846288,0.02325353,0.061483987,-0.030733446,0.16367145,-0.079227075,0.006942709,-0.08184429,-0.06742094,0.007254729,-0.021073082,-0.028223803,0.02073516,0.020128476,0.076569766,0.00086264405,-0.07223015,-0.020209353,0.013532664,0.07071157,-0.07163064,0.037745602,-0.020760918,-0.0083925715,0.0010668822,0.04993759,0.07795403,0.07423472,0.04851442,0.0029184143,-0.0074789496,0.01512459,0.06655048,0.049030613,0.036505077,0.008184919,0.014965091]	2025-11-28 06:35:53.06422+00
20	2	user	d	[-0.11551916,0.043105207,-0.009648229,0.0019489658,0.009817165,-0.03098889,0.105502,0.042434137,-0.0076720584,0.009457292,0.025454652,-0.053972565,-0.0064957063,0.005198743,0.0073808567,0.012515817,-0.059585765,-0.003692265,-0.06256706,0.036543723,-0.064171605,0.071231954,0.0886513,0.012514851,-0.011480114,0.012159444,0.030178443,0.04710272,-0.026999343,-0.056381278,0.00547809,0.04746954,0.071256235,-0.018013723,0.021254841,-0.035487976,-0.010515767,-0.011873597,-0.017543359,0.029299242,-0.03874493,0.019512245,0.033288296,0.061762135,0.016666546,-0.011856813,-0.0495357,0.024455005,-0.10723616,-0.009046596,-0.02019442,-0.0068756877,-0.040812474,0.02128875,0.038618274,0.013446211,-0.02655858,0.018424543,0.0070745796,-0.026091527,-0.04287784,0.022861674,-0.11626186,0.08417704,0.010937054,0.04268434,0.018085482,0.0151584605,-0.017535249,0.042457923,-0.024985071,-0.0020688025,-0.05779224,-0.13322978,0.0470702,-0.07068855,0.015712313,-0.07873798,0.08228484,0.043481566,0.05109223,0.03596654,-0.037860665,0.06056191,-0.034102384,0.026537217,-0.0031341705,-0.011944506,-0.05586221,8.992797e-05,-0.08447716,-0.008469053,0.027787251,-0.010987599,-0.15562849,-0.05229947,0.00862036,-0.016037669,-0.054749053,0.2556217,0.053537387,-0.009192153,-0.058497507,0.07553903,-0.052184056,0.028099613,-0.034505293,-0.009353761,0.013211252,-0.005725754,0.016787594,-0.04655507,0.045489796,0.03225904,0.0058244746,-0.03820368,-0.06482216,-0.029461218,0.0009369208,-0.028073587,0.028917316,0.01800951,0.040036246,-0.0017184038,-0.021567343,-0.07954029,0.01773836,-4.2659046e-33,0.012238485,-0.043490913,-0.006167478,0.012417492,0.010833683,0.036125004,-0.08144326,0.0079256175,-0.09484946,-0.011898921,-0.091912106,-0.009812213,-0.029650114,0.041589253,0.07621102,0.01384191,0.06367497,-0.014014602,0.031041268,-0.032629367,0.03345677,0.0024524704,0.01744471,0.05569703,0.0014253334,-0.057756342,-0.038561862,-0.027147051,0.037352312,0.014864224,0.013802843,0.009534689,-0.055173256,0.02389189,-0.022494672,-0.0602793,0.06742226,-0.017967105,-0.029379306,-0.04917461,-0.004692808,-0.06786399,-0.0016490034,0.0145940045,-0.037769556,0.15155455,0.055287436,0.017384904,0.05561451,0.022911945,-0.03148133,0.029714562,-0.04488626,-0.005218628,-0.016659629,-0.01583622,0.009912626,-0.07665723,0.0481123,0.028303973,0.04743684,0.057393897,0.018883586,0.024271555,-0.07103128,-0.12303488,0.010626689,0.03362388,0.046788685,-0.05228963,-0.03768901,-0.0017559852,0.13334027,-0.0559552,-0.018513588,-0.019156316,-0.043168996,0.049052346,0.03258486,-0.029460816,-0.022672905,-0.012471488,-0.11929269,-0.009630839,0.06836424,0.05742021,-0.0031078414,-0.10034296,0.0059719803,-0.020080587,-0.10987431,0.009010226,-0.009491631,0.0043184184,-0.0058807638,2.6537013e-33,-0.05227632,0.028950576,-0.029648876,0.10825083,-0.05928428,0.030715974,-0.0017464174,0.06533724,0.025586266,0.022035144,0.0073659355,-0.08540798,-0.064874016,-0.0028303105,-0.054215807,0.08491844,0.046162535,-0.017609319,-0.094663486,0.023934798,-0.04824582,-0.0239785,-0.048519917,0.05340264,-0.026277825,0.107834145,0.037810158,0.13116083,0.03353824,0.06361785,0.07027998,-0.0070899185,-0.0820891,-0.027568996,0.0054145493,0.08435537,0.052464653,-0.04320775,-0.039356727,0.05336637,-0.032661628,0.020734193,0.050079454,0.15321507,0.04682863,-0.03661958,-0.05478888,0.02739667,0.050341256,0.018814348,-0.089261055,-0.046364438,-0.023097165,-0.031170653,-0.05024396,0.053529065,0.060336027,0.059512507,-0.03485772,0.008565311,0.051262543,0.04690966,0.0036282234,0.021506175,-0.03656961,-0.019676073,-0.05700736,0.01378212,-0.023906207,-0.04589716,0.078665026,0.023344113,-0.06495828,-0.0041943314,-0.050076388,-0.048599247,-0.009623011,-0.00091172184,0.039144907,0.10472428,-0.06298672,-0.0039402433,0.015304512,-0.032859314,-0.03313535,0.022459133,0.09543555,-0.049522407,0.027921887,0.003195446,0.040346585,0.08143289,0.10511388,-0.0005523362,0.033280108,-1.4709133e-08,0.035296757,-0.00010755358,-0.037778147,-0.022639802,0.14158478,-0.04796276,-0.021663899,0.049512155,-0.015058708,0.01847492,0.05764848,0.04653643,-0.02390165,0.06800672,0.035167698,0.019819774,-0.084027976,0.0549397,-0.042476982,-0.06664204,0.03421812,0.0032687811,-0.036892578,-0.03380563,-0.045738358,0.062083136,-0.036360003,-0.0023704676,0.038077425,-0.041740596,0.06416807,0.018043306,-0.0041140174,0.012903337,0.02130754,-0.012115859,-0.011271128,0.0022224926,-0.037921123,0.14240783,-0.024470592,-0.066869095,0.016546553,0.022267425,-0.044118974,-0.042700116,-0.028170003,0.007878841,0.014759676,-0.038309567,-0.051369466,-0.012241083,0.033218514,0.035893653,0.10030739,0.0073424173,0.019649757,0.019616337,-0.08760917,0.042268973,0.14280415,0.021050202,-0.05008014,0.003341165]	2025-11-28 06:35:53.786512+00
21	2	assistant	It seems like you started to say something, Abhishek, could you finish your thought?	[-0.039802246,0.0032161304,0.016586617,-0.0017283113,-0.010821767,-0.05920849,0.0732351,0.0050912066,0.036741074,0.0005110733,-0.03554332,-0.064190306,0.009781055,-0.06177983,0.033811692,0.068228394,-0.018073117,-0.039884146,-0.074898854,0.045821737,-0.04595138,0.13306458,-0.00557475,0.01824301,-0.08475958,0.06543831,-0.004915822,0.014942291,-0.024730695,-0.021287516,0.0011945822,-0.046432998,0.009878585,0.013164449,0.017799396,0.088891834,-0.050669186,0.06653973,0.06613075,-0.04843722,-0.015151872,-0.010603412,-0.024280485,0.026391516,-0.039584942,-0.010303559,-0.019298257,0.002716604,0.011039627,-0.005944198,-0.008359098,-0.02570664,-0.029927142,0.0149531085,0.074680135,-0.022256676,-0.050306477,0.061536398,-0.0127196275,-0.00689483,-0.030297494,0.00038733095,0.01775459,0.04012032,0.048218887,-0.0076500364,0.009172053,-0.009249098,-0.051408786,0.14182596,0.025263868,0.045335203,0.037590496,0.027819013,-0.03683184,-0.0062073553,0.03846275,-0.03412933,0.027711406,-0.007751196,-0.051260516,-0.039525233,0.01711674,0.026245452,-0.112850584,0.017644595,0.043307908,0.0070433877,-0.0763069,-0.034428693,-0.05301301,-0.06484888,0.0109702125,-0.017542096,0.011265827,0.0628559,-0.10260922,0.009346866,-0.054417517,0.047006357,-0.028259275,-0.025135932,0.0064985487,-0.09502751,-0.03851708,-0.085339606,-0.024598941,-0.009655977,-0.014327778,-0.03253504,-0.020299127,-0.1035837,0.02828139,-0.042309478,0.021057544,0.11452439,-0.03531117,-0.06779197,0.008635724,0.02270288,0.05508993,0.10637788,-0.004871884,0.110573575,-0.043273762,-0.042404592,0.03652495,-5.4236417e-33,-0.03723742,0.009105002,0.016042577,0.045758285,0.021121321,0.0037700858,-0.051532336,0.032001093,0.006803353,-0.06453914,0.011339467,-0.05264052,-0.005030252,-0.011849669,-0.0070942636,3.6403806e-05,-0.04269446,-0.0069098123,-0.01083142,-0.0058495863,0.06839299,0.014621362,-0.003183407,0.030538103,-0.03905637,-0.04580782,-0.0047772997,0.0028658728,0.074876,0.055263616,-0.0344584,0.07258587,-0.06833918,0.037823644,-0.04734562,-0.057309978,0.07129496,-0.04000128,-0.06423703,-0.0550768,-0.054516923,0.045429748,-0.06454755,0.023005458,-0.03437973,-0.021656234,-0.047519244,0.035083216,-0.0706394,0.069326565,-0.054358028,0.072217904,0.14120394,-0.03173255,-0.029643131,0.016835026,-0.0024938507,-0.014992997,0.0271681,-0.009942527,-0.004518303,-0.010650953,0.030492587,-0.016983286,-0.07548005,-0.058067705,-0.019107107,0.040045075,0.05045785,-0.03864027,0.027124323,0.007703237,-0.047973722,0.09649838,-0.0068346583,0.050215833,-0.029822642,0.018723221,0.0273779,-0.017404018,0.11958944,0.01449132,-0.034726568,-0.052470528,0.006329904,-0.0132747125,0.0065236925,-0.039956544,-0.0367867,0.021232007,-0.09344335,0.09038089,0.067561604,-0.03979621,-0.16235872,3.3213192e-33,-0.0031696213,0.0064689294,-0.024076547,0.006620747,-0.03609749,0.017829763,0.078475825,0.0802643,-0.021253169,0.0475831,0.078579694,-0.031899303,0.046819106,0.0031271316,0.047100496,0.017954452,0.0032119998,0.045907635,0.095068425,-0.045348603,-0.06850102,-0.03910506,-0.115014955,-0.061622515,-0.009903648,0.059609607,0.027427852,0.009564527,-0.10749661,0.001655295,0.034084763,-0.08112107,-0.046083644,0.0059221154,-0.027195612,0.07488032,-0.015287469,-0.06976491,-0.064004004,-0.05697707,-0.03522745,-0.07535719,-0.022198217,0.05048558,0.037639517,-0.09739925,-0.04884588,0.0675139,0.004418343,-0.029221702,0.014225785,0.05172855,-0.0011976495,-0.08598625,-0.0016219713,-0.022104336,-0.00948449,0.0493932,0.04981943,-0.060826987,-0.00047992216,0.029087052,0.0769738,-0.012587254,0.051933404,-0.03179033,-0.0050273747,0.04382406,0.023749167,-0.035389192,0.06500582,-0.0320506,-0.1302451,0.050052017,0.06795755,0.05814512,0.052644733,-0.096777774,-0.100980684,-0.06744454,-0.0530993,0.034261048,0.038248286,0.021831915,0.042281535,-0.06447962,-0.10143039,0.029220209,0.042550102,0.03562623,-0.054040093,0.067922786,0.09304291,0.023365615,0.0080342395,-2.7787529e-08,-0.024066513,0.032019295,-0.02502515,0.04053308,0.10446308,-0.017819827,0.0125990715,0.023501836,-0.06628549,-0.06534093,0.02671045,0.036410157,-0.015765311,0.09565296,-0.006838291,0.07884826,0.12109659,-0.059509803,0.027970113,-0.030880677,0.028685626,0.08747712,-0.025193322,0.025216756,-0.02627585,0.024041552,-0.04139978,0.013036334,0.0021416834,-0.0043295575,0.03929775,0.05461998,-0.07744556,-0.0039106985,-0.045879,0.03703181,-0.056816004,0.038649824,0.0070343707,-0.08307031,0.08062903,0.04115359,0.16290338,0.064447775,0.0517947,-0.025867758,-0.009041796,-0.040086675,-0.00019277263,-0.014384162,-0.0019851408,0.0010355633,0.038958553,0.027904322,0.077169366,-0.06256072,-0.03793066,0.058291096,-0.10735314,-0.014646904,0.16815245,-0.029709915,-0.00853457,0.034913164]	2025-11-28 06:36:00.20814+00
22	2	user	Hello	[-0.06277182,0.05495885,0.052164827,0.08579001,-0.08274893,-0.07457298,0.06855474,0.018396396,-0.082011394,-0.037384827,0.012124947,0.0035183905,-0.004134336,-0.04378447,0.021807315,-0.005102723,0.019546596,-0.04234874,-0.11035958,0.0054245456,-0.055734944,0.028052496,-0.023158668,0.028481463,-0.05370964,-0.052601613,0.033939313,0.04538862,0.023718528,-0.07312084,0.054777794,0.017047301,0.08136034,-0.0028627208,0.011958111,0.07355855,-0.09423755,-0.081362106,0.04001539,0.00069214177,-0.013393283,-0.054538038,0.005151336,-0.026139844,0.036807027,-0.033959605,0.021093136,0.055948902,0.057781328,-0.0054184333,-0.068413205,-0.09023707,-0.042866826,0.023652645,0.12149356,0.032392815,-0.022659443,-0.023281783,0.04886606,-0.059351552,-0.034066014,0.035962615,-0.08115783,-0.02197948,0.013187931,-0.045855485,-0.07041992,-0.052603327,-0.04802923,-0.07454615,-0.028731756,0.012831798,-0.042921696,0.0053662807,-0.03909762,0.015919356,0.02024351,0.0052667405,0.009581305,-0.004767642,0.048087742,-0.073096566,-0.050344553,0.009653053,0.01349656,0.00043027458,0.019725263,0.06249543,-0.018227207,0.031097203,-0.08885386,0.048132326,0.026074268,-0.011494051,-0.09936174,-0.027338207,0.076215364,-0.0020966616,-0.1235887,0.29806525,0.056306396,0.0784801,0.011043557,0.05240005,-0.0011879792,0.00096576154,-0.054327294,0.026764685,-0.012194156,0.010717053,-3.7194375e-05,-0.03556564,-0.03208552,0.016168773,0.08674971,0.018139428,-0.0110174995,0.049740296,0.022581061,-2.2364427e-05,0.0149390595,-0.0111762965,0.00565934,-0.004114813,0.0031826769,0.023864971,0.01805109,-5.850476e-33,0.05610703,-0.03449848,0.03311174,0.16772287,-0.031038081,-0.0048354007,-0.06106495,-0.06271104,0.02742655,0.06364004,0.043340404,0.060829412,-0.018160818,0.042804115,0.019024156,0.087977946,-0.039132778,0.0441426,-0.004940989,0.051052675,-0.054319076,0.011173145,0.0266991,0.07509662,0.048690215,-0.04354276,0.013338743,-0.10262991,0.052156687,0.022232395,-0.029741721,-0.04227064,0.022984536,0.039574414,0.009094863,0.020864723,0.005092681,-0.062764086,-0.050217602,-0.005224962,-0.053498216,0.029773468,0.02175362,-0.020677958,0.023866154,0.005806612,-0.0012138687,0.022660295,0.0031566247,0.030960428,-0.052968077,0.018676946,-0.14015342,0.04147822,-0.010278186,-0.011593199,-0.03345825,-0.05058887,0.046867877,0.024715118,0.033496816,0.111707635,-0.040348567,-0.004284519,-0.08074369,-0.056112204,0.03833861,0.011508367,0.06873789,-0.038117286,-0.04598826,-0.016439557,0.024412928,0.011722152,0.008168548,0.03903684,0.026186554,0.010481773,0.042860202,-0.04638155,0.0064811986,0.044423383,-0.018837655,0.007263401,0.056179553,0.05347792,-0.021483827,-0.084485725,-0.012813943,-0.03947559,-0.058026526,0.031333957,0.045417354,0.011839145,-0.017906267,4.586216e-33,0.1315079,0.079328135,-0.0949596,-0.024472203,-0.05581625,-0.009145215,-0.032090455,0.11379319,-0.14441635,0.008509635,0.030667048,-0.012414874,0.07017048,0.028179785,0.04082211,0.019590896,0.14295043,0.05686997,-0.040122133,-0.017843962,-0.061384447,0.0008760912,-0.054906067,-0.0071025193,-0.00049413054,-0.013119328,-0.0022669104,0.058566704,-0.099715136,-0.025532443,0.07856465,0.020517731,-0.004633373,0.030302614,0.016833317,0.091437556,0.016769681,-0.079802915,0.042510305,-0.084397376,-0.023859037,0.047019456,0.0024148768,0.10931789,-0.03390537,-0.06402094,-0.03772382,0.029074695,-0.042449303,0.01586189,-0.0906065,-0.05576635,0.022608776,0.008000312,-0.02246998,0.022058245,-0.025199104,0.030339602,0.010110777,-0.01854739,0.01698953,0.07631009,0.041620586,0.08752064,-0.012092754,0.031135183,-0.032190464,0.012798013,0.01353873,-0.029752422,0.03678993,-0.005846071,-0.011055585,0.03867036,-0.020741418,-0.011265095,-0.02376753,-0.009984557,-0.023108358,0.012011306,-0.010644548,0.051360656,-0.02773402,-0.00021139724,0.0009463179,-0.031582613,0.051229227,0.044328563,-0.0037734606,-0.04166805,0.028954597,0.033061296,-0.01518424,-0.00015772131,-0.044124383,-1.48035e-08,-0.008695881,0.00013003444,0.016471129,0.059228875,0.04553873,0.03312675,-0.093358465,-0.039027292,-0.020656172,0.012607512,0.06953954,0.07919185,-0.07191089,-0.0047849757,0.08800475,0.047588486,-0.052192725,-0.007525613,-0.05771185,-0.09295851,-0.0045015584,0.0011780538,0.024447203,-0.064039655,-0.003227544,-0.02796537,-0.03540759,0.025036765,-0.009852727,0.013252409,0.0011385321,0.17805432,-0.036146276,-0.007625851,-0.03220121,-0.042293202,0.0047744615,0.028531766,0.07472298,-0.014894043,-0.056220707,0.02723575,-0.01119946,-0.10166787,-0.019529235,0.027246423,0.03508112,-0.081605636,-0.0013377811,-0.0763519,-0.03995738,0.0407819,0.06012862,0.0725458,0.06967504,0.089091316,0.015957808,-0.014873604,-0.046741575,-0.013411331,0.06513468,0.050906006,0.051483568,0.007092133]	2025-11-28 07:55:38.530107+00
23	2	assistant	We've said hello a few times already, Abhishek, would you like to talk about a specific coding topic?	[-0.09860537,-0.0022883096,-0.03810267,-0.010885215,0.008459289,-0.061464235,0.07238977,0.010167759,-0.085185386,-0.019685186,-0.057676,-0.0040498283,0.004832769,-0.035293847,0.098820485,0.03196975,-0.0016331391,-0.0034331556,-0.05660261,0.041139584,0.06577361,-0.046756387,0.02138099,0.05678123,-0.040228102,-0.013968785,0.069554456,0.024817409,0.017642397,-0.013772405,-0.08081332,0.053187735,0.08934323,0.041616373,0.006544828,0.07670757,-0.03195734,-0.052009434,-0.058679823,-0.0112370495,-0.1179008,0.018497178,0.028230947,0.010301585,-0.026611676,-0.05874683,-0.023506055,-0.004976954,-0.059075575,-0.054275878,-0.03322022,-0.05382032,0.003669139,-0.016684527,0.084128976,-0.05410746,0.0036009047,0.02807201,0.021507828,-0.020495804,-0.013229299,0.05072569,-0.021060906,0.070353776,0.053158794,-0.01749757,-0.022349823,0.0972062,-0.029941956,-0.023118963,-0.104912974,-0.006844337,-0.02022514,0.11801003,0.013600849,-0.052849755,0.006729,0.01036969,0.021138348,-0.038857497,0.009329165,-0.062680095,-0.034456253,0.07300815,0.024819782,0.035383575,0.04240171,0.086585835,-0.10171013,-0.007226925,-0.04977506,0.012168011,0.13223249,-0.00064045517,0.002410858,0.006324008,0.023549508,-0.03364727,-0.03967,0.017230408,-0.002913025,-0.018047359,-0.026311792,0.002310095,-0.008369496,-0.006077501,-0.026442332,0.069853656,-0.010458909,-0.07918608,-0.06587731,0.041525908,0.02430586,-0.062497534,0.08273541,-0.010945192,0.075614996,0.016175421,0.07725416,0.025167102,0.0026914098,-0.023490662,-0.121792704,0.0260801,-0.01675232,-0.0047219167,-0.0042897104,-4.1402876e-33,0.063161775,-0.020851072,-0.030222395,0.12862873,0.02740492,-0.031056046,-0.05453635,-0.0011594762,0.0027257018,-0.017958274,0.09677506,-0.013647344,0.022099696,0.032545965,-0.0028630034,-0.050938558,-0.022909362,-0.031292528,-0.020634847,-0.01564152,0.007969305,-0.065459065,0.004286573,0.0801968,0.07236449,0.08243895,0.013217778,-0.11148277,0.12364435,0.011287875,-0.054095607,-0.0029401835,-0.07959631,-0.037790228,0.02421294,0.015098009,0.023470117,-0.02555881,-0.06759301,0.008222977,-0.021658042,0.0139609445,-0.014505005,-0.072013855,0.11431663,-0.023719093,-0.005229714,-0.005020115,-0.052242152,0.03547088,-0.029017054,0.10649195,-0.00023137909,0.008784456,0.020347083,-0.03548881,-0.0031900124,-0.13362867,0.03786376,0.08541529,-0.0031225984,0.04167213,0.05407408,-0.11497307,-0.010315644,-0.024435129,-0.010139245,-0.014536622,0.043710005,-0.05477749,-0.028712949,0.010579471,-0.034712236,0.014932733,-0.05729648,0.083924435,-0.016127542,0.020056264,-0.03039994,-0.050750606,3.6823756e-05,0.0039170035,-0.028973887,-0.032083884,0.019164655,0.04942201,0.063531175,-0.077873625,-0.09627132,0.063398734,-0.029576074,-0.023200482,0.06338165,-0.042382363,0.041048575,1.3692296e-33,0.03906065,0.035351243,-0.09928747,-0.004190593,-0.000529906,-0.02497438,0.019232435,0.0030271225,0.023701597,0.05665592,0.0139983315,-0.041651152,0.0017945505,0.018529804,0.031416263,-0.023957413,-0.06176811,-0.019494345,0.0037874468,0.04023163,-0.01732722,0.082567036,-0.11286249,-0.05529431,0.016378012,0.029292095,-0.044352405,0.030179141,-0.015003132,-0.009244495,-0.047396306,0.021415237,-0.029075297,0.025378708,-0.00052152365,-0.009536475,0.051890574,-0.097626075,0.026505914,-0.0028688728,0.074626565,-0.076823734,-0.01309188,0.022394992,-2.716463e-05,-0.057465073,-0.0798681,0.034123484,0.013664366,0.036200404,-0.0060479324,-0.04266536,0.06530863,-0.057200994,-0.03771132,0.06386057,-0.023584858,-0.0033554572,0.09284739,0.057556327,-0.062589586,0.012946984,0.109891765,-0.0130887395,-0.016283574,-0.07093447,-0.025559017,0.008256223,0.015801322,-0.10476281,0.05084316,-0.004887189,-0.04549172,0.06376595,-0.05561364,0.04179219,0.05913374,-0.10467315,-0.09303455,0.080341265,0.05950504,0.026467917,0.0007512439,0.047043867,0.0019628175,0.08591935,0.021254549,0.05038284,0.0062837913,-0.11060974,-0.07339293,0.016536452,0.026395207,-0.02894119,-0.016872162,-2.7952218e-08,-0.04999183,0.045292098,0.019413749,0.013870552,0.019430397,0.02177978,-0.02803255,-0.025186714,-0.023242816,-0.00037362333,0.008037432,0.07149352,-0.08296018,0.09695834,0.08157393,-0.0071452805,-0.019055896,-0.041760847,-0.005334397,-0.00026493435,0.03710447,0.071985304,-0.032850027,0.06913903,-0.08756058,-0.027792998,0.0628443,0.03396533,-0.04923308,-0.05102865,-0.03669826,0.11593743,0.045684487,0.024111899,-0.01173558,-0.05632515,-0.03080301,-0.040382415,-0.012515584,-0.11098742,0.039877404,0.017296573,0.05819349,0.002047809,0.04189117,0.027029462,0.026913216,-0.086275466,-0.08425325,0.038204845,-0.10300825,-0.02189631,-0.027207093,0.062386222,0.13645597,0.07368674,-0.06909388,-0.0097756665,0.004171959,0.048180096,0.052032206,0.13771021,-0.022236591,0.046292704]	2025-11-28 07:55:43.999066+00
\.


--
-- Data for Name: user_knowledge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_knowledge (id, user_id, fact_type, fact_key, fact_value, confidence, source_message_id, created_at, updated_at) FROM stdin;
1	default_user	profession	profession	software developer	0.7	5	2025-11-27 23:16:17.395776+00	2025-11-27 23:16:17.395776+00
2	default_user	preference	likes	Coding.	0.6	7	2025-11-27 23:16:50.692713+00	2025-11-27 23:16:50.692713+00
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2025-11-27 12:46:04
20211116045059	2025-11-27 12:46:04
20211116050929	2025-11-27 12:46:05
20211116051442	2025-11-27 12:46:06
20211116212300	2025-11-27 12:46:06
20211116213355	2025-11-27 12:46:07
20211116213934	2025-11-27 12:46:08
20211116214523	2025-11-27 12:46:08
20211122062447	2025-11-27 12:46:09
20211124070109	2025-11-27 12:46:10
20211202204204	2025-11-27 12:46:10
20211202204605	2025-11-27 12:46:11
20211210212804	2025-11-27 12:46:13
20211228014915	2025-11-27 12:46:13
20220107221237	2025-11-27 12:46:14
20220228202821	2025-11-27 12:46:15
20220312004840	2025-11-27 12:46:15
20220603231003	2025-11-27 12:46:16
20220603232444	2025-11-27 12:46:17
20220615214548	2025-11-27 12:46:17
20220712093339	2025-11-27 12:46:18
20220908172859	2025-11-27 12:46:19
20220916233421	2025-11-27 12:46:19
20230119133233	2025-11-27 12:46:20
20230128025114	2025-11-27 12:46:21
20230128025212	2025-11-27 12:46:21
20230227211149	2025-11-27 12:46:22
20230228184745	2025-11-27 12:46:23
20230308225145	2025-11-27 12:46:23
20230328144023	2025-11-27 12:46:24
20231018144023	2025-11-27 12:46:25
20231204144023	2025-11-27 12:46:25
20231204144024	2025-11-27 12:46:26
20231204144025	2025-11-27 12:46:27
20240108234812	2025-11-27 12:46:27
20240109165339	2025-11-27 12:46:28
20240227174441	2025-11-27 12:46:29
20240311171622	2025-11-27 12:46:30
20240321100241	2025-11-27 12:46:31
20240401105812	2025-11-27 12:46:33
20240418121054	2025-11-27 12:46:34
20240523004032	2025-11-27 12:46:36
20240618124746	2025-11-27 12:46:37
20240801235015	2025-11-27 12:46:37
20240805133720	2025-11-27 12:46:38
20240827160934	2025-11-27 12:46:38
20240919163303	2025-11-27 12:46:39
20240919163305	2025-11-27 12:46:40
20241019105805	2025-11-27 12:46:41
20241030150047	2025-11-27 12:46:43
20241108114728	2025-11-27 12:46:44
20241121104152	2025-11-27 12:46:44
20241130184212	2025-11-27 12:46:45
20241220035512	2025-11-27 12:46:46
20241220123912	2025-11-27 12:46:46
20241224161212	2025-11-27 12:46:47
20250107150512	2025-11-27 12:46:47
20250110162412	2025-11-27 12:46:48
20250123174212	2025-11-27 12:46:49
20250128220012	2025-11-27 12:46:49
20250506224012	2025-11-27 12:46:50
20250523164012	2025-11-27 12:46:50
20250714121412	2025-11-27 12:46:51
20250905041441	2025-11-27 12:46:52
20251103001201	2025-11-27 12:46:52
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2025-11-27 12:46:02.479993
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2025-11-27 12:46:02.499303
2	storage-schema	5c7968fd083fcea04050c1b7f6253c9771b99011	2025-11-27 12:46:02.513042
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2025-11-27 12:46:02.55232
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2025-11-27 12:46:02.61516
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2025-11-27 12:46:02.620946
6	change-column-name-in-get-size	f93f62afdf6613ee5e7e815b30d02dc990201044	2025-11-27 12:46:02.632057
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2025-11-27 12:46:02.641499
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2025-11-27 12:46:02.648025
9	fix-search-function	3a0af29f42e35a4d101c259ed955b67e1bee6825	2025-11-27 12:46:02.655562
10	search-files-search-function	68dc14822daad0ffac3746a502234f486182ef6e	2025-11-27 12:46:02.662711
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2025-11-27 12:46:02.669663
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2025-11-27 12:46:02.677161
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2025-11-27 12:46:02.682072
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2025-11-27 12:46:02.689711
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2025-11-27 12:46:02.721536
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2025-11-27 12:46:02.72652
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2025-11-27 12:46:02.731459
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2025-11-27 12:46:02.735779
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2025-11-27 12:46:02.742169
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2025-11-27 12:46:02.746109
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2025-11-27 12:46:02.752294
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2025-11-27 12:46:02.767943
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2025-11-27 12:46:02.779552
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2025-11-27 12:46:02.788027
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2025-11-27 12:46:02.793181
26	objects-prefixes	ef3f7871121cdc47a65308e6702519e853422ae2	2025-11-27 12:46:02.799096
27	search-v2	33b8f2a7ae53105f028e13e9fcda9dc4f356b4a2	2025-11-27 12:46:02.815064
28	object-bucket-name-sorting	ba85ec41b62c6a30a3f136788227ee47f311c436	2025-11-27 12:46:03.384251
29	create-prefixes	a7b1a22c0dc3ab630e3055bfec7ce7d2045c5b7b	2025-11-27 12:46:03.390153
30	update-object-levels	6c6f6cc9430d570f26284a24cf7b210599032db7	2025-11-27 12:46:03.395665
31	objects-level-index	33f1fef7ec7fea08bb892222f4f0f5d79bab5eb8	2025-11-27 12:46:04.159647
32	backward-compatible-index-on-objects	2d51eeb437a96868b36fcdfb1ddefdf13bef1647	2025-11-27 12:46:04.895266
33	backward-compatible-index-on-prefixes	fe473390e1b8c407434c0e470655945b110507bf	2025-11-27 12:46:04.938438
34	optimize-search-function-v1	82b0e469a00e8ebce495e29bfa70a0797f7ebd2c	2025-11-27 12:46:04.940401
35	add-insert-trigger-prefixes	63bb9fd05deb3dc5e9fa66c83e82b152f0caf589	2025-11-27 12:46:04.949451
36	optimise-existing-functions	81cf92eb0c36612865a18016a38496c530443899	2025-11-27 12:46:04.954351
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2025-11-27 12:46:04.961987
38	iceberg-catalog-flag-on-buckets	19a8bd89d5dfa69af7f222a46c726b7c41e462c5	2025-11-27 12:46:04.966853
39	add-search-v2-sort-support	39cf7d1e6bf515f4b02e41237aba845a7b492853	2025-11-27 12:46:04.97691
40	fix-prefix-race-conditions-optimized	fd02297e1c67df25a9fc110bf8c8a9af7fb06d1f	2025-11-27 12:46:04.982546
41	add-object-level-update-trigger	44c22478bf01744b2129efc480cd2edc9a7d60e9	2025-11-27 12:46:04.995518
42	rollback-prefix-triggers	f2ab4f526ab7f979541082992593938c05ee4b47	2025-11-27 12:46:05.002756
43	fix-object-level	ab837ad8f1c7d00cc0b7310e989a23388ff29fc6	2025-11-27 12:46:05.00954
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2025-11-27 12:46:05.014833
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2025-11-27 12:46:05.020696
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2025-11-27 12:46:05.038543
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2025-11-27 12:46:05.044937
48	iceberg-catalog-ids	2666dff93346e5d04e0a878416be1d5fec345d6f	2025-11-27 12:46:05.049315
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, level) FROM stdin;
\.


--
-- Data for Name: prefixes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.prefixes (bucket_id, name, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 1, false);


--
-- Name: conversations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conversations_id_seq', 2, true);


--
-- Name: messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.messages_id_seq', 23, true);


--
-- Name: user_knowledge_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_knowledge_id_seq', 2, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: conversations conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: user_knowledge user_knowledge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_knowledge
    ADD CONSTRAINT user_knowledge_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: prefixes prefixes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT prefixes_pkey PRIMARY KEY (bucket_id, level, name);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: idx_conversations_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_conversations_user_id ON public.conversations USING btree (user_id);


--
-- Name: idx_messages_conversation_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_messages_conversation_id ON public.messages USING btree (conversation_id);


--
-- Name: idx_user_knowledge_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_knowledge_user_id ON public.user_knowledge USING btree (user_id);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_key; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_key ON realtime.subscription USING btree (subscription_id, entity, filters);


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_name_bucket_level_unique; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_name_bucket_level_unique ON storage.objects USING btree (name COLLATE "C", bucket_id, level);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_lower_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_lower_name ON storage.objects USING btree ((path_tokens[level]), lower(name) text_pattern_ops, bucket_id, level);


--
-- Name: idx_prefixes_lower_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_prefixes_lower_name ON storage.prefixes USING btree (bucket_id, level, ((string_to_array(name, '/'::text))[level]), lower(name) text_pattern_ops);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_bucket_id_level_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX objects_bucket_id_level_idx ON storage.objects USING btree (bucket_id, level, name COLLATE "C");


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: objects objects_delete_delete_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_delete_delete_prefix AFTER DELETE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects objects_insert_create_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_insert_create_prefix BEFORE INSERT ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.objects_insert_prefix_trigger();


--
-- Name: objects objects_update_create_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_update_create_prefix BEFORE UPDATE ON storage.objects FOR EACH ROW WHEN (((new.name <> old.name) OR (new.bucket_id <> old.bucket_id))) EXECUTE FUNCTION storage.objects_update_prefix_trigger();


--
-- Name: prefixes prefixes_create_hierarchy; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER prefixes_create_hierarchy BEFORE INSERT ON storage.prefixes FOR EACH ROW WHEN ((pg_trigger_depth() < 1)) EXECUTE FUNCTION storage.prefixes_insert_trigger();


--
-- Name: prefixes prefixes_delete_hierarchy; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER prefixes_delete_hierarchy AFTER DELETE ON storage.prefixes FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: messages messages_conversation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_conversation_id_fkey FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON DELETE CASCADE;


--
-- Name: user_knowledge user_knowledge_source_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_knowledge
    ADD CONSTRAINT user_knowledge_source_message_id_fkey FOREIGN KEY (source_message_id) REFERENCES public.messages(id) ON DELETE SET NULL;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: prefixes prefixes_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT "prefixes_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: prefixes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.prefixes ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION halfvec_in(cstring, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_in(cstring, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_in(cstring, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.halfvec_in(cstring, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_in(cstring, oid, integer) TO service_role;


--
-- Name: FUNCTION halfvec_out(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_out(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_out(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_out(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_out(public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_recv(internal, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_recv(internal, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_recv(internal, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.halfvec_recv(internal, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_recv(internal, oid, integer) TO service_role;


--
-- Name: FUNCTION halfvec_send(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_send(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_send(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_send(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_send(public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_typmod_in(cstring[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_typmod_in(cstring[]) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_typmod_in(cstring[]) TO anon;
GRANT ALL ON FUNCTION public.halfvec_typmod_in(cstring[]) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_typmod_in(cstring[]) TO service_role;


--
-- Name: FUNCTION sparsevec_in(cstring, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_in(cstring, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_in(cstring, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_in(cstring, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_in(cstring, oid, integer) TO service_role;


--
-- Name: FUNCTION sparsevec_out(public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_out(public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_out(public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_out(public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_out(public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_recv(internal, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_recv(internal, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_recv(internal, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_recv(internal, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_recv(internal, oid, integer) TO service_role;


--
-- Name: FUNCTION sparsevec_send(public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_send(public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_send(public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_send(public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_send(public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_typmod_in(cstring[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_typmod_in(cstring[]) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_typmod_in(cstring[]) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_typmod_in(cstring[]) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_typmod_in(cstring[]) TO service_role;


--
-- Name: FUNCTION vector_in(cstring, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_in(cstring, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.vector_in(cstring, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.vector_in(cstring, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.vector_in(cstring, oid, integer) TO service_role;


--
-- Name: FUNCTION vector_out(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_out(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_out(public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_out(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_out(public.vector) TO service_role;


--
-- Name: FUNCTION vector_recv(internal, oid, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_recv(internal, oid, integer) TO postgres;
GRANT ALL ON FUNCTION public.vector_recv(internal, oid, integer) TO anon;
GRANT ALL ON FUNCTION public.vector_recv(internal, oid, integer) TO authenticated;
GRANT ALL ON FUNCTION public.vector_recv(internal, oid, integer) TO service_role;


--
-- Name: FUNCTION vector_send(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_send(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_send(public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_send(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_send(public.vector) TO service_role;


--
-- Name: FUNCTION vector_typmod_in(cstring[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_typmod_in(cstring[]) TO postgres;
GRANT ALL ON FUNCTION public.vector_typmod_in(cstring[]) TO anon;
GRANT ALL ON FUNCTION public.vector_typmod_in(cstring[]) TO authenticated;
GRANT ALL ON FUNCTION public.vector_typmod_in(cstring[]) TO service_role;


--
-- Name: FUNCTION array_to_halfvec(real[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_halfvec(real[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_halfvec(real[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_halfvec(real[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_halfvec(real[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_sparsevec(real[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_sparsevec(real[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_sparsevec(real[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_sparsevec(real[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_sparsevec(real[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_vector(real[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_vector(real[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_vector(real[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_vector(real[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_vector(real[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_halfvec(double precision[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_halfvec(double precision[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_halfvec(double precision[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_halfvec(double precision[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_halfvec(double precision[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_sparsevec(double precision[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_sparsevec(double precision[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_sparsevec(double precision[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_sparsevec(double precision[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_sparsevec(double precision[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_vector(double precision[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_vector(double precision[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_vector(double precision[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_vector(double precision[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_vector(double precision[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_halfvec(integer[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_halfvec(integer[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_halfvec(integer[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_halfvec(integer[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_halfvec(integer[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_sparsevec(integer[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_sparsevec(integer[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_sparsevec(integer[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_sparsevec(integer[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_sparsevec(integer[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_vector(integer[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_vector(integer[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_vector(integer[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_vector(integer[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_vector(integer[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_halfvec(numeric[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_halfvec(numeric[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_halfvec(numeric[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_halfvec(numeric[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_halfvec(numeric[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_sparsevec(numeric[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_sparsevec(numeric[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_sparsevec(numeric[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_sparsevec(numeric[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_sparsevec(numeric[], integer, boolean) TO service_role;


--
-- Name: FUNCTION array_to_vector(numeric[], integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.array_to_vector(numeric[], integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.array_to_vector(numeric[], integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.array_to_vector(numeric[], integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.array_to_vector(numeric[], integer, boolean) TO service_role;


--
-- Name: FUNCTION halfvec_to_float4(public.halfvec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_to_float4(public.halfvec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_to_float4(public.halfvec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.halfvec_to_float4(public.halfvec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_to_float4(public.halfvec, integer, boolean) TO service_role;


--
-- Name: FUNCTION halfvec(public.halfvec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec(public.halfvec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.halfvec(public.halfvec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.halfvec(public.halfvec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec(public.halfvec, integer, boolean) TO service_role;


--
-- Name: FUNCTION halfvec_to_sparsevec(public.halfvec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_to_sparsevec(public.halfvec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_to_sparsevec(public.halfvec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.halfvec_to_sparsevec(public.halfvec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_to_sparsevec(public.halfvec, integer, boolean) TO service_role;


--
-- Name: FUNCTION halfvec_to_vector(public.halfvec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_to_vector(public.halfvec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_to_vector(public.halfvec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.halfvec_to_vector(public.halfvec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_to_vector(public.halfvec, integer, boolean) TO service_role;


--
-- Name: FUNCTION sparsevec_to_halfvec(public.sparsevec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_to_halfvec(public.sparsevec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_to_halfvec(public.sparsevec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_to_halfvec(public.sparsevec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_to_halfvec(public.sparsevec, integer, boolean) TO service_role;


--
-- Name: FUNCTION sparsevec(public.sparsevec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec(public.sparsevec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec(public.sparsevec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.sparsevec(public.sparsevec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec(public.sparsevec, integer, boolean) TO service_role;


--
-- Name: FUNCTION sparsevec_to_vector(public.sparsevec, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_to_vector(public.sparsevec, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_to_vector(public.sparsevec, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_to_vector(public.sparsevec, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_to_vector(public.sparsevec, integer, boolean) TO service_role;


--
-- Name: FUNCTION vector_to_float4(public.vector, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_to_float4(public.vector, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.vector_to_float4(public.vector, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.vector_to_float4(public.vector, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.vector_to_float4(public.vector, integer, boolean) TO service_role;


--
-- Name: FUNCTION vector_to_halfvec(public.vector, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_to_halfvec(public.vector, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.vector_to_halfvec(public.vector, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.vector_to_halfvec(public.vector, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.vector_to_halfvec(public.vector, integer, boolean) TO service_role;


--
-- Name: FUNCTION vector_to_sparsevec(public.vector, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_to_sparsevec(public.vector, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.vector_to_sparsevec(public.vector, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.vector_to_sparsevec(public.vector, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.vector_to_sparsevec(public.vector, integer, boolean) TO service_role;


--
-- Name: FUNCTION vector(public.vector, integer, boolean); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector(public.vector, integer, boolean) TO postgres;
GRANT ALL ON FUNCTION public.vector(public.vector, integer, boolean) TO anon;
GRANT ALL ON FUNCTION public.vector(public.vector, integer, boolean) TO authenticated;
GRANT ALL ON FUNCTION public.vector(public.vector, integer, boolean) TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO postgres;


--
-- Name: FUNCTION binary_quantize(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.binary_quantize(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.binary_quantize(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.binary_quantize(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.binary_quantize(public.halfvec) TO service_role;


--
-- Name: FUNCTION binary_quantize(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.binary_quantize(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.binary_quantize(public.vector) TO anon;
GRANT ALL ON FUNCTION public.binary_quantize(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.binary_quantize(public.vector) TO service_role;


--
-- Name: FUNCTION cosine_distance(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.cosine_distance(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.cosine_distance(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.cosine_distance(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.cosine_distance(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION cosine_distance(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.cosine_distance(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.cosine_distance(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.cosine_distance(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.cosine_distance(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION cosine_distance(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.cosine_distance(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.cosine_distance(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.cosine_distance(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.cosine_distance(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION halfvec_accum(double precision[], public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_accum(double precision[], public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_accum(double precision[], public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_accum(double precision[], public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_accum(double precision[], public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_add(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_add(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_add(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_add(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_add(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_avg(double precision[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_avg(double precision[]) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_avg(double precision[]) TO anon;
GRANT ALL ON FUNCTION public.halfvec_avg(double precision[]) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_avg(double precision[]) TO service_role;


--
-- Name: FUNCTION halfvec_cmp(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_cmp(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_cmp(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_cmp(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_cmp(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_combine(double precision[], double precision[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_combine(double precision[], double precision[]) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_combine(double precision[], double precision[]) TO anon;
GRANT ALL ON FUNCTION public.halfvec_combine(double precision[], double precision[]) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_combine(double precision[], double precision[]) TO service_role;


--
-- Name: FUNCTION halfvec_concat(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_concat(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_concat(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_concat(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_concat(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_eq(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_eq(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_eq(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_eq(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_eq(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_ge(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_ge(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_ge(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_ge(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_ge(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_gt(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_gt(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_gt(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_gt(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_gt(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_l2_squared_distance(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_l2_squared_distance(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_l2_squared_distance(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_l2_squared_distance(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_l2_squared_distance(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_le(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_le(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_le(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_le(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_le(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_lt(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_lt(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_lt(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_lt(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_lt(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_mul(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_mul(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_mul(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_mul(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_mul(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_ne(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_ne(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_ne(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_ne(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_ne(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_negative_inner_product(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_negative_inner_product(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_negative_inner_product(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_negative_inner_product(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_negative_inner_product(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_spherical_distance(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_spherical_distance(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_spherical_distance(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_spherical_distance(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_spherical_distance(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION halfvec_sub(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.halfvec_sub(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.halfvec_sub(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.halfvec_sub(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.halfvec_sub(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION hamming_distance(bit, bit); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.hamming_distance(bit, bit) TO postgres;
GRANT ALL ON FUNCTION public.hamming_distance(bit, bit) TO anon;
GRANT ALL ON FUNCTION public.hamming_distance(bit, bit) TO authenticated;
GRANT ALL ON FUNCTION public.hamming_distance(bit, bit) TO service_role;


--
-- Name: FUNCTION hnsw_bit_support(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.hnsw_bit_support(internal) TO postgres;
GRANT ALL ON FUNCTION public.hnsw_bit_support(internal) TO anon;
GRANT ALL ON FUNCTION public.hnsw_bit_support(internal) TO authenticated;
GRANT ALL ON FUNCTION public.hnsw_bit_support(internal) TO service_role;


--
-- Name: FUNCTION hnsw_halfvec_support(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.hnsw_halfvec_support(internal) TO postgres;
GRANT ALL ON FUNCTION public.hnsw_halfvec_support(internal) TO anon;
GRANT ALL ON FUNCTION public.hnsw_halfvec_support(internal) TO authenticated;
GRANT ALL ON FUNCTION public.hnsw_halfvec_support(internal) TO service_role;


--
-- Name: FUNCTION hnsw_sparsevec_support(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.hnsw_sparsevec_support(internal) TO postgres;
GRANT ALL ON FUNCTION public.hnsw_sparsevec_support(internal) TO anon;
GRANT ALL ON FUNCTION public.hnsw_sparsevec_support(internal) TO authenticated;
GRANT ALL ON FUNCTION public.hnsw_sparsevec_support(internal) TO service_role;


--
-- Name: FUNCTION hnswhandler(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.hnswhandler(internal) TO postgres;
GRANT ALL ON FUNCTION public.hnswhandler(internal) TO anon;
GRANT ALL ON FUNCTION public.hnswhandler(internal) TO authenticated;
GRANT ALL ON FUNCTION public.hnswhandler(internal) TO service_role;


--
-- Name: FUNCTION inner_product(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.inner_product(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.inner_product(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.inner_product(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.inner_product(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION inner_product(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.inner_product(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.inner_product(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.inner_product(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.inner_product(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION inner_product(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.inner_product(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.inner_product(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.inner_product(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.inner_product(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION ivfflat_bit_support(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.ivfflat_bit_support(internal) TO postgres;
GRANT ALL ON FUNCTION public.ivfflat_bit_support(internal) TO anon;
GRANT ALL ON FUNCTION public.ivfflat_bit_support(internal) TO authenticated;
GRANT ALL ON FUNCTION public.ivfflat_bit_support(internal) TO service_role;


--
-- Name: FUNCTION ivfflat_halfvec_support(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.ivfflat_halfvec_support(internal) TO postgres;
GRANT ALL ON FUNCTION public.ivfflat_halfvec_support(internal) TO anon;
GRANT ALL ON FUNCTION public.ivfflat_halfvec_support(internal) TO authenticated;
GRANT ALL ON FUNCTION public.ivfflat_halfvec_support(internal) TO service_role;


--
-- Name: FUNCTION ivfflathandler(internal); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.ivfflathandler(internal) TO postgres;
GRANT ALL ON FUNCTION public.ivfflathandler(internal) TO anon;
GRANT ALL ON FUNCTION public.ivfflathandler(internal) TO authenticated;
GRANT ALL ON FUNCTION public.ivfflathandler(internal) TO service_role;


--
-- Name: FUNCTION jaccard_distance(bit, bit); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.jaccard_distance(bit, bit) TO postgres;
GRANT ALL ON FUNCTION public.jaccard_distance(bit, bit) TO anon;
GRANT ALL ON FUNCTION public.jaccard_distance(bit, bit) TO authenticated;
GRANT ALL ON FUNCTION public.jaccard_distance(bit, bit) TO service_role;


--
-- Name: FUNCTION l1_distance(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l1_distance(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.l1_distance(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.l1_distance(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.l1_distance(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION l1_distance(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l1_distance(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.l1_distance(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.l1_distance(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.l1_distance(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION l1_distance(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l1_distance(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.l1_distance(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.l1_distance(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.l1_distance(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION l2_distance(public.halfvec, public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_distance(public.halfvec, public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.l2_distance(public.halfvec, public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.l2_distance(public.halfvec, public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_distance(public.halfvec, public.halfvec) TO service_role;


--
-- Name: FUNCTION l2_distance(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_distance(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.l2_distance(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.l2_distance(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_distance(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION l2_distance(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_distance(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.l2_distance(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.l2_distance(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.l2_distance(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION l2_norm(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_norm(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.l2_norm(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.l2_norm(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_norm(public.halfvec) TO service_role;


--
-- Name: FUNCTION l2_norm(public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_norm(public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.l2_norm(public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.l2_norm(public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_norm(public.sparsevec) TO service_role;


--
-- Name: FUNCTION l2_normalize(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_normalize(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.l2_normalize(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.l2_normalize(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_normalize(public.halfvec) TO service_role;


--
-- Name: FUNCTION l2_normalize(public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_normalize(public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.l2_normalize(public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.l2_normalize(public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.l2_normalize(public.sparsevec) TO service_role;


--
-- Name: FUNCTION l2_normalize(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.l2_normalize(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.l2_normalize(public.vector) TO anon;
GRANT ALL ON FUNCTION public.l2_normalize(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.l2_normalize(public.vector) TO service_role;


--
-- Name: FUNCTION sparsevec_cmp(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_cmp(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_cmp(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_cmp(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_cmp(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_eq(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_eq(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_eq(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_eq(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_eq(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_ge(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_ge(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_ge(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_ge(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_ge(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_gt(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_gt(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_gt(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_gt(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_gt(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_l2_squared_distance(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_l2_squared_distance(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_l2_squared_distance(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_l2_squared_distance(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_l2_squared_distance(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_le(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_le(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_le(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_le(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_le(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_lt(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_lt(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_lt(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_lt(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_lt(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_ne(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_ne(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_ne(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_ne(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_ne(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION sparsevec_negative_inner_product(public.sparsevec, public.sparsevec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sparsevec_negative_inner_product(public.sparsevec, public.sparsevec) TO postgres;
GRANT ALL ON FUNCTION public.sparsevec_negative_inner_product(public.sparsevec, public.sparsevec) TO anon;
GRANT ALL ON FUNCTION public.sparsevec_negative_inner_product(public.sparsevec, public.sparsevec) TO authenticated;
GRANT ALL ON FUNCTION public.sparsevec_negative_inner_product(public.sparsevec, public.sparsevec) TO service_role;


--
-- Name: FUNCTION subvector(public.halfvec, integer, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.subvector(public.halfvec, integer, integer) TO postgres;
GRANT ALL ON FUNCTION public.subvector(public.halfvec, integer, integer) TO anon;
GRANT ALL ON FUNCTION public.subvector(public.halfvec, integer, integer) TO authenticated;
GRANT ALL ON FUNCTION public.subvector(public.halfvec, integer, integer) TO service_role;


--
-- Name: FUNCTION subvector(public.vector, integer, integer); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.subvector(public.vector, integer, integer) TO postgres;
GRANT ALL ON FUNCTION public.subvector(public.vector, integer, integer) TO anon;
GRANT ALL ON FUNCTION public.subvector(public.vector, integer, integer) TO authenticated;
GRANT ALL ON FUNCTION public.subvector(public.vector, integer, integer) TO service_role;


--
-- Name: FUNCTION vector_accum(double precision[], public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_accum(double precision[], public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_accum(double precision[], public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_accum(double precision[], public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_accum(double precision[], public.vector) TO service_role;


--
-- Name: FUNCTION vector_add(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_add(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_add(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_add(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_add(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_avg(double precision[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_avg(double precision[]) TO postgres;
GRANT ALL ON FUNCTION public.vector_avg(double precision[]) TO anon;
GRANT ALL ON FUNCTION public.vector_avg(double precision[]) TO authenticated;
GRANT ALL ON FUNCTION public.vector_avg(double precision[]) TO service_role;


--
-- Name: FUNCTION vector_cmp(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_cmp(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_cmp(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_cmp(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_cmp(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_combine(double precision[], double precision[]); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_combine(double precision[], double precision[]) TO postgres;
GRANT ALL ON FUNCTION public.vector_combine(double precision[], double precision[]) TO anon;
GRANT ALL ON FUNCTION public.vector_combine(double precision[], double precision[]) TO authenticated;
GRANT ALL ON FUNCTION public.vector_combine(double precision[], double precision[]) TO service_role;


--
-- Name: FUNCTION vector_concat(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_concat(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_concat(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_concat(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_concat(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_dims(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_dims(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.vector_dims(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.vector_dims(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.vector_dims(public.halfvec) TO service_role;


--
-- Name: FUNCTION vector_dims(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_dims(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_dims(public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_dims(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_dims(public.vector) TO service_role;


--
-- Name: FUNCTION vector_eq(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_eq(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_eq(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_eq(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_eq(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_ge(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_ge(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_ge(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_ge(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_ge(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_gt(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_gt(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_gt(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_gt(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_gt(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_l2_squared_distance(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_l2_squared_distance(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_l2_squared_distance(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_l2_squared_distance(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_l2_squared_distance(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_le(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_le(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_le(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_le(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_le(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_lt(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_lt(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_lt(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_lt(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_lt(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_mul(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_mul(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_mul(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_mul(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_mul(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_ne(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_ne(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_ne(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_ne(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_ne(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_negative_inner_product(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_negative_inner_product(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_negative_inner_product(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_negative_inner_product(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_negative_inner_product(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_norm(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_norm(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_norm(public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_norm(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_norm(public.vector) TO service_role;


--
-- Name: FUNCTION vector_spherical_distance(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_spherical_distance(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_spherical_distance(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_spherical_distance(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_spherical_distance(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION vector_sub(public.vector, public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.vector_sub(public.vector, public.vector) TO postgres;
GRANT ALL ON FUNCTION public.vector_sub(public.vector, public.vector) TO anon;
GRANT ALL ON FUNCTION public.vector_sub(public.vector, public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.vector_sub(public.vector, public.vector) TO service_role;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO supabase_realtime_admin;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO supabase_realtime_admin;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO supabase_realtime_admin;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO supabase_realtime_admin;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION avg(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.avg(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.avg(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.avg(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.avg(public.halfvec) TO service_role;


--
-- Name: FUNCTION avg(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.avg(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.avg(public.vector) TO anon;
GRANT ALL ON FUNCTION public.avg(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.avg(public.vector) TO service_role;


--
-- Name: FUNCTION sum(public.halfvec); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sum(public.halfvec) TO postgres;
GRANT ALL ON FUNCTION public.sum(public.halfvec) TO anon;
GRANT ALL ON FUNCTION public.sum(public.halfvec) TO authenticated;
GRANT ALL ON FUNCTION public.sum(public.halfvec) TO service_role;


--
-- Name: FUNCTION sum(public.vector); Type: ACL; Schema: public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION public.sum(public.vector) TO postgres;
GRANT ALL ON FUNCTION public.sum(public.vector) TO anon;
GRANT ALL ON FUNCTION public.sum(public.vector) TO authenticated;
GRANT ALL ON FUNCTION public.sum(public.vector) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE conversations; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.conversations TO anon;
GRANT ALL ON TABLE public.conversations TO authenticated;
GRANT ALL ON TABLE public.conversations TO service_role;


--
-- Name: SEQUENCE conversations_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.conversations_id_seq TO anon;
GRANT ALL ON SEQUENCE public.conversations_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.conversations_id_seq TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.messages TO anon;
GRANT ALL ON TABLE public.messages TO authenticated;
GRANT ALL ON TABLE public.messages TO service_role;


--
-- Name: SEQUENCE messages_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.messages_id_seq TO anon;
GRANT ALL ON SEQUENCE public.messages_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.messages_id_seq TO service_role;


--
-- Name: TABLE user_knowledge; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_knowledge TO anon;
GRANT ALL ON TABLE public.user_knowledge TO authenticated;
GRANT ALL ON TABLE public.user_knowledge TO service_role;


--
-- Name: SEQUENCE user_knowledge_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.user_knowledge_id_seq TO anon;
GRANT ALL ON SEQUENCE public.user_knowledge_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.user_knowledge_id_seq TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;
GRANT SELECT ON TABLE realtime.schema_migrations TO anon;
GRANT SELECT ON TABLE realtime.schema_migrations TO authenticated;
GRANT SELECT ON TABLE realtime.schema_migrations TO service_role;
GRANT ALL ON TABLE realtime.schema_migrations TO supabase_realtime_admin;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;
GRANT ALL ON TABLE realtime.subscription TO supabase_realtime_admin;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO supabase_realtime_admin;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE prefixes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.prefixes TO service_role;
GRANT ALL ON TABLE storage.prefixes TO authenticated;
GRANT ALL ON TABLE storage.prefixes TO anon;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict 5gyBGqQM7NTaUQjq6Wye2kcOHSKJZcnWgaNe9eiLDqh936fAHYamqOcJMDJ3TIm

--
-- PostgreSQL database cluster dump complete
--

