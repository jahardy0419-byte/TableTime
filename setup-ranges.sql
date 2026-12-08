-- Allows table numbers up to 999 (run once in Supabase > SQL Editor > Run)
alter table public.requests drop constraint if exists requests_table_no_check;
alter table public.requests add constraint requests_table_no_check check (table_no between 1 and 999);
alter table public.host_events drop constraint if exists host_events_table_no_check;
alter table public.host_events add constraint host_events_table_no_check check (table_no between 1 and 999);
