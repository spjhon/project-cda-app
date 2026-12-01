-- 1. Eliminar la versión anterior de la función
DROP FUNCTION IF EXISTS public.fetch_admin_analitics_diary(
    UUID,
    public.service_type_enum
);

-- 2. Crear la función actualizada
CREATE OR REPLACE FUNCTION public.fetch_admin_analitics_diary(
    p_tenant_id UUID,
    p_servicio_tipo public.service_type_enum DEFAULT NULL
)
RETURNS TABLE (
    total_servicio_hoy INTEGER,
    total_rechazado_hoy INTEGER
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
    v_hoy_inicio TIMESTAMPTZ := (DATE_TRUNC('day', NOW() AT TIME ZONE 'America/Bogota') AT TIME ZONE 'America/Bogota');
    v_hoy_fin    TIMESTAMPTZ := v_hoy_inicio + INTERVAL '1 day';
BEGIN
    -- =========================================================
    -- PASO 1: VALIDAR EL TENANT SOLICITADO
    -- =========================================================

    IF p_tenant_id IS NULL THEN
        RAISE EXCEPTION
            'El tenant seleccionado es obligatorio.';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM public.service_users su
        INNER JOIN public.tenant_permissions tp
            ON tp.service_user_id = su.id
        WHERE su.auth_user_id = (SELECT auth.uid())
          AND su.is_active = true
          AND tp.tenant_id = p_tenant_id
    ) THEN
        RAISE EXCEPTION
            'Acceso denegado: el usuario no tiene permisos para este tenant.';
    END IF;

    -- =========================================================
    -- PASO 2: CALCULAR AMBOS TOTALES (SOLO FINALIZADAS DE HOY)
    -- =========================================================

    RETURN QUERY
    SELECT
        COUNT(*)::INTEGER AS total_servicio_hoy,

        COUNT(*) FILTER (
            WHERE eo.resultado_revision = 'rechazado'
        )::INTEGER AS total_rechazado_hoy

    FROM public.entry_orders eo
    WHERE eo.tenant_id = p_tenant_id
      AND eo.estado_orden = 'finalizada'::public.order_status_enum
      AND (
          p_servicio_tipo IS NULL
          OR eo.service_type = p_servicio_tipo
      )
      AND eo.deleted_at IS NULL
      AND (
          eo.es_reinspeccion = false
          OR eo.es_reinspeccion IS NULL
      )
      AND eo.fecha >= v_hoy_inicio
      AND eo.fecha < v_hoy_fin;

END;
$$;

-- =============================================================
-- 3. PERMISOS DE EJECUCIÓN
-- =============================================================

REVOKE ALL ON FUNCTION public.fetch_admin_analitics_diary(
    UUID,
    public.service_type_enum
) FROM PUBLIC;

GRANT EXECUTE ON FUNCTION public.fetch_admin_analitics_diary(
    UUID,
    public.service_type_enum
) TO authenticated;
