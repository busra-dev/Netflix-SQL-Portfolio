ALTER TABLE public.netflix_movies_verified_raw
    ALTER COLUMN report_period SET DEFAULT '2025-H2';

ALTER TABLE public.netflix_series_utf8_raw
    ALTER COLUMN report_period SET DEFAULT '2025-H2';