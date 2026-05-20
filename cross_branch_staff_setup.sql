-- Cross-Branch Staff feature: optional columns for existing invoice table if you later sync invoices to Supabase.
-- Your current HTML stores invoices in browser/localStorage, so no SQL is required for basic use.
-- Keep this file for future cloud invoice sync.

-- Example future columns:
-- alter table public.salon_sales add column if not exists staff_home_branch_id bigint;
-- alter table public.salon_sales add column if not exists work_branch_id bigint;
-- alter table public.salon_sales add column if not exists is_cross_branch boolean default false;
