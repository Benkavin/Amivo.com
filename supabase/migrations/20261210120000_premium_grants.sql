-- amivo: emails that get free lifetime Premium on the website (the owner and family).
-- The billing function reads it (service role) and gives a matching account a lifetime row.
-- Add someone: insert into public.premium_grants (email, note) values (lower('name@example.com'), 'family');
create table if not exists public.premium_grants (
  email text primary key,
  note text,
  created_at timestamptz not null default now()
);
alter table public.premium_grants enable row level security;
