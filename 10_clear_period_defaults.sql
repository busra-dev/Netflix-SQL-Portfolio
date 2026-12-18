ALTER TABLE public.netflix_movies_verified_raw
    ALTER COLUMN report_period DROP DEFAULT;

ALTER TABLE public.netflix_series_utf8_raw
    ALTER COLUMN report_period DROP DEFAULT;