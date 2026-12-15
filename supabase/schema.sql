create table if not exists public.platform_admins(user_id uuid primary key references auth.users(id) on delete cascade,created_at timestamptz default now());
alter table public.platform_admins enable row level security;
create policy "Owner reads own role" on public.platform_admins for select to authenticated using(user_id=auth.uid());
create table if not exists public.courses(id text primary key check(id in('oso','do','tipo')),title text not null,description text not null default '',is_published boolean not null default true);
alter table public.courses enable row level security;
create policy "Public reads published courses" on public.courses for select to anon,authenticated using(is_published=true);
create policy "Owner manages courses" on public.courses for all to authenticated using(exists(select 1 from public.platform_admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.platform_admins a where a.user_id=auth.uid()));
insert into public.courses(id,title,description) values('oso','Курс ОСО','Общее среднее образование'),('do','Курс ДО','Дошкольное образование'),('tipo','Курс ТИПО','Техническое и профессиональное образование') on conflict do nothing;
-- Create the owner in Supabase Authentication -> Users, then insert their UUID:
-- insert into public.platform_admins(user_id) values('USER-UUID');