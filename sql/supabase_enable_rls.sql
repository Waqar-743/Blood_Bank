-- ────────────────────────────────────────────────────────────
-- ROW LEVEL SECURITY
-- Donor, patient and staff records must never be readable with the public
-- anon key. Enabling RLS with no policies denies all access through the
-- Supabase REST/Realtime APIs for the anon and authenticated roles. The
-- backend uses SUPABASE_SERVICE_KEY, which bypasses RLS, so it keeps working.
-- Run this once on existing projects; supabase_schema.sql now includes it.
-- ────────────────────────────────────────────────────────────
ALTER TABLE blood_groups    ENABLE ROW LEVEL SECURITY;
ALTER TABLE blood_banks     ENABLE ROW LEVEL SECURITY;
ALTER TABLE hospitals       ENABLE ROW LEVEL SECURITY;
ALTER TABLE staff           ENABLE ROW LEVEL SECURITY;
ALTER TABLE donors          ENABLE ROW LEVEL SECURITY;
ALTER TABLE donations       ENABLE ROW LEVEL SECURITY;
ALTER TABLE blood_inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE patients        ENABLE ROW LEVEL SECURITY;
ALTER TABLE blood_requests  ENABLE ROW LEVEL SECURITY;
ALTER TABLE transfusions    ENABLE ROW LEVEL SECURITY;

-- Views run with their owner's rights by default and would bypass RLS.
-- Make them respect the caller's permissions (PostgreSQL 15+).
ALTER VIEW v_donors_detail     SET (security_invoker = true);
ALTER VIEW v_donations_detail  SET (security_invoker = true);
ALTER VIEW v_inventory_detail  SET (security_invoker = true);
ALTER VIEW v_inventory_summary SET (security_invoker = true);
ALTER VIEW v_patients_detail   SET (security_invoker = true);
ALTER VIEW v_requests_detail   SET (security_invoker = true);
