alter table public.users add column if not exists ktp_image_path text;
alter table public.users add column if not exists sim_image_path text;
alter table public.users add column if not exists stnk_image_path text;
alter table public.users add column if not exists npwp_number text;
alter table public.users add column if not exists profile_image_data text;

notify pgrst, 'reload schema';
