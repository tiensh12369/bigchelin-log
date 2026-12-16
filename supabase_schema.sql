-- 빅슐랭.log (Bigchelin.log) Supabase 테이블 및 권한 설정 SQL
-- Supabase Dashboard -> SQL Editor 에 그대로 붙여넣고 Run 하세요.

create table if not exists public.places (
  id text primary key,
  name text not null,
  category text not null default 'fav',
  cuisine text default '',
  menus text default '',
  closed_days text default '',
  lat double precision not null,
  lng double precision not null,
  memo text default '',
  likes integer not null default 0,
  dislikes integer not null default 0,
  balance integer,
  balance_updated_at timestamptz,
  balance_updated_by text,
  author text default '익명',
  created_at timestamptz not null default now()
);

create table if not exists public.comments (
  id bigint generated always as identity primary key,
  place_id text not null,
  author text not null default '익명',
  body text not null,
  created_at timestamptz not null default now()
);

-- RLS 활성화 및 연구실 참여용 읽기/쓰기 정책
alter table public.places enable row level security;
alter table public.comments enable row level security;

create policy "places_select" on public.places for select using (true);
create policy "places_insert" on public.places for insert with check (true);
create policy "places_update_likes" on public.places for update using (true) with check (true);
create policy "places_delete" on public.places for delete using (true);

create policy "comments_select" on public.comments for select using (true);
create policy "comments_insert" on public.comments for insert with check (true);
create policy "comments_delete" on public.comments for delete using (true);

create table if not exists public.balance_logs (
  id bigint generated always as identity primary key,
  place_id text not null,
  log_date date not null default current_date,
  amount integer not null,
  delta integer not null default 0,
  kind text not null default 'spend',
  author text not null default '익명',
  created_at timestamptz not null default now()
);

alter table public.balance_logs enable row level security;
create policy "balance_logs_select" on public.balance_logs for select using (true);
create policy "balance_logs_insert" on public.balance_logs for insert with check (true);
create policy "balance_logs_update" on public.balance_logs for update using (true) with check (true);
create policy "balance_logs_delete" on public.balance_logs for delete using (true);

create table if not exists public.daily_polls (
  id bigint generated always as identity primary key,
  poll_date date not null default current_date,
  place_id text,
  place_name text not null,
  author text not null default '익명',
  voters jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.recent_visits (
  id bigint generated always as identity primary key,
  visit_date date not null default current_date,
  place_id text not null,
  place_name text not null,
  author text not null default '익명',
  created_at timestamptz not null default now()
);

alter table public.daily_polls enable row level security;
alter table public.recent_visits enable row level security;

create policy "daily_polls_select" on public.daily_polls for select using (true);
create policy "daily_polls_insert" on public.daily_polls for insert with check (true);
create policy "daily_polls_update" on public.daily_polls for update using (true) with check (true);
create policy "daily_polls_delete" on public.daily_polls for delete using (true);

create policy "recent_visits_select" on public.recent_visits for select using (true);
create policy "recent_visits_insert" on public.recent_visits for insert with check (true);
create policy "recent_visits_delete" on public.recent_visits for delete using (true);
