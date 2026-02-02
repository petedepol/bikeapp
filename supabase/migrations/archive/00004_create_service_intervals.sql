-- Interval type enum
CREATE TYPE interval_type AS ENUM ('km', 'hours', 'days');

-- Service intervals table
CREATE TABLE public.service_intervals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    component_id UUID NOT NULL REFERENCES public.components(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    interval_type interval_type NOT NULL,
    interval_value INTEGER NOT NULL,
    last_serviced_date DATE,
    last_serviced_at_km DECIMAL(10, 2),
    last_serviced_at_hours DECIMAL(10, 2),
    is_custom BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_service_intervals_component_id ON public.service_intervals(component_id);

-- Enable RLS
ALTER TABLE public.service_intervals ENABLE ROW LEVEL SECURITY;

-- RLS via component -> bike -> user chain
CREATE POLICY "Users can view own service intervals"
    ON public.service_intervals FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_intervals.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own service intervals"
    ON public.service_intervals FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_intervals.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own service intervals"
    ON public.service_intervals FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_intervals.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own service intervals"
    ON public.service_intervals FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_intervals.component_id
            AND b.user_id = auth.uid()
        )
    );

-- Updated_at trigger
CREATE TRIGGER service_intervals_updated_at
    BEFORE UPDATE ON public.service_intervals
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();
