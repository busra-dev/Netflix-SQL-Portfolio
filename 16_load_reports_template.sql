\set ON_ERROR_STOP on
-- Update the four file paths. Run only against empty raw tables.

ALTER TABLE public.netflix_movies_verified_raw
    ALTER COLUMN report_period SET DEFAULT '2026-H1';
ALTER TABLE public.netflix_series_utf8_raw
    ALTER COLUMN report_period SET DEFAULT '2026-H1';

\copy public.netflix_movies_verified_raw (title, available_globally, release_date, hours_viewed, runtime, views) FROM 'C:/your/data/netflix_movies_2026_h1_verified.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy public.netflix_series_utf8_raw (title, available_globally, release_date, hours_viewed, runtime, views) FROM 'C:/your/data/netflix_series_2026_h1_verified.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

ALTER TABLE public.netflix_movies_verified_raw ALTER COLUMN report_period DROP DEFAULT;
ALTER TABLE public.netflix_series_utf8_raw ALTER COLUMN report_period DROP DEFAULT;

ALTER TABLE public.netflix_movies_verified_raw
    ALTER COLUMN report_period SET DEFAULT '2025-H2';
ALTER TABLE public.netflix_series_utf8_raw
    ALTER COLUMN report_period SET DEFAULT '2025-H2';

\copy public.netflix_movies_verified_raw (title, available_globally, release_date, hours_viewed, runtime, views) FROM 'C:/your/data/netflix_movies_2025_h2_verified.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy public.netflix_series_utf8_raw (title, available_globally, release_date, hours_viewed, runtime, views) FROM 'C:/your/data/netflix_series_2025_h2_verified.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

ALTER TABLE public.netflix_movies_verified_raw ALTER COLUMN report_period DROP DEFAULT;
ALTER TABLE public.netflix_series_utf8_raw ALTER COLUMN report_period DROP DEFAULT;