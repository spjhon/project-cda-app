-- Habilitar Realtime para las tablas de órdenes y créditos
ALTER PUBLICATION supabase_realtime ADD TABLE public.entry_orders;
ALTER PUBLICATION supabase_realtime ADD TABLE public.tenant_credits;
alter publication supabase_realtime add table public.order_template;
alter publication supabase_realtime add table public.service_requirements;
alter publication supabase_realtime add table public.entry_order_payments;