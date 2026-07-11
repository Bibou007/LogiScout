-- ============================================================================
-- LogiScout v3.27 - Migration Supabase (CROUS 2026-2027 only)
-- ============================================================================

-- 1. searches.active DEFAULT true + update NULLs
alter table searches alter column active set default true;
update searches set active = true where active is null;

-- 2. Contrainte unique (source, source_id)
do $$
begin
  if not exists (select 1 from pg_constraint where conname = 'listings_source_source_id_unique') then
    alter table listings add constraint listings_source_source_id_unique unique (source, source_id);
  end if;
end$$;

-- 3. Index
create index if not exists idx_listings_active_city_price on listings (active, city, price);
create index if not exists idx_listings_first_seen on listings (first_seen desc);
create index if not exists idx_matches_user_listing on matches (user_id, listing_id);
create index if not exists idx_users_finished_daily on users (onboarding_step) where onboarding_step = 'finished';

-- 4. Patch états onboarding
alter table users alter column onboarding_step set default 'awaiting_city';
update users
set onboarding_step = 'awaiting_city', profile = '{}'::jsonb
where onboarding_step is distinct from 'finished'
  and onboarding_step is distinct from 'awaiting_city'
  and onboarding_step is distinct from 'awaiting_budget'
  and onboarding_step is distinct from 'awaiting_type'
  and onboarding_step is distinct from 'awaiting_freq';

-- 5. NETTOYAGE COMPLET
delete from matches;
delete from listings;
update searches set active = false;
update users set onboarding_step = 'awaiting_city', profile = '{}'::jsonb;
