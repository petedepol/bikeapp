-- =============================================================================
-- SPANNER BIKE MAINTENANCE APP - CONSOLIDATED SCHEMA
-- =============================================================================
-- This file consolidates all migrations for running in Supabase SQL Editor.
-- It is fully idempotent - can be run multiple times safely.
-- =============================================================================

-- =============================================================================
-- SECTION 1: EXTENSIONS
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- =============================================================================
-- SECTION 2: CUSTOM TYPES (ENUMS)
-- =============================================================================

-- Bike type enum
DO $$ BEGIN
    CREATE TYPE bike_type AS ENUM (
        'mountain',
        'road',
        'gravel',
        'hybrid',
        'ebike',
        'other'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

-- Component type enum (23 types)
DO $$ BEGIN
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
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

-- Interval type enum
DO $$ BEGIN
    CREATE TYPE interval_type AS ENUM ('km', 'hours', 'days');
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

-- Service action enum
DO $$ BEGIN
    CREATE TYPE service_action AS ENUM ('serviced', 'replaced');
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

-- =============================================================================
-- SECTION 3: UTILITY FUNCTIONS
-- =============================================================================

-- Updated_at trigger function (used by multiple tables)
CREATE OR REPLACE FUNCTION public.update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- =============================================================================
-- SECTION 4: TABLES
-- =============================================================================

-- 4.1 Profiles table (extends auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT,
    display_name TEXT,
    strava_athlete_id BIGINT UNIQUE,
    strava_access_token TEXT,
    strava_refresh_token TEXT,
    strava_token_expires_at TIMESTAMPTZ,
    notification_enabled BOOLEAN DEFAULT true,
    notification_days_before INTEGER DEFAULT 7,
    distance_unit TEXT DEFAULT 'km' CHECK (distance_unit IN ('km', 'miles')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4.2 Bikes table
CREATE TABLE IF NOT EXISTS public.bikes (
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

-- 4.3 Components table
CREATE TABLE IF NOT EXISTS public.components (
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

-- 4.4 Service intervals table
CREATE TABLE IF NOT EXISTS public.service_intervals (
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

-- 4.5 Service history table
CREATE TABLE IF NOT EXISTS public.service_history (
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

-- 4.6 Default intervals table (system-wide lookup)
CREATE TABLE IF NOT EXISTS public.default_intervals (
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

-- 4.7 Rides table
CREATE TABLE IF NOT EXISTS public.rides (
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

-- =============================================================================
-- SECTION 5: INDEXES
-- =============================================================================

CREATE INDEX IF NOT EXISTS idx_bikes_user_id ON public.bikes(user_id);
CREATE INDEX IF NOT EXISTS idx_bikes_strava_gear_id ON public.bikes(strava_gear_id);
CREATE INDEX IF NOT EXISTS idx_components_bike_id ON public.components(bike_id);
CREATE INDEX IF NOT EXISTS idx_components_type ON public.components(component_type);
CREATE INDEX IF NOT EXISTS idx_service_intervals_component_id ON public.service_intervals(component_id);
CREATE INDEX IF NOT EXISTS idx_service_history_component_id ON public.service_history(component_id);
CREATE INDEX IF NOT EXISTS idx_service_history_action_date ON public.service_history(action_date);
CREATE INDEX IF NOT EXISTS idx_rides_bike_id ON public.rides(bike_id);
CREATE INDEX IF NOT EXISTS idx_rides_ride_date ON public.rides(ride_date);
CREATE INDEX IF NOT EXISTS idx_rides_strava_activity_id ON public.rides(strava_activity_id);

-- =============================================================================
-- SECTION 6: ROW LEVEL SECURITY
-- =============================================================================

-- Enable RLS on all tables
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bikes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.components ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.service_intervals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.service_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.default_intervals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rides ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------------------------------
-- 6.1 Profiles Policies
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own profile" ON public.profiles;
CREATE POLICY "Users can view own profile"
    ON public.profiles FOR SELECT
    USING (auth.uid() = id);

DROP POLICY IF EXISTS "Users can update own profile" ON public.profiles;
CREATE POLICY "Users can update own profile"
    ON public.profiles FOR UPDATE
    USING (auth.uid() = id);

DROP POLICY IF EXISTS "Users can insert own profile" ON public.profiles;
CREATE POLICY "Users can insert own profile"
    ON public.profiles FOR INSERT
    WITH CHECK (auth.uid() = id);

-- -----------------------------------------------------------------------------
-- 6.2 Bikes Policies
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own bikes" ON public.bikes;
CREATE POLICY "Users can view own bikes"
    ON public.bikes FOR SELECT
    USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own bikes" ON public.bikes;
CREATE POLICY "Users can insert own bikes"
    ON public.bikes FOR INSERT
    WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own bikes" ON public.bikes;
CREATE POLICY "Users can update own bikes"
    ON public.bikes FOR UPDATE
    USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own bikes" ON public.bikes;
CREATE POLICY "Users can delete own bikes"
    ON public.bikes FOR DELETE
    USING (auth.uid() = user_id);

-- -----------------------------------------------------------------------------
-- 6.3 Components Policies (via bike ownership)
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own components" ON public.components;
CREATE POLICY "Users can view own components"
    ON public.components FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can insert own components" ON public.components;
CREATE POLICY "Users can insert own components"
    ON public.components FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can update own components" ON public.components;
CREATE POLICY "Users can update own components"
    ON public.components FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can delete own components" ON public.components;
CREATE POLICY "Users can delete own components"
    ON public.components FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = components.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

-- -----------------------------------------------------------------------------
-- 6.4 Service Intervals Policies (via component -> bike -> user)
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own service intervals" ON public.service_intervals;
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

DROP POLICY IF EXISTS "Users can insert own service intervals" ON public.service_intervals;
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

DROP POLICY IF EXISTS "Users can update own service intervals" ON public.service_intervals;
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

DROP POLICY IF EXISTS "Users can delete own service intervals" ON public.service_intervals;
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

-- -----------------------------------------------------------------------------
-- 6.5 Service History Policies (via component -> bike -> user)
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own service history" ON public.service_history;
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

DROP POLICY IF EXISTS "Users can insert own service history" ON public.service_history;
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

DROP POLICY IF EXISTS "Users can update own service history" ON public.service_history;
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

DROP POLICY IF EXISTS "Users can delete own service history" ON public.service_history;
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

-- -----------------------------------------------------------------------------
-- 6.6 Default Intervals Policies (read-only for authenticated users)
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Authenticated users can read default intervals" ON public.default_intervals;
CREATE POLICY "Authenticated users can read default intervals"
    ON public.default_intervals FOR SELECT
    TO authenticated
    USING (true);

-- -----------------------------------------------------------------------------
-- 6.7 Rides Policies (via bike ownership)
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Users can view own rides" ON public.rides;
CREATE POLICY "Users can view own rides"
    ON public.rides FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can insert own rides" ON public.rides;
CREATE POLICY "Users can insert own rides"
    ON public.rides FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can update own rides" ON public.rides;
CREATE POLICY "Users can update own rides"
    ON public.rides FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

DROP POLICY IF EXISTS "Users can delete own rides" ON public.rides;
CREATE POLICY "Users can delete own rides"
    ON public.rides FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM public.bikes
            WHERE bikes.id = rides.bike_id
            AND bikes.user_id = auth.uid()
        )
    );

-- =============================================================================
-- SECTION 7: TRIGGERS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 7.1 Profile creation trigger (auto-create profile on user signup)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.profiles (id, email)
    VALUES (NEW.id, NEW.email);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- -----------------------------------------------------------------------------
-- 7.2 Updated_at triggers
-- -----------------------------------------------------------------------------

DROP TRIGGER IF EXISTS profiles_updated_at ON public.profiles;
CREATE TRIGGER profiles_updated_at
    BEFORE UPDATE ON public.profiles
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

DROP TRIGGER IF EXISTS bikes_updated_at ON public.bikes;
CREATE TRIGGER bikes_updated_at
    BEFORE UPDATE ON public.bikes
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

DROP TRIGGER IF EXISTS components_updated_at ON public.components;
CREATE TRIGGER components_updated_at
    BEFORE UPDATE ON public.components
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

DROP TRIGGER IF EXISTS service_intervals_updated_at ON public.service_intervals;
CREATE TRIGGER service_intervals_updated_at
    BEFORE UPDATE ON public.service_intervals
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

-- -----------------------------------------------------------------------------
-- 7.3 Bike totals update trigger (auto-update bike distance/hours on ride changes)
-- -----------------------------------------------------------------------------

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

DROP TRIGGER IF EXISTS rides_update_bike_totals ON public.rides;
CREATE TRIGGER rides_update_bike_totals
    AFTER INSERT OR UPDATE OR DELETE ON public.rides
    FOR EACH ROW EXECUTE FUNCTION public.update_bike_totals();

-- =============================================================================
-- SECTION 8: SEED DATA (Default Service Intervals)
-- =============================================================================

INSERT INTO public.default_intervals (component_type, display_name, interval_type, interval_value, description, howto_tip, howto_video_url) VALUES
-- Suspension
('fork_lowers', 'Fork (Lowers Service)', 'hours', 50, 'Basic lower leg service - clean and lubricate', 'Clean stanchions with isopropyl alcohol, replace dust wipers and foam rings, add fresh oil to lowers.', 'https://www.youtube.com/watch?v=D0_8aLrAUvQ'),
('fork_full', 'Fork (Full Service)', 'hours', 200, 'Complete fork rebuild with oil and seals', 'Full damper service including oil change, all seals, and bushings inspection. Consider sending to manufacturer.', 'https://www.youtube.com/watch?v=D0_8aLrAUvQ'),
('shock_air_can', 'Shock (Air Can Service)', 'hours', 50, 'Air can service and seal lubrication', 'Remove air can, clean and inspect seals, apply Slickoleum or equivalent, reassemble and set sag.', 'https://www.youtube.com/watch?v=ep09DJhQ9g4'),
('shock_full', 'Shock (Full Service)', 'hours', 200, 'Complete shock rebuild', 'Full damper service including nitrogen recharge. Best sent to manufacturer or authorized service center.', 'https://www.youtube.com/watch?v=ep09DJhQ9g4'),
('dropper_post', 'Dropper Post', 'hours', 200, 'Internal service or cartridge replacement', 'Service varies by brand. Some have serviceable cartridges, others require full replacement.', 'https://www.youtube.com/watch?v=TNhCxXbwxRk'),
-- Drivetrain
('chain', 'Chain', 'km', 2000, 'Replace when chain checker shows 0.5-0.75% wear', 'Use a chain checker tool. Replace at 0.5% for 12-speed, 0.75% for 11-speed and below.', 'https://www.youtube.com/watch?v=J04NYHO0xfe'),
('cassette', 'Cassette', 'km', 6000, 'Replace when teeth show shark-fin wear', 'If shifting is poor with a new chain, cassette is likely worn. Check for hooked/shark-fin teeth profiles.', 'https://www.youtube.com/watch?v=9NB3wwNwj48'),
('chainring', 'Chainring', 'km', 8000, 'Replace when teeth are visibly worn', 'Look for hooked, pointed, or asymmetric teeth. Worn rings cause chain skip under power.', 'https://www.youtube.com/watch?v=O0YibMDWBAw'),
-- Brakes
('brake_pads_front', 'Brake Pads (Front)', 'km', 1500, 'Replace when pad material below 1mm', 'Check pad thickness regularly. Replace when compound is less than 1mm or at wear indicators.', 'https://www.youtube.com/watch?v=JNPpSBsf4vc'),
('brake_pads_rear', 'Brake Pads (Rear)', 'km', 1500, 'Replace when pad material below 1mm', 'Rear pads often wear faster due to braking habits. Check thickness and replace as needed.', 'https://www.youtube.com/watch?v=JNPpSBsf4vc'),
('brake_rotors', 'Brake Rotors', 'km', 10000, 'Replace when below minimum thickness', 'Measure rotor thickness with calipers. Minimum thickness is usually stamped on rotor (typically 1.5mm).', 'https://www.youtube.com/watch?v=Q4RGxpbO9mI'),
('brake_fluid', 'Brake Fluid', 'days', 365, 'Bleed brakes and replace fluid annually', 'DOT fluid absorbs moisture over time reducing performance. Mineral oil is more stable but still benefits from annual service.', 'https://www.youtube.com/watch?v=qNE3DLLhgao'),
-- Tyres
('tyres_front', 'Tyres (Front)', 'km', 3000, 'Replace when tread worn or sidewalls damaged', 'Check knob height and shape. Look for cuts, bulges, or dry rot in sidewalls.', 'https://www.youtube.com/watch?v=wjIrI4hGf8w'),
('tyres_rear', 'Tyres (Rear)', 'km', 3000, 'Replace when tread worn or sidewalls damaged', 'Rear tyres wear faster. Consider rotating front to rear when front is still good.', 'https://www.youtube.com/watch?v=wjIrI4hGf8w'),
('sealant', 'Tubeless Sealant', 'days', 90, 'Top up or replace sealant every 3 months', 'Sealant dries out over time. Shake wheels to check for liquid sound. Top up 60-120ml per tyre.', 'https://www.youtube.com/watch?v=XMGXhCJsLMY'),
-- Bearings
('bottom_bracket', 'Bottom Bracket', 'km', 4000, 'Replace when play or grinding detected', 'Check for lateral play by wiggling cranks. Spin and listen for grinding or roughness.', 'https://www.youtube.com/watch?v=JMFVHhVJqhs'),
('headset', 'Headset', 'km', 5000, 'Clean, inspect, and regrease bearings', 'Check for play by applying front brake and rocking bike. Clean races and add fresh grease.', 'https://www.youtube.com/watch?v=PXm2GbMJhZE'),
('hub_bearings_front', 'Hub Bearings (Front)', 'km', 8000, 'Service or replace wheel bearings', 'Spin wheel and check for grinding. Check for lateral play at rim.', 'https://www.youtube.com/watch?v=WD9ldcZZzwc'),
('hub_bearings_rear', 'Hub Bearings (Rear)', 'km', 8000, 'Service or replace wheel bearings', 'Rear hubs work harder due to drivetrain forces. Check freehub engagement while servicing.', 'https://www.youtube.com/watch?v=WD9ldcZZzwc'),
('pivot_bearings', 'Pivot Bearings', 'hours', 200, 'Inspect and replace worn pivot bearings', 'Check each pivot for play and roughness. Replace in sets if possible for even wear.', 'https://www.youtube.com/watch?v=1Kt8w1LM9Hc'),
-- Other
('rear_derailleur', 'Rear Derailleur', 'km', 5000, 'Check jockey wheels, hanger alignment, and cable', 'Inspect jockey wheel teeth for wear. Check hanger alignment with gauge. Replace frayed cables.', 'https://www.youtube.com/watch?v=UkZxPIZ1ngY'),
('cables_housing', 'Cables & Housing', 'days', 365, 'Replace shift and brake cables annually', 'Frayed or corroded cables affect shifting and braking. Replace housing if kinked or contaminated.', 'https://www.youtube.com/watch?v=s_-gx7e8sCo'),
('pedals', 'Pedals', 'km', 5000, 'Service bearings or replace', 'Some pedals have serviceable bearings. Check for play and spin freely. Service or replace as needed.', 'https://www.youtube.com/watch?v=fLwMT5mkBBw')
ON CONFLICT (component_type) DO UPDATE SET
    display_name = EXCLUDED.display_name,
    interval_type = EXCLUDED.interval_type,
    interval_value = EXCLUDED.interval_value,
    description = EXCLUDED.description,
    howto_tip = EXCLUDED.howto_tip,
    howto_video_url = EXCLUDED.howto_video_url;

-- =============================================================================
-- END OF CONSOLIDATED SCHEMA
-- =============================================================================
