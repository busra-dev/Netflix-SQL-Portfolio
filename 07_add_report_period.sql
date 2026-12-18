ALTER TABLE public.netflix_movies_verified_raw
    ADD COLUMN IF NOT EXISTS report_period TEXT;

ALTER TABLE public.netflix_series_utf8_raw
    ADD COLUMN IF NOT EXISTS report_period TEXT;

UPDATE public.netflix_movies_verified_raw
SET report_period = '2026-H1'
WHERE report_period IS NULL;

UPDATE public.netflix_series_utf8_raw
SET report_period = '2026-H1'
WHERE report_period IS NULL;