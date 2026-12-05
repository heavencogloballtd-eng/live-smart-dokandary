-- Live Smart Dokandary: 7-day free trial + ৳199 / 30-day subscription
-- Run AFTER Live_Smart_Dokandary_Supabase_Setup.sql

alter table public.shop_profiles
  add column if not exists trial_started_at timestamptz,
  add column if not exists trial_ends_at timestamptz,
  add column if not exists paid_until timestamptz;

-- Existing profiles are NOT silently given a new free trial.
-- New signups create their own 7-day trial in the app.

-- A logged-in dealer can expire only their own expired trial/subscription.
create or replace function public.expire_my_trial()
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare affected integer := 0;
begin
  update public.shop_profiles
     set status = 'suspended'
   where user_id = auth.uid()
     and status = 'active'
     and ((paid_until is not null and paid_until <= now())
       or (paid_until is null and trial_ends_at is not null and trial_ends_at <= now()));
  get diagnostics affected = row_count;
  return affected > 0;
end;
$$;
revoke all on function public.expire_my_trial() from public;
grant execute on function public.expire_my_trial() to authenticated;

-- Cloud data is available only while the account has a valid trial or paid period.
drop policy if exists shop_app_data_select_own on public.shop_app_data;
drop policy if exists shop_app_data_insert_own on public.shop_app_data;
drop policy if exists shop_app_data_update_own on public.shop_app_data;
create policy shop_app_data_select_own on public.shop_app_data
for select to authenticated using (
  auth.uid() = user_id and exists (
    select 1 from public.shop_profiles p where p.user_id = auth.uid()
      and p.status = 'active'
      and ((p.paid_until is not null and p.paid_until > now())
        or (p.paid_until is null and p.trial_ends_at > now()))
  )
);
create policy shop_app_data_insert_own on public.shop_app_data
for insert to authenticated with check (
  auth.uid() = user_id and exists (
    select 1 from public.shop_profiles p where p.user_id = auth.uid()
      and p.status = 'active'
      and ((p.paid_until is not null and p.paid_until > now())
        or (p.paid_until is null and p.trial_ends_at > now()))
  )
);
create policy shop_app_data_update_own on public.shop_app_data
for update to authenticated using (
  auth.uid() = user_id and exists (
    select 1 from public.shop_profiles p where p.user_id = auth.uid()
      and p.status = 'active'
      and ((p.paid_until is not null and p.paid_until > now())
        or (p.paid_until is null and p.trial_ends_at > now()))
  )
) with check (auth.uid() = user_id);

-- Admins can review dealer profiles/payments; only app_admins members are admins.
-- Existing admin policies from the main setup remain in force.
