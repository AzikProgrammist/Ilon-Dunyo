-- Ilon Dunyosi: Supabase sxemasi. SQL Editor'ga to'liq qo'yib "Run" bosing (qayta ishga tushirsa ham bo'ladi).
create table if not exists public.ilon_profiles(
  id uuid primary key references auth.users(id) on delete cascade,
  nick text not null default 'Oyinchi' check (char_length(nick) <= 14),
  cc text, lvl int default 1, best int default 0, wins int default 0,
  wk int default 0, wxp int default 0, pwk int default 0, pxp int default 0,
  code text not null unique default upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
  updated_at timestamptz default now()
);
create table if not exists public.ilon_hexes(
  idx int primary key, cc text not null, lvl int not null default 1 check (lvl between 1 and 3),
  b text default '', t bigint default 0, uid uuid, updated_at timestamptz default now()
);
create table if not exists public.ilon_contribs(
  key text primary key, hex int not null, uid uuid not null, cc text not null,
  n int not null default 0 check (n >= 0), e bigint default 0, updated_at timestamptz default now()
);
create table if not exists public.ilon_reports(
  id bigint generated always as identity primary key, uid uuid not null, kind text,
  msg text not null check (char_length(msg) <= 500), ua text, created_at timestamptz default now()
);
create index if not exists ilon_profiles_wk_wxp on public.ilon_profiles(wk, wxp desc);
create index if not exists ilon_contribs_uid on public.ilon_contribs(uid);

alter table public.ilon_profiles enable row level security;
alter table public.ilon_hexes enable row level security;
alter table public.ilon_contribs enable row level security;
alter table public.ilon_reports enable row level security;

drop policy if exists p_read on public.ilon_profiles;   create policy p_read on public.ilon_profiles for select to authenticated using (true);
drop policy if exists p_ins on public.ilon_profiles;    create policy p_ins on public.ilon_profiles for insert to authenticated with check (id = (select auth.uid()));
drop policy if exists p_upd on public.ilon_profiles;    create policy p_upd on public.ilon_profiles for update to authenticated using (id = (select auth.uid())) with check (id = (select auth.uid()));
drop policy if exists p_del on public.ilon_profiles;    create policy p_del on public.ilon_profiles for delete to authenticated using (id = (select auth.uid()));

drop policy if exists h_read on public.ilon_hexes;      create policy h_read on public.ilon_hexes for select to authenticated using (true);
drop policy if exists h_ins on public.ilon_hexes;       create policy h_ins on public.ilon_hexes for insert to authenticated with check (uid = (select auth.uid()));
drop policy if exists h_upd on public.ilon_hexes;       create policy h_upd on public.ilon_hexes for update to authenticated using (true) with check (uid = (select auth.uid()));

drop policy if exists c_read on public.ilon_contribs;   create policy c_read on public.ilon_contribs for select to authenticated using (true);
drop policy if exists c_ins on public.ilon_contribs;    create policy c_ins on public.ilon_contribs for insert to authenticated with check (uid = (select auth.uid()) and key = hex || '_' || uid);
drop policy if exists c_upd on public.ilon_contribs;    create policy c_upd on public.ilon_contribs for update to authenticated using (uid = (select auth.uid())) with check (uid = (select auth.uid()) and key = hex || '_' || uid);
drop policy if exists c_del on public.ilon_contribs;    create policy c_del on public.ilon_contribs for delete to authenticated using (uid = (select auth.uid()));

drop policy if exists r_ins on public.ilon_reports;     create policy r_ins on public.ilon_reports for insert to authenticated with check (uid = (select auth.uid()));

grant select, insert, update, delete on public.ilon_profiles, public.ilon_hexes, public.ilon_contribs to authenticated;
grant insert on public.ilon_reports to authenticated;

do $$ declare t text; begin
  foreach t in array array['ilon_hexes','ilon_contribs'] loop
    if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename=t) then
      execute format('alter publication supabase_realtime add table public.%I', t);
    end if;
  end loop;
end $$;
