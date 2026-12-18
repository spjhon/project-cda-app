DROP FUNCTION IF EXISTS public.fetch_entry_orders_list(
    UUID,
    INTEGER,
    INTEGER,
    TEXT,
    public.order_status_enum,
    DATE,
    DATE,
    TEXT,
    TEXT,
    TEXT,
    TEXT,
    BOOLEAN,
    TEXT,
    TEXT
);

CREATE OR REPLACE FUNCTION public.fetch_entry_orders_list(
    p_tenant_id UUID,
    p_limit INTEGER DEFAULT 20,
    p_offset INTEGER DEFAULT 0,
    p_placa TEXT DEFAULT NULL,
    p_estado public.order_status_enum DEFAULT NULL,
    p_fecha_desde DATE DEFAULT CURRENT_DATE,
    p_fecha_hasta DATE DEFAULT CURRENT_DATE,
    p_cliente_documento TEXT DEFAULT NULL,
    p_propietario_documento TEXT DEFAULT NULL,
    p_order_by_column TEXT DEFAULT 'fecha',
    p_order_by_direction TEXT DEFAULT 'DESC',
    p_show_deleted BOOLEAN DEFAULT FALSE,
    p_search_column TEXT DEFAULT NULL,
    p_search_term TEXT DEFAULT NULL
)
RETURNS TABLE (
    id UUID,
    placa TEXT,
    fecha TIMESTAMPTZ,
    marca TEXT,
    linea TEXT,
    modelo INTEGER,
    propietario_nombre TEXT,
    propietario_documento TEXT,
    propietario_tipo_documento TEXT,
    propietario_telefono TEXT,
    propietario_email TEXT,
    propietario_direccion TEXT,
    cliente_nombre TEXT,
    cliente_documento TEXT,
    cliente_tipo_documento TEXT,
    cliente_telefono TEXT,
    cliente_email TEXT,
    cliente_direccion TEXT,
    es_reinspeccion BOOLEAN,
    kilometraje CHARACTER VARYING,
    soat_vencimiento_snapshot DATE,
    service_type public.service_type_enum,
    vehiculo_tipo_snapshot public.vehicle_type_enum,
    vehiculo_tipo_servicio_snapshot public.vehicle_service_type_enum,
    vehiculo_clase_snapshot CHARACTER VARYING,
     vehiculo_combustible_snapshot CHARACTER VARYING,
    vehiculo_blindaje_snapshot BOOLEAN,
    vehiculo_es_ensenanza_snapshot BOOLEAN,
    vehiculo_es_extranjero_snapshot BOOLEAN,
    funcionario_nombre_snapshot TEXT,
    estado_orden public.order_status_enum,
    oficina_pin CHARACTER VARYING,
    oficina_consecutivo_factura CHARACTER VARYING,
    se_compro_soat BOOLEAN,
    oficina_comentario TEXT,
    vehicle_service_rate_id UUID,
    rate_price_snapshot NUMERIC(12, 2),
    company_nit_snapshot TEXT,
    resultado_revision TEXT,
    consecutivo_fur CHARACTER VARYING,
    consecutivo_rtm CHARACTER VARYING,
    presiones_llantas JSONB,
    payments JSONB,
    total_count BIGINT
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
    RETURN QUERY EXECUTE format('
        SELECT
            o.id,
            o.vehiculo_placa_snapshot::TEXT AS placa,
            o.fecha,
            o.vehiculo_marca_snapshot::TEXT AS marca,
            o.vehiculo_linea_snapshot::TEXT AS linea,
            o.vehiculo_modelo_snapshot AS modelo,
            o.propietario_nombre_snapshot AS propietario_nombre,
            o.propietario_numero_documento_snapshot::TEXT AS propietario_documento,
            o.propietario_tipo_documento_snapshot::TEXT AS propietario_tipo_documento,
            o.propietario_telefono_snapshot::TEXT AS propietario_telefono,
            o.propietario_email_snapshot AS propietario_email,
            o.propietario_direccion_snapshot AS propietario_direccion,
            o.cliente_nombre_snapshot AS cliente_nombre,
            o.cliente_numero_documento_snapshot::TEXT AS cliente_documento,
            o.cliente_tipo_documento_snapshot::TEXT AS cliente_tipo_documento,
            o.cliente_telefono_snapshot::TEXT AS cliente_telefono,
            o.cliente_email_snapshot AS cliente_email,
            o.cliente_direccion_snapshot AS cliente_direccion,
            o.es_reinspeccion,
            o.kilometraje,
            o.soat_vencimiento_snapshot,
            o.service_type,
            o.vehiculo_tipo_snapshot,
            o.vehiculo_tipo_servicio_snapshot,
            o.vehiculo_clase_snapshot,
            o.vehiculo_combustible_snapshot,
            o.vehiculo_blindaje_snapshot,
            o.vehiculo_es_ensenanza_snapshot,
            o.vehiculo_es_extranjero_snapshot,
            o.funcionario_nombre_snapshot,
            o.estado_orden,

            -- DATOS DE OFICINA
            CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.oficina_pin
                ELSE o.oficina_pin
            END AS oficina_pin,

            CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.oficina_consecutivo_factura
                ELSE o.oficina_consecutivo_factura
            END AS oficina_consecutivo_factura,

            CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.se_compro_soat
                ELSE o.se_compro_soat
            END AS se_compro_soat,

            CASE
    WHEN o.es_reinspeccion = TRUE
    THEN old_o.oficina_comentario
    ELSE o.oficina_comentario
END AS oficina_comentario,

            -- RATE UTILIZADO
            CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.vehicle_service_rate_id
                ELSE o.vehicle_service_rate_id
            END AS vehicle_service_rate_id,

            -- PRECIO DEL RATE UTILIZADO
            CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.rate_price_snapshot
                ELSE o.rate_price_snapshot
            END AS rate_price_snapshot,
            o.company_nit_snapshot,
            o.resultado_revision,
            o.consecutivo_fur,
            o.consecutivo_rtm,

            -- PRESIONES DE LLANTAS
            COALESCE(
                tp.presiones,
                ''[]''::jsonb
            ) AS presiones_llantas,

            -- PAGOS DE LA ORDEN
            COALESCE(
                ep.payments,
                ''[]''::jsonb
            ) AS payments,

            COUNT(*) OVER() AS total_count

        FROM public.entry_orders o

        -- CONEXIÓN CON LA ORDEN VIEJA PARA REINSPECCIÓN
        LEFT JOIN public.entry_orders old_o
            ON o.id_reprobado = old_o.id

        -- AGRUPAR PRESIONES DE LLANTAS
        LEFT JOIN (
            SELECT
                entry_order_id,
                jsonb_agg(
                    jsonb_build_object(
                        ''id'', id,
                        ''eje'', eje,
                        ''posicion'', posicion,
                        ''presion_encontrada'', presion_encontrada,
                        ''presion_ajustada'', presion_ajustada
                    )
                    ORDER BY eje ASC, posicion ASC
                ) AS presiones
            FROM public.entry_order_tire_pressures
            WHERE deleted_at IS NULL
            GROUP BY entry_order_id
        ) tp
            ON tp.entry_order_id = o.id

        -- AGRUPAR PAGOS
        LEFT JOIN (
            SELECT
                entry_order_id,
                jsonb_agg(
                    jsonb_build_object(
                        ''id'', id,
                        ''payment_method'', payment_method,
                        ''monto_bruto'', monto_bruto,
                        ''num_comprobante'', num_comprobante,
                        ''created_at'', created_at,
                        ''updated_at'', updated_at
                    )
                    ORDER BY created_at ASC
                ) AS payments
            FROM public.entry_order_payments
            GROUP BY entry_order_id
        ) ep
            ON ep.entry_order_id = CASE
                WHEN o.es_reinspeccion = TRUE
                THEN old_o.id
                ELSE o.id
            END

        WHERE
            -- AISLAMIENTO MULTI-TENANT
            o.tenant_id = $1

            -- FILTRO DE ANULADAS
            AND (
                $10 = TRUE
                OR o.estado_orden != ''anulada''::public.order_status_enum
            )

            -- FILTRO POR PLACA
            AND (
                $2 IS NULL
                OR o.vehiculo_placa_snapshot ILIKE
                    ''%%'' || TRIM($2) || ''%%''
            )

            -- FILTRO POR ESTADO
            AND (
                $3 IS NULL
                OR o.estado_orden = $3
            )

            -- FILTROS DE FECHAS
            AND o.fecha::DATE >= $4
            AND o.fecha::DATE <= $5

            -- FILTRO DOCUMENTO CLIENTE
            AND (
                $6 IS NULL
                OR o.cliente_numero_documento_snapshot ILIKE
                    ''%%'' || TRIM($6) || ''%%''
            )

            -- FILTRO DOCUMENTO PROPIETARIO
            AND (
                $7 IS NULL
                OR o.propietario_numero_documento_snapshot ILIKE
                    ''%%'' || TRIM($7) || ''%%''
            )

            -- BÚSQUEDA EXCLUSIVA POR COLUMNA SELECCIONADA
            AND (
                $12 IS NULL
                OR TRIM($12) = ''''
                OR (
                    CASE $11
                        WHEN ''placa'' THEN
                            o.vehiculo_placa_snapshot ILIKE
                                ''%%'' || TRIM($12) || ''%%''

                        WHEN ''marca'' THEN
                            o.vehiculo_marca_snapshot ILIKE
                                ''%%'' || TRIM($12) || ''%%''

                        WHEN ''linea'' THEN
                            o.vehiculo_linea_snapshot ILIKE
                                ''%%'' || TRIM($12) || ''%%''

                        WHEN ''doc_cliente'' THEN
                            o.cliente_numero_documento_snapshot ILIKE
                                ''%%'' || TRIM($12) || ''%%''

                        WHEN ''doc_propietario'' THEN
                            o.propietario_numero_documento_snapshot ILIKE
                                ''%%'' || TRIM($12) || ''%%''

                        ELSE FALSE
                    END
                )
            )

        ORDER BY o.%I %s
        LIMIT $8 OFFSET $9

    ', p_order_by_column, p_order_by_direction)

    USING
        p_tenant_id,
        p_placa,
        p_estado,
        p_fecha_desde,
        p_fecha_hasta,
        p_cliente_documento,
        p_propietario_documento,
        p_limit,
        p_offset,
        p_show_deleted,
        p_search_column,
        p_search_term;
END;
$$;

-- 1. Revocar acceso público
REVOKE EXECUTE ON FUNCTION public.fetch_entry_orders_list(
    UUID,
    INTEGER,
    INTEGER,
    TEXT,
    public.order_status_enum,
    DATE,
    DATE,
    TEXT,
    TEXT,
    TEXT,
    TEXT,
    BOOLEAN,
    TEXT,
    TEXT
) FROM PUBLIC;


-- 2. Permitir ejecución a authenticated
GRANT EXECUTE ON FUNCTION public.fetch_entry_orders_list(
    UUID,
    INTEGER,
    INTEGER,
    TEXT,
    public.order_status_enum,
    DATE,
    DATE,
    TEXT,
    TEXT,
    TEXT,
    TEXT,
    BOOLEAN,
    TEXT,
    TEXT
) TO authenticated;


-- 3. Permitir ejecución a service_role
GRANT EXECUTE ON FUNCTION public.fetch_entry_orders_list(
    UUID,
    INTEGER,
    INTEGER,
    TEXT,
    public.order_status_enum,
    DATE,
    DATE,
    TEXT,
    TEXT,
    TEXT,
    TEXT,
    BOOLEAN,
    TEXT,
    TEXT
) TO service_role;