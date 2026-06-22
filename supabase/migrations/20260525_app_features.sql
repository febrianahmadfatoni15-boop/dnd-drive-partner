create extension if not exists pgcrypto;

create table if not exists public.banks (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

insert into public.banks (code, name)
values
  ('BCA', 'Bank Central Asia'),
  ('BRI', 'Bank Rakyat Indonesia'),
  ('BNI', 'Bank Negara Indonesia'),
  ('MANDIRI', 'Bank Mandiri'),
  ('CIMB', 'CIMB Niaga'),
  ('BTN', 'Bank Tabungan Negara'),
  ('BSI', 'Bank Syariah Indonesia'),
  ('PERMATA', 'Permata Bank'),
  ('DANAMON', 'Bank Danamon'),
  ('OCBC', 'OCBC')
on conflict (code) do update set
  name = excluded.name,
  is_active = true;

create table if not exists public.withdrawal_requests (
  id uuid primary key default gen_random_uuid(),
  user_id text,
  bank_code text not null references public.banks(code),
  account_number text not null,
  account_name text not null,
  amount numeric(14, 2) not null check (amount > 0),
  status text not null default 'submitted'
    check (status in ('submitted', 'processing', 'approved', 'rejected', 'paid')),
  admin_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.feedback_messages (
  id uuid primary key default gen_random_uuid(),
  user_id text,
  message text not null,
  status text not null default 'sent'
    check (status in ('sent', 'reviewed', 'resolved')),
  created_at timestamptz not null default now()
);

create table if not exists public.order_history (
  id uuid primary key default gen_random_uuid(),
  user_id text,
  merchant text not null,
  route text not null,
  destination text,
  radius_km numeric(5, 2),
  active_time text,
  earning numeric(14, 2) not null default 0,
  status text not null default 'completed'
    check (status in ('accepted', 'completed', 'cancelled')),
  created_at timestamptz not null default now()
);

create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id text,
  title text not null,
  message text not null,
  is_read boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.referral_invites (
  id uuid primary key default gen_random_uuid(),
  inviter_user_id text,
  referral_code text not null,
  invited_contact text,
  status text not null default 'shared'
    check (status in ('shared', 'registered', 'rewarded')),
  created_at timestamptz not null default now()
);

create table if not exists public.app_preferences (
  user_id text not null default 'device',
  key text not null,
  value jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_withdrawal_requests_updated_at
  on public.withdrawal_requests;

create trigger set_withdrawal_requests_updated_at
before update on public.withdrawal_requests
for each row
execute function public.set_updated_at();

create index if not exists withdrawal_requests_user_id_idx
  on public.withdrawal_requests (user_id);

create index if not exists feedback_messages_user_id_idx
  on public.feedback_messages (user_id);

create index if not exists order_history_user_id_idx
  on public.order_history (user_id);

create index if not exists notifications_user_id_idx
  on public.notifications (user_id);

create index if not exists referral_invites_inviter_user_id_idx
  on public.referral_invites (inviter_user_id);

-- For this student/demo app, RLS is intentionally disabled so the current
-- anon Supabase client can read and write these tables, matching the existing
-- custom users table pattern. For production, enable RLS and add policies.
alter table public.banks disable row level security;
alter table public.withdrawal_requests disable row level security;
alter table public.feedback_messages disable row level security;
alter table public.order_history disable row level security;
alter table public.notifications disable row level security;
alter table public.referral_invites disable row level security;
alter table public.app_preferences disable row level security;
