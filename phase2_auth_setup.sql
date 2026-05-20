-- Phase 2: Login / Role / Branch Access
-- Run this in Supabase SQL Editor if not already done.

create table if not exists public.branches (
  id bigserial primary key,
  branch_name text not null,
  branch_code text unique,
  created_at timestamptz default now()
);

insert into public.branches (id, branch_name, branch_code) values
(1,'Jimmy Hair Studio','JIMMY'),
(2,'Glam Studio Hair Salon','GLAM'),
(3,'Ladda','LADDA')
on conflict (id) do update set branch_name = excluded.branch_name, branch_code = excluded.branch_code;

create table if not exists public.employees (
  id bigserial primary key,
  full_name text not null,
  username text unique not null,
  password text not null,
  role text default 'staff',
  branch_id bigint references public.branches(id),
  active boolean default true,
  created_at timestamptz default now()
);

insert into public.employees (full_name, username, password, role, branch_id) values
('Owner','admin','1234','owner',1),
('Jimmy Manager','jimmy','1234','manager',1),
('Glam Staff','glam','1234','staff',2),
('Ladda Staff','ladda','1234','staff',3)
on conflict (username) do update set
full_name = excluded.full_name,
password = excluded.password,
role = excluded.role,
branch_id = excluded.branch_id,
active = true;

alter table public.branches enable row level security;
alter table public.employees enable row level security;

drop policy if exists "public can read branches" on public.branches;
drop policy if exists "public can read employees for login" on public.employees;

create policy "public can read branches" on public.branches
for select using (true);

-- MVP policy: allows the browser login page to check username/password.
-- For production, replace this with Supabase Auth + hashed passwords.
create policy "public can read employees for login" on public.employees
for select using (active = true);

grant usage on schema public to anon, authenticated;
grant select on public.branches to anon, authenticated;
grant select on public.employees to anon, authenticated;
