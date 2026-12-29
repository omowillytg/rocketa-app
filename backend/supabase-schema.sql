-- Rocketa backend schema (Supabase Postgres)
-- Run once in Supabase Dashboard > SQL Editor.
-- NEVER store passwords, PINs, BVN or NIN in these tables.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text unique not null,
  full_name text not null default '',
  username text unique,
  location text default 'Oye Ekiti',
  tier int not null default 2,
  is_admin boolean not null default false,
  created_at timestamptz not null default now(),
  last_seen_at timestamptz not null default now()
);
create table if not exists public.wallets (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  balance_ngn numeric(14,2) not null default 50000 check (balance_ngn >= 0),
  currency text not null default 'NGN',
  updated_at timestamptz not null default now()
);
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid references public.profiles(id),
  receiver_id uuid references public.profiles(id),
  kind text not null check (kind in ('welcome_bonus','send','request','add_money','bill','savings','ajo')),
  amount_ngn numeric(14,2) not null check (amount_ngn > 0),
  note text default '',
  status text not null default 'completed',
  created_at timestamptz not null default now()
);
create table if not exists public.activity_events (
  id uuid primary key default gen_random_uuid(),
  device_id text not null,
  user_id uuid references public.profiles(id),
  email text,
  event text not null,
  amount_ngn numeric(14,2),
  metadata jsonb not null default '{}'::jsonb,
  app_version text default '1.6',
  created_at timestamptz not null default now()
);
create index if not exists idx_activity_created on public.activity_events(created_at desc);
create index if not exists idx_activity_event on public.activity_events(event, created_at desc);
create index if not exists idx_txn_created on public.transactions(created_at desc);

alter table public.profiles enable row level security;
alter table public.wallets enable row level security;
alter table public.transactions enable row level security;
alter table public.activity_events enable row level security;

create or replace function public.is_admin() returns boolean language sql stable security definer set search_path=public as $$
  select coalesce((select is_admin from public.profiles where id = auth.uid()), false)
    or coalesce(auth.jwt() ->> 'email','') = 'REPLACE_WITH_OWNER_EMAIL';
$$;

drop policy if exists "own profile" on public.profiles;
create policy "own profile" on public.profiles for all using (id = auth.uid() or public.is_admin()) with check (id = auth.uid() or public.is_admin());
drop policy if exists "own wallet read" on public.wallets;
create policy "own wallet read" on public.wallets for select using (user_id = auth.uid() or public.is_admin());
drop policy if exists "own transactions read" on public.transactions;
create policy "own transactions read" on public.transactions for select using (sender_id = auth.uid() or receiver_id = auth.uid() or public.is_admin());
-- Anyone with anon key may INSERT activity (install/open before login); only admin reads it.
drop policy if exists "insert activity" on public.activity_events;
create policy "insert activity" on public.activity_events for insert with check (true);
drop policy if exists "admin read activity" on public.activity_events;
create policy "admin read activity" on public.activity_events for select using (public.is_admin());

-- Welcome bonus: profile + ₦50,000 wallet on signup
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin
  insert into public.profiles(id,email,full_name,username)
  values (new.id,new.email,coalesce(new.raw_user_meta_data->>'full_name',''),
          '@'||regexp_replace(lower(split_part(new.email,'@',1)),'[^a-z0-9]','','g'))
  on conflict (id) do nothing;
  insert into public.wallets(user_id,balance_ngn) values (new.id,50000) on conflict (user_id) do nothing;
  insert into public.transactions(receiver_id,kind,amount_ngn,note) values (new.id,'welcome_bonus',50000,'Rocketa welcome bonus');
  return new;
end $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute function public.handle_new_user();

-- Atomic user-to-user transfer (call via RPC: supabase.rpc('transfer', {...}))
create or replace function public.transfer(p_receiver_email text, p_amount numeric, p_note text default '')
returns uuid language plpgsql security definer set search_path=public as $$
declare v_sender uuid := auth.uid(); v_receiver uuid; v_bal numeric; v_id uuid;
begin
  if v_sender is null then raise exception 'Not signed in'; end if;
  if p_amount is null or p_amount <= 0 then raise exception 'Invalid amount'; end if;
  select id into v_receiver from public.profiles where lower(email)=lower(p_receiver_email);
  if v_receiver is null then raise exception 'Receiver not found on Rocketa'; end if;
  if v_receiver = v_sender then raise exception 'Cannot send to yourself'; end if;
  select balance_ngn into v_bal from public.wallets where user_id=v_sender for update;
  if v_bal is null or v_bal < p_amount then raise exception 'Insufficient balance'; end if;
  perform 1 from public.wallets where user_id=v_receiver for update;
  update public.wallets set balance_ngn=balance_ngn-p_amount, updated_at=now() where user_id=v_sender;
  update public.wallets set balance_ngn=balance_ngn+p_amount, updated_at=now() where user_id=v_receiver;
  insert into public.transactions(sender_id,receiver_id,kind,amount_ngn,note)
  values (v_sender,v_receiver,'send',p_amount,coalesce(p_note,'')) returning id into v_id;
  return v_id;
end $$;
revoke all on function public.transfer(text,numeric,text) from public;
grant execute on function public.transfer(text,numeric,text) to authenticated;

-- Update 2026-12-22: account numbers + directory + transfer by account (see supabase-update-auth.sql)
alter table public.profiles add column if not exists account_number text;
create unique index if not exists idx_profiles_account_number on public.profiles(account_number) where account_number is not null;
drop policy if exists "authenticated read profiles basic" on public.profiles;
create policy "authenticated read profiles basic" on public.profiles for select to authenticated using (true);
create or replace function public.transfer_by_account(p_account_number text, p_amount numeric, p_note text default '')
returns uuid language plpgsql security definer set search_path=public as $$
declare v_email text;
begin
  select email into v_email from public.profiles where account_number = p_account_number;
  if v_email is null then raise exception 'Account number not found on Rocketa'; end if;
  return public.transfer(v_email, p_amount, p_note);
end $$;
revoke all on function public.transfer_by_account(text,numeric,text) from public;
grant execute on function public.transfer_by_account(text,numeric,text) to authenticated;
