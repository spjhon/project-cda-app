SELECT
  id,
  tenant_id,
  consecutivo,
  vehiculo_placa_snapshot,
  fecha,
  fecha_limite_reinspeccion AS fecha_limite_actual,
  fecha + interval '15 days' AS fecha_limite_nueva
FROM public.entry_orders
WHERE fecha_limite_reinspeccion IS NULL
  AND resultado_revision = 'rechazado'
  AND service_type = 'RTM'::public.service_type_enum
  AND COALESCE(es_reinspeccion, false) = false
  AND estado_orden = 'finalizada'::public.order_status_enum
  AND deleted_at IS NULL
ORDER BY fecha DESC;