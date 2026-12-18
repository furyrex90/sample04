-- Run once in Supabase > SQL Editor
create table if not exists public.messages (
  id bigint generated always as identity primary key,
  guest_name text not null check (char_length(btrim(guest_name)) between 1 and 80),
  message text not null check (char_length(btrim(message)) between 1 and 600),
  created_at timestamptz not null default now()
);
alter table public.messages enable row level security;

-- Guests: insert only (no select/update/delete)
drop policy if exists "guests can submit" on public.messages;
create policy "guests can submit" on public.messages for insert to anon, authenticated with check (true);

-- Admin only: read + delete (matched on verified login email)
drop policy if exists "admin can read" on public.messages;
create policy "admin can read" on public.messages for select to authenticated
  using ((auth.jwt() ->> 'email') = 'furyrex90@gmail.com');
drop policy if exists "admin can delete" on public.messages;
create policy "admin can delete" on public.messages for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'furyrex90@gmail.com');

revoke all on public.messages from anon, authenticated;
grant insert on public.messages to anon, authenticated;
grant select, delete on public.messages to authenticated;

-- Keepalive: harmless function the scheduled check can call
create or replace function public.ping() returns text language sql security definer as $$ select 'ok ' || now()::text $$;
grant execute on function public.ping() to anon;
