-- Seed default service intervals for all component types
-- Based on pro mechanic expertise (Cannondale Factory Racing)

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
('pedals', 'Pedals', 'km', 5000, 'Service bearings or replace', 'Some pedals have serviceable bearings. Check for play and spin freely. Service or replace as needed.', 'https://www.youtube.com/watch?v=fLwMT5mkBBw');
