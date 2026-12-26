BEGIN;

UPDATE public.entry_orders
SET
  fecha_limite_reinspeccion = fecha + interval '15 days'
  -- set_entry_orders_updated_at actualiza updated_at automáticamente en BEFORE UPDATE
WHERE fecha_limite_reinspeccion IS NULL
  AND resultado_revision = 'rechazado'
 
  AND COALESCE(es_reinspeccion, false) = false
  AND estado_orden = 'finalizada'::public.order_status_enum
  AND deleted_at IS NULL;

-- Revisa el conteo devuelto por UPDATE; si coincide, haz COMMIT; si no, ROLLBACK;
COMMIT;