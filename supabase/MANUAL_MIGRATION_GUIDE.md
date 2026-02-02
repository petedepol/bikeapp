# Manual Migration Guide for Spanner

If the consolidated migration (`00000_consolidated_schema.sql`) fails in Supabase SQL Editor, run each section separately.

## Prerequisites

Make sure you're running SQL in the Supabase Dashboard SQL Editor as the `postgres` role (default).

## Step-by-Step Execution

### Step 1: Extensions
```sql
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
```

### Step 2: ENUMs (run each block separately)

**Bike Type:**
```sql
DO $$ BEGIN
    CREATE TYPE bike_type AS ENUM ('mountain', 'road', 'gravel', 'hybrid', 'ebike', 'other');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;
```

**Component Type:**
```sql
DO $$ BEGIN
    CREATE TYPE component_type AS ENUM (
        'fork_lowers', 'fork_full', 'shock_air_can', 'shock_full', 'dropper_post',
        'chain', 'cassette', 'chainring',
        'brake_pads_front', 'brake_pads_rear', 'brake_rotors', 'brake_fluid',
        'tyres_front', 'tyres_rear', 'sealant',
        'bottom_bracket', 'headset', 'hub_bearings_front', 'hub_bearings_rear', 'pivot_bearings',
        'rear_derailleur', 'cables_housing', 'pedals'
    );
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;
```

**Interval Type:**
```sql
DO $$ BEGIN
    CREATE TYPE interval_type AS ENUM ('km', 'hours', 'days');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;
```

**Service Action:**
```sql
DO $$ BEGIN
    CREATE TYPE service_action AS ENUM ('serviced', 'replaced');
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;
```

### Step 3: Utility Functions
```sql
CREATE OR REPLACE FUNCTION public.update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

### Step 4: Tables (run in this order)

Copy each `CREATE TABLE IF NOT EXISTS` statement from the consolidated file, in order:
1. `profiles`
2. `bikes`
3. `components`
4. `service_intervals`
5. `service_history`
6. `default_intervals`
7. `rides`

### Step 5: Indexes
Run all `CREATE INDEX IF NOT EXISTS` statements at once.

### Step 6: Enable RLS
Run all `ALTER TABLE ... ENABLE ROW LEVEL SECURITY` statements at once.

### Step 7: Policies
Run policies table by table. Each policy needs `DROP POLICY IF EXISTS` followed by `CREATE POLICY`.

### Step 8: Triggers

**Profile creation trigger:**
```sql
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
```

**Updated_at triggers:** Run each `DROP TRIGGER IF EXISTS` / `CREATE TRIGGER` pair.

**Bike totals trigger:** Copy the `update_bike_totals()` function and trigger from the consolidated file.

### Step 9: Seed Data
Run the `INSERT INTO public.default_intervals ... ON CONFLICT` statement.

## Verification

After migration, verify with:

```sql
-- Check tables exist
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'public' ORDER BY table_name;

-- Check seed data
SELECT COUNT(*) FROM public.default_intervals;
-- Expected: 23

-- Check trigger on auth.users
SELECT trigger_name FROM information_schema.triggers
WHERE event_object_table = 'users' AND trigger_schema = 'auth';
-- Expected: on_auth_user_created
```

## Troubleshooting

**"permission denied for table users"**
- The trigger on `auth.users` requires elevated permissions
- Make sure you're using the `postgres` role in SQL Editor
- If still failing, create the trigger via Database > Triggers in Dashboard

**"type already exists"**
- Safe to ignore - the `DO $$ ... EXCEPTION` pattern handles this

**"function does not exist: gen_random_uuid()"**
- The pgcrypto extension wasn't enabled
- Run `CREATE EXTENSION IF NOT EXISTS "pgcrypto";` first

## Original Migration Files

The original 7 migration files are archived in `supabase/migrations/archive/` for reference.
