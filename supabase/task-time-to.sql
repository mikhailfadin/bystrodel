-- Интервал «с — до»: конец интервала у задачи (начало остаётся в time). Пусто = одно время, как раньше.
alter table public.tasks add column if not exists time_to text not null default '';
