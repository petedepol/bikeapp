-- Migration: Component Tips and User AI Questions
-- Creates tables for maintenance tips with video links and cached AI Q&A

-- =====================================================
-- Component Tips Table
-- =====================================================
CREATE TABLE IF NOT EXISTS public.component_tips (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    service_type TEXT NOT NULL UNIQUE,
    tip TEXT NOT NULL,
    video_url TEXT,
    video_title TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE public.component_tips ENABLE ROW LEVEL SECURITY;

-- Everyone can read tips (no auth required for read)
DROP POLICY IF EXISTS "Anyone can read component tips" ON public.component_tips;
CREATE POLICY "Anyone can read component tips" ON public.component_tips
    FOR SELECT USING (true);

-- =====================================================
-- User AI Questions Table (cached Q&A)
-- =====================================================
CREATE TABLE IF NOT EXISTS public.user_ai_questions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    component_type TEXT NOT NULL,
    question TEXT NOT NULL,
    answer TEXT,
    asked_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE public.user_ai_questions ENABLE ROW LEVEL SECURITY;

-- Users can only see their own questions
DROP POLICY IF EXISTS "Users can read own questions" ON public.user_ai_questions;
CREATE POLICY "Users can read own questions" ON public.user_ai_questions
    FOR SELECT USING (auth.uid() = user_id);

-- Users can insert their own questions
DROP POLICY IF EXISTS "Users can insert own questions" ON public.user_ai_questions;
CREATE POLICY "Users can insert own questions" ON public.user_ai_questions
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Users can update their own questions (for caching answers)
DROP POLICY IF EXISTS "Users can update own questions" ON public.user_ai_questions;
CREATE POLICY "Users can update own questions" ON public.user_ai_questions
    FOR UPDATE USING (auth.uid() = user_id);

-- =====================================================
-- Seed Component Tips Data
-- =====================================================
INSERT INTO public.component_tips (service_type, tip, video_url, video_title) VALUES
-- Drivetrain
('chain', 'Replace at 0.5% wear to protect cassette and chainrings. Use a chain checker tool regularly.', 'https://www.youtube.com/watch?v=rWchudX-Tqs', 'How To Check & Replace Your Chain (Park Tool)'),
('cassette', 'Worn cassette causes skipping under load. Replace with chain if both worn.', 'https://www.youtube.com/watch?v=9KAaP7pbFV0', 'How To Replace A Cassette (GMBN Tech)'),
('chainring', 'Check teeth for shark-finning. Oval rings need specific alignment on crank.', 'https://www.youtube.com/watch?v=cDfJ93Kkl6Y', 'When To Replace Chainrings (GMBN Tech)'),
('rear_derailleur', 'B-tension and limit screws are key. Check hanger alignment if shifting is inconsistent.', 'https://www.youtube.com/watch?v=UkZxPIZ1ngY', 'Rear Derailleur Adjustment (Park Tool)'),

-- Brakes
('brake_pads_front', 'Check pad thickness monthly. Contaminated pads cause squeal - replace don''t clean.', 'https://www.youtube.com/watch?v=uk_nC9anQcM', 'How To Replace Disc Brake Pads (GMBN Tech)'),
('brake_pads_rear', 'Rear wears faster on MTB. Bed in new pads: 10 stops from moderate speed.', 'https://www.youtube.com/watch?v=uk_nC9anQcM', 'How To Replace Disc Brake Pads (GMBN Tech)'),
('brake_fluid', 'DOT fluid absorbs moisture over time. Shimano mineral oil doesn''t - but still service yearly.', 'https://www.youtube.com/watch?v=cIdKpP_S8nI', 'How To Bleed Brakes (GMBN Tech)'),
('brake_rotors', 'Minimum thickness is usually 1.5mm. Warped rotors cause pulsing. Replace in pairs.', 'https://www.youtube.com/watch?v=fC67pL-KVEY', 'Disc Brake Rotor Replacement (Park Tool)'),

-- Tyres
('tyres_front', 'Front tyre prioritises grip. Move worn front to rear, new tyre on front.', 'https://www.youtube.com/watch?v=eqR6nlZNeU8', 'Tubeless Tyre Setup (GMBN Tech)'),
('tyres_rear', 'Rear wears 2x faster than front. Check sidewalls for cuts on tubeless.', 'https://www.youtube.com/watch?v=eqR6nlZNeU8', 'Tubeless Tyre Setup (GMBN Tech)'),
('sealant', 'Top up every 2-3 months. Shake wheel to check if liquid still present.', 'https://www.youtube.com/watch?v=eqR6nlZNeU8', 'Tubeless Sealant Tips (GMBN Tech)'),

-- Suspension
('fork_lowers', 'Drop lowers every 50hrs. Clean foam rings, add 10ml 20wt oil per leg.', 'https://www.youtube.com/watch?v=L3Hfqt9McFQ', 'Fork Lower Leg Service (GMBN Tech)'),
('fork_full', 'Full service every 200hrs or yearly. Replace seals, oil, check damper.', 'https://www.youtube.com/watch?v=L3Hfqt9McFQ', 'Fork Full Service (GMBN Tech)'),
('shock_air_can', 'Air can service every 50hrs. Clean seals, add Slickoleum. Check for oil weep.', 'https://www.youtube.com/watch?v=D1ALGTjHLrk', 'Rear Shock Air Can Service (GMBN Tech)'),
('shock_full', 'Full service every 200hrs. Replace seals, oil, check damper. Often needs pro service.', 'https://www.youtube.com/watch?v=D1ALGTjHLrk', 'Rear Shock Full Service (GMBN Tech)'),
('dropper_post', 'Service every 200hrs. If dropping slow, likely needs air can service.', 'https://www.youtube.com/watch?v=RkWyPgCukRE', 'Dropper Post Service (GMBN Tech)'),

-- Bearings
('hub_bearings_front', 'Check for play by rocking wheel. Ceramic bearings need less grease.', 'https://www.youtube.com/watch?v=7caozsq7GPs', 'Hub Bearing Service (Park Tool)'),
('hub_bearings_rear', 'Rear bearings work harder. Repack grease every 5000km or if gritty.', 'https://www.youtube.com/watch?v=7caozsq7GPs', 'Hub Bearing Service (Park Tool)'),
('bottom_bracket', 'Creaking often isn''t BB - check pedals, chainring bolts first. Press-fit needs retorque.', 'https://www.youtube.com/watch?v=l9gRLqzqMEM', 'Bottom Bracket Replacement (Park Tool)'),
('headset', 'Check for play: front brake on, rock bars. Worn cups cause clunk.', 'https://www.youtube.com/watch?v=TqqLgMHlLnI', 'Headset Service (Park Tool)'),
('pivot_bearings', 'Check each pivot for play. Replace in sets if possible. Grease on install.', 'https://www.youtube.com/watch?v=qR8qIQ9x_kw', 'Pivot Bearing Replacement (GMBN Tech)'),

-- Other
('cables_housing', 'Replace cables yearly or when shifting/braking feels sluggish. Use fresh housing ends.', 'https://www.youtube.com/watch?v=Fk4g2I5kp3E', 'Cable Replacement (Park Tool)'),
('pedals', 'Service bearings every 5000km. Apply grease to threads when installing.', 'https://www.youtube.com/watch?v=pqe5BvPWlpE', 'Pedal Service (Park Tool)')

ON CONFLICT (service_type) DO UPDATE SET
    tip = EXCLUDED.tip,
    video_url = EXCLUDED.video_url,
    video_title = EXCLUDED.video_title,
    updated_at = NOW();

-- =====================================================
-- Indexes
-- =====================================================
CREATE INDEX IF NOT EXISTS idx_component_tips_service_type ON public.component_tips(service_type);
CREATE INDEX IF NOT EXISTS idx_user_ai_questions_user_id ON public.user_ai_questions(user_id);
CREATE INDEX IF NOT EXISTS idx_user_ai_questions_component ON public.user_ai_questions(user_id, component_type);
