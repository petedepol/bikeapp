-- System-wide default intervals (not user-specific)
CREATE TABLE public.default_intervals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    component_type component_type NOT NULL UNIQUE,
    display_name TEXT NOT NULL,
    interval_type interval_type NOT NULL,
    interval_value INTEGER NOT NULL,
    description TEXT,
    howto_tip TEXT,
    howto_video_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Anyone authenticated can read defaults
ALTER TABLE public.default_intervals ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can read default intervals"
    ON public.default_intervals FOR SELECT
    TO authenticated
    USING (true);
