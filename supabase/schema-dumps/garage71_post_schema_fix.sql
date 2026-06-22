-- Run after restoring the Itamatay schema into Garage71 with a public schema reset.
-- The schema dump recreates objects, but Supabase API roles still need table grants.

grant usage on schema public to anon, authenticated, service_role;
grant select on all tables in schema public to anon, authenticated;
grant insert, update, delete on all tables in schema public to authenticated, service_role;
grant usage, select on all sequences in schema public to authenticated, service_role;

alter default privileges in schema public grant select on tables to anon, authenticated;
alter default privileges in schema public grant insert, update, delete on tables to authenticated, service_role;
alter default privileges in schema public grant usage, select on sequences to authenticated, service_role;

-- The site expects one global settings row. This is configuration, not copied data.
insert into public.app_settings (
  ai_description_monthly_limit,
  ai_description_usage_count,
  ai_description_last_reset,
  banner_interval,
  banner_duration,
  primary_color,
  secondary_color
)
select 30, 0, current_date, 6000, 40, '#1a2744', '#f1f3f7'
where not exists (select 1 from public.app_settings);
