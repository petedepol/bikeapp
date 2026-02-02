-- Service action enum
CREATE TYPE service_action AS ENUM ('serviced', 'replaced');

-- Service history table
CREATE TABLE public.service_history (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    component_id UUID NOT NULL REFERENCES public.components(id) ON DELETE CASCADE,
    service_interval_id UUID REFERENCES public.service_intervals(id) ON DELETE SET NULL,
    action service_action NOT NULL,
    action_date DATE NOT NULL DEFAULT CURRENT_DATE,
    at_km DECIMAL(10, 2),
    at_hours DECIMAL(10, 2),
    notes TEXT,
    cost DECIMAL(10, 2),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_service_history_component_id ON public.service_history(component_id);
CREATE INDEX idx_service_history_action_date ON public.service_history(action_date);

-- Enable RLS
ALTER TABLE public.service_history ENABLE ROW LEVEL SECURITY;

-- RLS via component -> bike -> user chain
CREATE POLICY "Users can view own service history"
    ON public.service_history FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_history.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can insert own service history"
    ON public.service_history FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_history.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can update own service history"
    ON public.service_history FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_history.component_id
            AND b.user_id = auth.uid()
        )
    );

CREATE POLICY "Users can delete own service history"
    ON public.service_history FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.components c
            JOIN public.bikes b ON b.id = c.bike_id
            WHERE c.id = service_history.component_id
            AND b.user_id = auth.uid()
        )
    );
