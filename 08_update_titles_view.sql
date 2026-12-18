CREATE OR REPLACE VIEW public.netflix_titles AS
WITH source_rows AS (
    SELECT 'Movies'::text AS content_type, title, available_globally, release_date, hours_viewed, runtime, views, report_period
    FROM public.netflix_movies_verified_raw
    UNION ALL
    SELECT 'Series'::text AS content_type, title, available_globally, release_date, hours_viewed, runtime, views, report_period
    FROM public.netflix_series_utf8_raw
)
SELECT
    content_type,
    BTRIM(title) AS title,
    CASE LOWER(BTRIM(available_globally))
        WHEN 'yes' THEN TRUE
        WHEN 'no' THEN FALSE
        ELSE NULL
    END AS available_globally,
    CASE
        WHEN BTRIM(release_date) ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
        THEN BTRIM(release_date)::date
        ELSE NULL
    END AS release_date,
    CASE
        WHEN BTRIM(hours_viewed) ~ '^[0-9,]+$'
        THEN REPLACE(BTRIM(hours_viewed), ',', '')::bigint
        ELSE NULL
    END AS hours_viewed,
    CASE
        WHEN BTRIM(runtime) ~ '^[0-9]+:[0-5][0-9][*]?$'
        THEN SPLIT_PART(REPLACE(BTRIM(runtime), '*', ''), ':', 1)::integer * 60
           + SPLIT_PART(REPLACE(BTRIM(runtime), '*', ''), ':', 2)::integer
        ELSE NULL
    END AS runtime_minutes,
    COALESCE(BTRIM(runtime) LIKE '%*%', FALSE) AS runtime_marked,
    CASE
        WHEN BTRIM(views) ~ '^[0-9,]+$'
        THEN REPLACE(BTRIM(views), ',', '')::bigint
        ELSE NULL
    END AS views,
    report_period
FROM source_rows
WHERE NULLIF(BTRIM(hours_viewed), '') IS NOT NULL
  AND NULLIF(BTRIM(title), '') IS NOT NULL;