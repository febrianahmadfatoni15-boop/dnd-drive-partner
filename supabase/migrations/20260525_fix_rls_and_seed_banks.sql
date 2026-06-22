alter table public.banks disable row level security;
alter table public.withdrawal_requests disable row level security;
alter table public.feedback_messages disable row level security;
alter table public.order_history disable row level security;
alter table public.notifications disable row level security;
alter table public.referral_invites disable row level security;
alter table public.app_preferences disable row level security;

insert into public.banks (code, name, is_active)
values
  ('BCA', 'Bank Central Asia', true),
  ('BRI', 'Bank Rakyat Indonesia', true),
  ('BNI', 'Bank Negara Indonesia', true),
  ('MANDIRI', 'Bank Mandiri', true),
  ('CIMB', 'CIMB Niaga', true),
  ('BTN', 'Bank Tabungan Negara', true),
  ('BSI', 'Bank Syariah Indonesia', true),
  ('PERMATA', 'Permata Bank', true),
  ('DANAMON', 'Bank Danamon', true),
  ('OCBC', 'OCBC', true)
on conflict (code) do update set
  name = excluded.name,
  is_active = excluded.is_active;
