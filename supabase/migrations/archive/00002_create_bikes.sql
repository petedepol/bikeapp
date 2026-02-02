-- Bike type enum
CREATE TYPE bike_type AS ENUM (
    'mountain',
    'road',
    'gravel',
    'hybrid',
    'ebike',
    'other'
);

-- Bikes table
CREATE TABLE public.bikes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    strava_gear_id TEXT UNIQUE,
    bike_type bike_type DEFAULT 'mountain',
    total_distance_km DECIMAL(10, 2) DEFAULT 0,
    total_hours DECIMAL(10, 2) DEFAULT 0,
    is_primary BOOLEAN DEFAULT false,
    image_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_bikes_user_id ON public.bikes(user_id);
CREATE INDEX idx_bikes_strava_gear_id ON public.bikes(strava_gear_id);

-- Enable RLS
ALTER TABLE public.bikes ENABLE ROW LEVEL SECURITY;

-- RLS Policies
CREATE POLICY "Users can view own bikes"
    ON public.bikes FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own bikes"
    ON public.bikes FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own bikes"
    ON public.bikes FOR UPDATE
    USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own bikes"
    ON public.bikes FOR DELETE
    USING (auth.uid() = user_id);

-- Updated_at trigger
CREATE TRIGGER bikes_updated_at
    BEFORE UPDATE ON public.bikes
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();
