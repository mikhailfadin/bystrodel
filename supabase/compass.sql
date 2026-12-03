-- Компас: цели, сферы, хотелки, оценки колеса баланса.
-- Одна таблица: строка = сфера / цель / хотелка / оценка месяца, данные в jsonb.
-- Запускать один раз в SQL Editor проекта.

create table if not exists public.compass_items (
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id          text not null,                       -- "s:biz", "g:<id>", "w:<id>", "c:2027-01", "m:meta"
  kind        text not null,                       -- sphere / goal / wish / score / meta
  data        jsonb not null default '{}'::jsonb,
  deleted     boolean not null default false,
  updated_at  timestamptz not null default now(),
  primary key (user_id, id)
);

create index if not exists compass_items_upd on public.compass_items (user_id, updated_at);

alter table public.compass_items enable row level security;

drop policy if exists "compass_items: читать своё" on public.compass_items;
drop policy if exists "compass_items: добавлять своё" on public.compass_items;
drop policy if exists "compass_items: менять своё" on public.compass_items;
create policy "compass_items: читать своё" on public.compass_items for select using (user_id = auth.uid());
create policy "compass_items: добавлять своё" on public.compass_items for insert with check (user_id = auth.uid());
create policy "compass_items: менять своё" on public.compass_items for update using (user_id = auth.uid()) with check (user_id = auth.uid());

alter publication supabase_realtime add table public.compass_items;
