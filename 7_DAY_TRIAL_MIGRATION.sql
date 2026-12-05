
-- Allow a new dealer to create exactly one active trial profile lasting at most 7 days.
-- This does not let a dealer edit their status or extend a trial later.
drop policy if exists shop_profiles_insert_own on public.shop_profiles;
create policy shop_profiles_insert_own on public.shop_profiles
for insert to authenticated with check (
  auth.uid() = user_id
  and status = 'active'
  and trial_started_at between now() - interval '2 minutes' and now() + interval '2 minutes'
  and trial_ends_at > now()
  and trial_ends_at <= trial_started_at + interval '7 days 2 minutes'
  and paid_until is null
);
