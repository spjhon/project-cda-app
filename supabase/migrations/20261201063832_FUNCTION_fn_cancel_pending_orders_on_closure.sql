create or replace function public.fn_cancel_pending_orders_on_closure()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_start_utc timestamptz;
  v_end_utc   timestamptz;
begin
  -- Solo actuar cuando el cierre entra en estado 'confirmed'
  if new.status = 'confirmed' then
    -- Límites exactos del día en hora Colombia (America/Bogota = UTC-5)
    v_start_utc := (new.closure_date::timestamp at time zone 'America/Bogota');
    v_end_utc   := ((new.closure_date + interval '1 day')::timestamp at time zone 'America/Bogota');

    update public.entry_orders
    set
      estado_orden = 'anulada'::public.order_status_enum,
      observaciones = coalesce(observaciones || E'\n', '') ||
        '[Sistema]: Anulada automáticamente al confirmar el cierre de caja del ' || new.closure_date::text || '.'
    where tenant_id = new.tenant_id
      and service_type = new.service_type
      and deleted_at is null
      and fecha >= v_start_utc
      and fecha < v_end_utc
      and estado_orden in ('abierta'::public.order_status_enum, 'en_prueba'::public.order_status_enum);
  end if;

  return new;
end;
$$;

drop trigger if exists trg_cancel_pending_orders_on_closure on public.cash_closures;

create trigger trg_cancel_pending_orders_on_closure
after insert on public.cash_closures
for each row
execute function public.fn_cancel_pending_orders_on_closure();
