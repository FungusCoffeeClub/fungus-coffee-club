-- Run in Supabase SQL Editor. Replace YOUR_ADMIN_EMAIL below with your real email.
-- Enable Auth > Providers > Anonymous sign-ins.
-- Create your own admin user under Authentication > Users (email/password).
create table if not exists public.cafe_settings (
 id integer primary key default 1 check(id=1),
 open boolean not null default true,
 disabled jsonb not null default '[]'::jsonb
);
insert into public.cafe_settings(id) values (1) on conflict (id) do nothing;
create table if not exists public.coffee_orders (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid not null references auth.users(id),
 customer_name text not null check(char_length(customer_name) between 1 and 35),
 items jsonb not null check(jsonb_typeof(items)='array' and jsonb_array_length(items) between 1 and 30),
 status text not null default 'new' check(status in ('new','accepted','making','ready','rejected')),
 reason text not null default '',
 created_at timestamptz not null default now()
);
create index if not exists coffee_orders_customer_idx on public.coffee_orders(customer_id,created_at desc);
create index if not exists coffee_orders_created_idx on public.coffee_orders(created_at desc);
alter table public.cafe_settings enable row level security;
alter table public.coffee_orders enable row level security;
create or replace function public.is_fungus_admin() returns boolean language sql stable security definer set search_path = '' as $$
 select lower((select auth.jwt() ->> 'email')) = lower('YOUR_ADMIN_EMAIL');
$$;
revoke all on function public.is_fungus_admin() from public;
grant execute on function public.is_fungus_admin() to authenticated;
drop policy if exists settings_read on public.cafe_settings;
create policy settings_read on public.cafe_settings for select to authenticated using (true);
drop policy if exists settings_admin_update on public.cafe_settings;
create policy settings_admin_update on public.cafe_settings for update to authenticated using (public.is_fungus_admin()) with check(public.is_fungus_admin());
drop policy if exists orders_read on public.coffee_orders;
create policy orders_read on public.coffee_orders for select to authenticated using (customer_id=(select auth.uid()) or public.is_fungus_admin());
drop policy if exists orders_insert on public.coffee_orders;
create policy orders_insert on public.coffee_orders for insert to authenticated with check (
 customer_id=(select auth.uid()) and status='new' and reason='' and
 exists(select 1 from public.cafe_settings where id=1 and open=true)
);
drop policy if exists orders_admin_update on public.coffee_orders;
create policy orders_admin_update on public.coffee_orders for update to authenticated using (public.is_fungus_admin()) with check(public.is_fungus_admin());
revoke all on public.cafe_settings,public.coffee_orders from anon;
grant select on public.cafe_settings to authenticated;
grant update(open,disabled) on public.cafe_settings to authenticated;
grant select,insert on public.coffee_orders to authenticated;
grant update(status,reason) on public.coffee_orders to authenticated;
