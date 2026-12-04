DROP FUNCTION IF EXISTS public.get_entry_orders_for_export(UUID, TIMESTAMPTZ, TIMESTAMPTZ);

CREATE OR REPLACE FUNCTION public.get_entry_orders_for_export(
  p_tenant_id UUID,
  p_start_date TIMESTAMPTZ,
  p_end_date TIMESTAMPTZ
)
RETURNS TABLE (
  id UUID,
  consecutivo INT,
  fecha TIMESTAMPTZ,

  -- Vehículo
  placa VARCHAR,
  marca VARCHAR,
  linea VARCHAR,
  modelo INT,
  cilindraje INT,

  -- Propietario
  propietario_nombre TEXT,
  propietario_documento VARCHAR,
  propietario_tipo_documento TEXT,
  propietario_telefono VARCHAR,
  propietario_email TEXT,
  propietario_direccion TEXT,

  -- Cliente
  cliente_nombre TEXT,
  cliente_documento VARCHAR,
  cliente_tipo_documento TEXT,
  cliente_telefono VARCHAR,
  cliente_email TEXT,
  cliente_direccion TEXT,

  -- Operativos
  es_reinspeccion BOOLEAN,
  kilometraje VARCHAR,
  soat_vencimiento_snapshot DATE,
  service_type public.service_type_enum,
  vehiculo_tipo_snapshot public.vehicle_type_enum,
  vehiculo_tipo_servicio_snapshot public.vehicle_service_type_enum,
  estado_orden public.order_status_enum,

  -- Información de oficina / pago
  oficina_pin VARCHAR,
  oficina_consecutivo_factura VARCHAR,
  rate_price_snapshot NUMERIC(12, 2),
  se_compro_soat BOOLEAN,
  resultado_revision TEXT,
    oficina_comentario TEXT,
    metodos_pago TEXT[],

  -- ISO 17020 / Cierre
  consecutivo_fur VARCHAR,
  consecutivo_rtm VARCHAR
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_tenant_id UUID;
BEGIN

  -- ============================================================
  -- Obtener el tenant del usuario autenticado
  -- ============================================================

  IF p_tenant_id IS NULL THEN
    RAISE EXCEPTION
      'El tenant seleccionado es obligatorio.';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM public.tenant_permissions tp
    JOIN public.service_users su
      ON su.id = tp.service_user_id
    WHERE su.auth_user_id = (SELECT auth.uid())
      AND su.is_active = true
      AND tp.tenant_id = p_tenant_id
  ) THEN
    RAISE EXCEPTION
      'Acceso denegado: el usuario no tiene permisos para este tenant.';
  END IF;

  v_tenant_id := p_tenant_id;

  -- ============================================================
  -- Obtener órdenes del tenant dentro del rango solicitado
  -- ============================================================

  RETURN QUERY
  SELECT
    eo.id,
    eo.consecutivo,
    eo.fecha,

    -- Vehículo
    eo.vehiculo_placa_snapshot AS placa,
    eo.vehiculo_marca_snapshot AS marca,
    eo.vehiculo_linea_snapshot AS linea,
    eo.vehiculo_modelo_snapshot AS modelo,
    eo.vehiculo_cilindrada_snapshot AS cilindraje,

    -- Propietario
    eo.propietario_nombre_snapshot AS propietario_nombre,
    eo.propietario_numero_documento_snapshot AS propietario_documento,
    eo.propietario_tipo_documento_snapshot AS propietario_tipo_documento,
    eo.propietario_telefono_snapshot AS propietario_telefono,
    eo.propietario_email_snapshot AS propietario_email,
    eo.propietario_direccion_snapshot AS propietario_direccion,

    -- Cliente
    eo.cliente_nombre_snapshot AS cliente_nombre,
    eo.cliente_numero_documento_snapshot AS cliente_documento,
    eo.cliente_tipo_documento_snapshot AS cliente_tipo_documento,
    eo.cliente_telefono_snapshot AS cliente_telefono,
    eo.cliente_email_snapshot AS cliente_email,
    eo.cliente_direccion_snapshot AS cliente_direccion,

    -- Operativos
    eo.es_reinspeccion,
    eo.kilometraje,
    eo.soat_vencimiento_snapshot,
    eo.service_type,
    eo.vehiculo_tipo_snapshot,
    eo.vehiculo_tipo_servicio_snapshot,
    eo.estado_orden,

    -- Información de oficina / pago
    eo.oficina_pin,
    eo.oficina_consecutivo_factura,
    eo.rate_price_snapshot,
    eo.se_compro_soat,
    eo.resultado_revision,
     eo.oficina_comentario,

      -- Métodos de pago asociados a la orden
    COALESCE(
      (
        SELECT ARRAY_AGG(DISTINCT eop.payment_method::TEXT ORDER BY eop.payment_method::TEXT)
        FROM public.entry_order_payments eop
        WHERE eop.entry_order_id = eo.id
          AND eop.tenant_id = eo.tenant_id
      ),
      ARRAY[]::TEXT[]
    ) AS metodos_pago,

    -- ISO 17020 / Cierre
    eo.consecutivo_fur,
    eo.consecutivo_rtm

  FROM public.entry_orders eo

  WHERE eo.tenant_id = v_tenant_id
    AND eo.fecha >= p_start_date
    AND eo.fecha <= p_end_date
    AND eo.deleted_at IS NULL

  ORDER BY
    -- 1. Fecha ascendente (criterio principal)
    eo.fecha ASC,
    -- 2. Grupo: 0 = RTM solo, 1 = reinspección, 2 = preventiva (PR), 3 = otros
    CASE
      WHEN eo.consecutivo_fur ~ '^[0-9]+$' THEN 0
      WHEN eo.consecutivo_fur ~ '^[0-9]+-[0-9]+$' THEN 1
      WHEN eo.consecutivo_fur ~ '^PR[0-9]+$' THEN 2
      ELSE 3
    END ASC,
    -- 3. Número base dentro del grupo
    CASE
      WHEN eo.consecutivo_fur ~ '^[0-9]+$' THEN eo.consecutivo_fur::BIGINT
      WHEN eo.consecutivo_fur ~ '^[0-9]+-[0-9]+$' THEN SPLIT_PART(eo.consecutivo_fur, '-', 1)::BIGINT
      WHEN eo.consecutivo_fur ~ '^PR[0-9]+$' THEN SUBSTRING(eo.consecutivo_fur FROM 3)::BIGINT
      ELSE NULL
    END ASC NULLS LAST;

END;
$$;

REVOKE EXECUTE ON FUNCTION public.get_entry_orders_for_export(UUID, TIMESTAMPTZ, TIMESTAMPTZ) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_entry_orders_for_export(UUID, TIMESTAMPTZ, TIMESTAMPTZ) TO authenticated;
GRANT EXECUTE ON FUNCTION public.get_entry_orders_for_export(UUID, TIMESTAMPTZ, TIMESTAMPTZ) TO service_role;