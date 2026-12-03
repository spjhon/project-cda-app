-- ============================================================
-- MIGRACIÓN 1: Recrear mv_reportes_desglose_precio
-- ============================================================

-- 1. DROP (primero la vista dependiente, luego la vista materializada)
DROP VIEW IF EXISTS public.v_reportes_desglose_precio;
DROP MATERIALIZED VIEW IF EXISTS public.mv_reportes_desglose_precio;

-- 2. CREATE MATERIALIZED VIEW (histórico hasta ayer, hora Colombia)
CREATE MATERIALIZED VIEW public.mv_reportes_desglose_precio AS
SELECT
    (eo.created_at AT TIME ZONE 'America/Bogota')::date AS fecha,
    eo.tenant_id,
    eo.service_type,
    eo.vehiculo_tipo_snapshot,
    eo.vehiculo_tipo_servicio_snapshot,

    -- PRECIO BASE
    COALESCE(SUM(ps.base_price), 0)::numeric(12,2)             AS base_price,
    COALESCE(SUM(ps.base_price_iva_amount), 0)::numeric(12,2)  AS base_iva_amount,
    MAX(ps.base_price_iva_percentage)::numeric(5,2)            AS base_iva_percentage,

    -- SICOV
    COALESCE(SUM(fees.sicov_amount), 0)::numeric(12,2)         AS fee_sicov_amount,
    COALESCE(SUM(fees.sicov_iva), 0)::numeric(12,2)            AS fee_sicov_iva,
    MAX(fees.sicov_iva_percentage)::numeric(5,2)               AS fee_sicov_iva_percentage,

    -- ENTIDAD RECAUDADORA
    COALESCE(SUM(fees.entidad_amount), 0)::numeric(12,2)       AS fee_entidad_amount,
    COALESCE(SUM(fees.entidad_iva), 0)::numeric(12,2)          AS fee_entidad_iva,
    MAX(fees.entidad_iva_percentage)::numeric(5,2)             AS fee_entidad_iva_percentage,

    -- COMISIÓN RUNT
    COALESCE(SUM(fees.runt_amount), 0)::numeric(12,2)          AS fee_runt_amount,
    COALESCE(SUM(fees.runt_iva), 0)::numeric(12,2)             AS fee_runt_iva,
    MAX(fees.runt_iva_percentage)::numeric(5,2)                AS fee_runt_iva_percentage,

    -- ANSV
    COALESCE(SUM(fees.ansv_amount), 0)::numeric(12,2)          AS fee_ansv_amount,
    COALESCE(SUM(fees.ansv_iva), 0)::numeric(12,2)             AS fee_ansv_iva,
    MAX(fees.ansv_iva_percentage)::numeric(5,2)                AS fee_ansv_iva_percentage,

    -- TOTALES DE LA CABECERA
    COALESCE(SUM(ps.fees_subtotal), 0)::numeric(12,2)          AS fees_subtotal,
    COALESCE(SUM(ps.fees_iva_total), 0)::numeric(12,2)         AS fees_iva_total,
    COALESCE(SUM(ps.subtotal), 0)::numeric(12,2)               AS subtotal,
    COALESCE(SUM(ps.iva_total), 0)::numeric(12,2)              AS iva_total,
    COALESCE(SUM(ps.total), 0)::numeric(12,2)                  AS total,

    COUNT(DISTINCT eo.id)::integer                             AS num_ordenes

FROM public.entry_orders eo

LEFT JOIN public.entry_order_price_snapshot ps
    ON ps.entry_order_id = eo.id
   AND ps.tenant_id = eo.tenant_id

LEFT JOIN LATERAL (
    SELECT
        COALESCE(SUM(fs.fee_amount) FILTER (WHERE fs.fee_name = 'sicov'), 0)               AS sicov_amount,
        COALESCE(SUM(fs.iva_amount) FILTER (WHERE fs.fee_name = 'sicov'), 0)               AS sicov_iva,
        MAX(fs.iva_percentage)      FILTER (WHERE fs.fee_name = 'sicov')                   AS sicov_iva_percentage,

        COALESCE(SUM(fs.fee_amount) FILTER (WHERE fs.fee_name = 'entidad_recaudadora'), 0) AS entidad_amount,
        COALESCE(SUM(fs.iva_amount) FILTER (WHERE fs.fee_name = 'entidad_recaudadora'), 0) AS entidad_iva,
        MAX(fs.iva_percentage)      FILTER (WHERE fs.fee_name = 'entidad_recaudadora')     AS entidad_iva_percentage,

        COALESCE(SUM(fs.fee_amount) FILTER (WHERE fs.fee_name = 'comision_runt'), 0)       AS runt_amount,
        COALESCE(SUM(fs.iva_amount) FILTER (WHERE fs.fee_name = 'comision_runt'), 0)       AS runt_iva,
        MAX(fs.iva_percentage)      FILTER (WHERE fs.fee_name = 'comision_runt')           AS runt_iva_percentage,

        COALESCE(SUM(fs.fee_amount) FILTER (WHERE fs.fee_name = 'ansv'), 0)                AS ansv_amount,
        COALESCE(SUM(fs.iva_amount) FILTER (WHERE fs.fee_name = 'ansv'), 0)                AS ansv_iva,
        MAX(fs.iva_percentage)      FILTER (WHERE fs.fee_name = 'ansv')                    AS ansv_iva_percentage
    FROM public.entry_order_fee_snapshot fs
    WHERE fs.entry_order_price_snapshot_id = ps.id
      AND fs.tenant_id = ps.tenant_id
) fees ON TRUE

WHERE eo.deleted_at IS NULL
  AND eo.estado_orden = 'finalizada'::public.order_status_enum
  AND (eo.es_reinspeccion = false OR eo.es_reinspeccion IS NULL)
  AND (eo.created_at AT TIME ZONE 'America/Bogota')::date < (
        CURRENT_TIMESTAMP AT TIME ZONE 'America/Bogota'
      )::date

GROUP BY
    (eo.created_at AT TIME ZONE 'America/Bogota')::date,
    eo.tenant_id,
    eo.service_type,
    eo.vehiculo_tipo_snapshot,
    eo.vehiculo_tipo_servicio_snapshot;

-- 3. PERMISOS
REVOKE SELECT ON public.mv_reportes_desglose_precio
FROM public, anon, authenticated;

-- 4. ÍNDICES
CREATE UNIQUE INDEX IF NOT EXISTS idx_mv_reportes_desglose_precio_unique
ON public.mv_reportes_desglose_precio (
    fecha,
    tenant_id,
    service_type,
    vehiculo_tipo_snapshot,
    vehiculo_tipo_servicio_snapshot
);

CREATE INDEX IF NOT EXISTS idx_mv_desglose_tenant_fecha
ON public.mv_reportes_desglose_precio (tenant_id, fecha DESC);

-- 5. REFRESCAR MATERIALIZED VIEW
REFRESH MATERIALIZED VIEW public.mv_reportes_desglose_precio;