create table if not exists public.auction_admin_state (
  id integer primary key check (id = 1),
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id)
);

alter table public.auction_admin_state enable row level security;

grant select, insert, update on public.auction_admin_state to authenticated;

drop policy if exists "Auction admins can read private state" on public.auction_admin_state;
create policy "Auction admins can read private state"
on public.auction_admin_state
for select
to authenticated
using ((select private.is_auction_admin()));

drop policy if exists "Auction admins can create private state" on public.auction_admin_state;
create policy "Auction admins can create private state"
on public.auction_admin_state
for insert
to authenticated
with check ((select private.is_auction_admin()));

drop policy if exists "Auction admins can update private state" on public.auction_admin_state;
create policy "Auction admins can update private state"
on public.auction_admin_state
for update
to authenticated
using ((select private.is_auction_admin()))
with check ((select private.is_auction_admin()));

create index if not exists auction_admin_state_updated_by_idx
on public.auction_admin_state(updated_by);
