--
-- PostgreSQL database dump
--

\restrict nS0yqfxf7QyngPM2YhHgY87jjN2Qnc8ciGToGZ5tE7kUcGweLgQFa6BQOKLJmua

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: netflix_movies_verified_raw; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.netflix_movies_verified_raw (
    title text,
    available_globally text,
    release_date text,
    hours_viewed text,
    runtime text,
    views text,
    report_period text
);


ALTER TABLE public.netflix_movies_verified_raw OWNER TO postgres;

--
-- Name: netflix_series_utf8_raw; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.netflix_series_utf8_raw (
    title text,
    available_globally text,
    release_date text,
    hours_viewed text,
    runtime text,
    views text,
    report_period text
);


ALTER TABLE public.netflix_series_utf8_raw OWNER TO postgres;

--
-- Name: netflix_titles; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.netflix_titles AS
 WITH source_rows AS (
         SELECT 'Movies'::text AS content_type,
            netflix_movies_verified_raw.title,
            netflix_movies_verified_raw.available_globally,
            netflix_movies_verified_raw.release_date,
            netflix_movies_verified_raw.hours_viewed,
            netflix_movies_verified_raw.runtime,
            netflix_movies_verified_raw.views,
            netflix_movies_verified_raw.report_period
           FROM public.netflix_movies_verified_raw
        UNION ALL
         SELECT 'Series'::text AS content_type,
            netflix_series_utf8_raw.title,
            netflix_series_utf8_raw.available_globally,
            netflix_series_utf8_raw.release_date,
            netflix_series_utf8_raw.hours_viewed,
            netflix_series_utf8_raw.runtime,
            netflix_series_utf8_raw.views,
            netflix_series_utf8_raw.report_period
           FROM public.netflix_series_utf8_raw
        )
 SELECT content_type,
    btrim(title) AS title,
        CASE lower(btrim(available_globally))
            WHEN 'yes'::text THEN true
            WHEN 'no'::text THEN false
            ELSE NULL::boolean
        END AS available_globally,
        CASE
            WHEN (btrim(release_date) ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'::text) THEN (btrim(release_date))::date
            ELSE NULL::date
        END AS release_date,
        CASE
            WHEN (btrim(hours_viewed) ~ '^[0-9,]+$'::text) THEN (replace(btrim(hours_viewed), ','::text, ''::text))::bigint
            ELSE NULL::bigint
        END AS hours_viewed,
        CASE
            WHEN (btrim(runtime) ~ '^[0-9]+:[0-5][0-9][*]?$'::text) THEN (((split_part(replace(btrim(runtime), '*'::text, ''::text), ':'::text, 1))::integer * 60) + (split_part(replace(btrim(runtime), '*'::text, ''::text), ':'::text, 2))::integer)
            ELSE NULL::integer
        END AS runtime_minutes,
    COALESCE((btrim(runtime) ~~ '%*%'::text), false) AS runtime_marked,
        CASE
            WHEN (btrim(views) ~ '^[0-9,]+$'::text) THEN (replace(btrim(views), ','::text, ''::text))::bigint
            ELSE NULL::bigint
        END AS views,
    report_period
   FROM source_rows
  WHERE ((NULLIF(btrim(hours_viewed), ''::text) IS NOT NULL) AND (NULLIF(btrim(title), ''::text) IS NOT NULL));


ALTER VIEW public.netflix_titles OWNER TO postgres;

--
-- PostgreSQL database dump complete
--

\unrestrict nS0yqfxf7QyngPM2YhHgY87jjN2Qnc8ciGToGZ5tE7kUcGweLgQFa6BQOKLJmua

