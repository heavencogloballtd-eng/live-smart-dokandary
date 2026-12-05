-- Run once AFTER creating the Admin account in the app.
-- Admin mobile: 01349459394
insert into public.app_admins (user_id, display_name)
select id, 'Live Smart Dokandary Admin'
from auth.users
where email = 'bd01349459394@phone-login.lsd.invalid'
on conflict (user_id) do nothing;

select a.user_id, a.display_name, u.email, a.created_at
from public.app_admins a join auth.users u on u.id=a.user_id
where u.email = 'bd01349459394@phone-login.lsd.invalid';
