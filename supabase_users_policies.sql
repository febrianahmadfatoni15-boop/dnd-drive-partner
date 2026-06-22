alter table public.users enable row level security;
alter table public.users alter column role set default 'driver';
alter table public.users add column if not exists password text;
alter table public.users add column if not exists ktp_image_path text;
alter table public.users add column if not exists sim_image_path text;
alter table public.users add column if not exists stnk_image_path text;
alter table public.users add column if not exists npwp_number text;

drop policy if exists "Allow anon select users" on public.users;
drop policy if exists "Allow anon insert users" on public.users;
drop policy if exists "Allow anon update users" on public.users;
drop policy if exists "Allow anon delete users" on public.users;

create policy "Allow anon select users"
on public.users
for select
to anon
using (true);

create policy "Allow anon insert users"
on public.users
for insert
to anon
with check (true);

create policy "Allow anon update users"
on public.users
for update
to anon
using (true)
with check (true);

create policy "Allow anon delete users"
on public.users
for delete
to anon
using (true);
