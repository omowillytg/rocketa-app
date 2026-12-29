-- Rocketa update: run once in Supabase SQL Editor (project rocketa)
alter table public.profiles add column if not exists account_number text;
create unique index if not exists idx_profiles_account_number on public.profiles(account_number) where account_number is not null;
-- Signed-in users may look up basic directory info to find recipients.
-- NOTE: this exposes name/username/email/account_number to other signed-in users (needed for sending).
drop policy if exists "authenticated read profiles basic" on public.profiles;
create policy "authenticated read profiles basic" on public.profiles for select to authenticated using (true);
-- Transfer by Rocketa account number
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
