-- MUSAFIR CAFE: QR table ordering + privacy-safe order tracking
-- Run once in the linked Supabase project's SQL Editor after the base schema.

alter table public.orders add column if not exists table_number text;
alter table public.orders add column if not exists updated_at timestamptz not null default now();

create or replace function public.set_musafir_order_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;

drop trigger if exists musafir_order_updated_at on public.orders;
create trigger musafir_order_updated_at before update on public.orders
for each row execute function public.set_musafir_order_updated_at();

create or replace function public.track_musafir_order(p_order_id uuid, p_mobile_last4 text)
returns table(order_id uuid, status text, table_number text, created_at timestamptz, updated_at timestamptz)
language sql security definer set search_path = public
as $$
  select o.id, o.status, o.table_number, o.created_at, o.updated_at
  from public.orders o
  where o.id = p_order_id
    and right(regexp_replace(o.customer_mobile, '[^0-9]', '', 'g'), 4) = p_mobile_last4
  limit 1;
$$;

revoke all on function public.track_musafir_order(uuid, text) from public;
grant execute on function public.track_musafir_order(uuid, text) to anon, authenticated;
