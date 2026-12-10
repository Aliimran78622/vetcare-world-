-- VetCare World: real group membership (run once in Supabase SQL Editor)
create table if not exists public.group_members (
  user_id uuid not null references auth.users(id) on delete cascade,
  group_slug text not null check (group_slug in ('general','dairy','cattle-breeders','buffalo','goat-sheep','poultry','vets','vet-students','traders')),
  created_at timestamptz not null default now(),
  primary key (user_id, group_slug)
);
alter table public.group_members enable row level security;
drop policy if exists group_members_public_read on public.group_members;
create policy group_members_public_read on public.group_members for select using (true);
drop policy if exists group_members_insert_own on public.group_members;
create policy group_members_insert_own on public.group_members for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists group_members_delete_own on public.group_members;
create policy group_members_delete_own on public.group_members for delete to authenticated using (auth.uid() = user_id);
grant select on public.group_members to anon;
grant select, insert, delete on public.group_members to authenticated;
