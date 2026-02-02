-- Manual rides table (for users not using Strava)
CREATE TABLE public.rides (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bike_id UUID NOT NULL REFERENCES public.bikes(id) ON DELETE CASCADE,
    ride_date DATE NOT NULL DEFAULT CURRENT_DATE,
    distance_km DECIMAL(10, 2) NOT NULL DEFAULT 0,
    duration_hours DECIMAL(10, 2) NOT NULL DEFAULT 0,
    title TEXT,
    notes TEXT,
    is_from_strava BOOLEAN DEFAULT false,
    strava_activity_id BIGINT UNIQUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_rides_bike_id ON public.rides(bike_id);
CREATE INDEX idx_rides_ride_date ON public.rides(ride_date);
CREATE INDEX idx_rides_strava_activity_id ON public.rides(strava_activity_id);

-- Enable RLS
ALTER TABLE public.rides ENABLE ROW LEVEL SECURITY;

-- RLS via bike ownership
CREATE POLICY "Users can view own rides"
    ON public.rides FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own rides"
    ON public.rides FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own rides"
    ON public.rides FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own rides"
    ON public.rides FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

-- Function to update bike totals when a ride is added/updated/deleted
CREATE OR REPLACE FUNCTION public.update_bike_totals()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'DELETE' THEN
        UPDATE public.bikes
        SET
            total_distance_km = COALESCE((
                SELECT SUM(distance_km) FROM public.rides WHERE bike_id = OLD.bike_id
            ), 0),
            total_hours = COALESCE((
                SELECT SUM(duration_hours) FROM public.rides WHERE bike_id = OLD.bike_id
            ), 0),
            updated_at = NOW()
        WHERE id = OLD.bike_id;
        RETURN OLD;
    ELSE
        UPDATE public.bikes
        SET
            total_distance_km = COALESCE((
                SELECT SUM(distance_km) FROM public.rides WHERE bike_id = NEW.bike_id
            ), 0),
            total_hours = COALESCE((
                SELECT SUM(duration_hours) FROM public.rides WHERE bike_id = NEW.bike_id
            ), 0),
            updated_at = NOW()
        WHERE id = NEW.bike_id;
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER rides_update_bike_totals
    AFTER INSERT OR UPDATE OR DELETE ON public.rides
    FOR EACH ROW EXECUTE FUNCTION public.update_bike_totals();
