create table if not exists public.stock_counts (
  id text primary key,
  branch text not null,
  branch_name text not null default '',
  date date not null,
  counter text not null default '',
  items jsonb not null default '{}'::jsonb,
  prices jsonb not null default '{}'::jsonb,
  counted integer not null default 0,
  total integer not null default 0,
  updated_at timestamptz not null default now(),
  unique (branch, date)
);

create table if not exists public.stock_settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb
);

alter table public.stock_counts enable row level security;
alter table public.stock_settings enable row level security;

create policy "stock_counts_select" on public.stock_counts for select to anon using (true);
create policy "stock_counts_insert" on public.stock_counts for insert to anon with check (true);
create policy "stock_counts_update" on public.stock_counts for update to anon using (true) with check (true);
create policy "stock_counts_delete" on public.stock_counts for delete to anon using (true);

create policy "stock_settings_select" on public.stock_settings for select to anon using (true);
create policy "stock_settings_insert" on public.stock_settings for insert to anon with check (true);
create policy "stock_settings_update" on public.stock_settings for update to anon using (true) with check (true);
