revoke all on table public.auction_admin_state from anon;
revoke delete, truncate, references, trigger on table public.auction_admin_state from authenticated;
grant select, insert, update on table public.auction_admin_state to authenticated;

revoke insert, update, delete, truncate, references, trigger on table public.auction_state from anon;
revoke delete, truncate, references, trigger on table public.auction_state from authenticated;
grant select on table public.auction_state to anon;
grant select, insert, update on table public.auction_state to authenticated;

drop index if exists public.auction_admin_state_updated_by_idx;
create index if not exists auction_state_updated_by_idx
on public.auction_state(updated_by);
