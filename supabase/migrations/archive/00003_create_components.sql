-- Component type enum
CREATE TYPE component_type AS ENUM (
    'fork_lowers',
    'fork_full',
    'shock_air_can',
    'shock_full',
    'dropper_post',
    'chain',
    'cassette',
    'chainring',
    'brake_pads_front',
    'brake_pads_rear',
    'brake_rotors',
    'brake_fluid',
    'tyres_front',
    'tyres_rear',
    'sealant',
    'bottom_bracket',
    'headset',
    'hub_bearings_front',
    'hub_bearings_rear',
    'pivot_bearings',
    'rear_derailleur',
    'cables_housing',
    'pedals'
);

-- Components table
CREATE TABLE public.components (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bike_id UUID NOT NULL REFERENCES public.bikes(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    component_type component_type NOT NULL,
    brand TEXT,
    model TEXT,
    installed_date DATE DEFAULT CURRENT_DATE,
    installed_at_km DECIMAL(10, 2) DEFAULT 0,
    installed_at_hours DECIMAL(10, 2) DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_components_bike_id ON public.components(bike_id);
CREATE INDEX idx_components_type ON public.components(component_type);

-- Enable RLS
ALTER TABLE public.components ENABLE ROW LEVEL SECURITY;

-- RLS Policies (through bike ownership)
CREATE POLICY "Users can view own components"
    ON public.components FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own components"
    ON public.components FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own components"
    ON public.components FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own components"
    ON public.components FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

-- Updated_at trigger
CREATE TRIGGER components_updated_at
    BEFORE UPDATE ON public.components
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();
