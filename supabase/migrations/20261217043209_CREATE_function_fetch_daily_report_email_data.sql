
CREATE OR REPLACE FUNCTION public.fetch_daily_report_email_data()
RETURNS jsonb
LANGUAGE sql
SECURITY DEFINER
SET search_path = ''
AS $function$

WITH
-- ============================================================
-- 1. FECHA ACTUAL EN HORA COLOMBIA
-- ============================================================

today AS (
    SELECT (
        CURRENT_TIMESTAMP AT TIME ZONE 'America/Bogota'
    )::date AS report_date
),

-- ============================================================
-- 2. INFORMACIÓN DEL DÍA
-- ============================================================

daily_rows AS (
    SELECT v.*
    FROM public.v_reportes_desglose_precio v
    CROSS JOIN today t
    WHERE v.fecha = t.report_date
),

-- ============================================================
-- 3. TIPOLOGÍAS
-- ============================================================

service_typologies AS (
    SELECT
        tenant_id,
        service_type,
        vehiculo_tipo_snapshot,
        vehiculo_tipo_servicio_snapshot,
        SUM(num_ordenes)::integer AS total_orders

    FROM daily_rows

    GROUP BY
        tenant_id,
        service_type,
        vehiculo_tipo_snapshot,
        vehiculo_tipo_servicio_snapshot
),

-- ============================================================
-- 4. ECONOMÍA POR SERVICIO
-- ============================================================

service_economics AS (
    SELECT
        tenant_id,
        service_type,

        SUM(num_ordenes)::integer AS total_orders,

        SUM(base_price) AS base,
        SUM(base_iva_amount) AS iva_base,

        SUM(fee_sicov_amount + fee_sicov_iva) AS sicov,
        SUM(fee_entidad_amount + fee_entidad_iva) AS entidad,
        SUM(fee_runt_amount + fee_runt_iva) AS runt,
        SUM(fee_ansv_amount + fee_ansv_iva) AS ansv,

        SUM(total) AS total

    FROM daily_rows

    GROUP BY
        tenant_id,
        service_type
),

-- ============================================================
-- 5. DESTINATARIOS
-- ============================================================

tenant_recipients AS (
    SELECT
        tp.tenant_id,

        ARRAY_AGG(
            DISTINCT LOWER(BTRIM(au.email))
            ORDER BY LOWER(BTRIM(au.email))
        ) FILTER (
            WHERE au.email IS NOT NULL
              AND BTRIM(au.email) <> ''
        ) AS emails

    FROM public.tenant_permissions tp

    INNER JOIN public.service_users su
        ON su.id = tp.service_user_id

    INNER JOIN auth.users au
        ON au.id = su.auth_user_id

    WHERE tp.role = 'gerente'
      AND su.is_active = TRUE

    GROUP BY tp.tenant_id
)

-- ============================================================
-- 6. JSON FINAL
-- ============================================================

SELECT jsonb_build_object(
    'success', TRUE,

    'report_date', (
        SELECT report_date::text
        FROM today
    ),

    'total', COUNT(t.id),

    'tenants', COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'tenant_id', t.id,
                'name', t.name,
                'domain', t.domain,

                'emails', COALESCE(
                    to_jsonb(tr.emails),
                    '[]'::jsonb
                ),

                'services', COALESCE(
                    (
                        SELECT jsonb_agg(
                            jsonb_build_object(
                                'service_type', se.service_type,
                                'total_orders', se.total_orders,

                                'typologies', COALESCE(
                                    (
                                        SELECT jsonb_agg(
                                            jsonb_build_object(
                                                'vehicle_type',
                                                    st.vehiculo_tipo_snapshot,

                                                'vehicle_service_type',
                                                    st.vehiculo_tipo_servicio_snapshot,

                                                'orders',
                                                    st.total_orders
                                            )
                                            ORDER BY
                                                st.vehiculo_tipo_snapshot::text,
                                                st.vehiculo_tipo_servicio_snapshot::text
                                        )
                                        FROM service_typologies st
                                        WHERE st.tenant_id = se.tenant_id
                                          AND st.service_type = se.service_type
                                    ),
                                    '[]'::jsonb
                                ),

                                'economics', jsonb_build_object(
                                    'base', se.base,
                                    'iva_base', se.iva_base,
                                    'sicov', se.sicov,
                                    'entidad', se.entidad,
                                    'runt', se.runt,
                                    'ansv', se.ansv,
                                    'total', se.total
                                )
                            )
                            ORDER BY se.service_type::text
                        )
                        FROM service_economics se
                        WHERE se.tenant_id = t.id
                    ),
                    '[]'::jsonb
                )
            )
            ORDER BY t.created_at ASC
        ),
        '[]'::jsonb
    )
)

FROM public.tenants t

LEFT JOIN tenant_recipients tr
    ON tr.tenant_id = t.id;

$function$;


-- ============================================================
-- 7. PERMISOS
-- ============================================================

REVOKE ALL ON FUNCTION public.fetch_daily_report_email_data()
FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.fetch_daily_report_email_data()
TO service_role;
