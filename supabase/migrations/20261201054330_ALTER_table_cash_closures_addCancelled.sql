alter table public.cash_closures
drop constraint cash_closures_tenant_date_service_unique;

create unique index cash_closures_active_unique_idx
on public.cash_closures (tenant_id, closure_date, service_type)
where (status <> 'cancelled');
