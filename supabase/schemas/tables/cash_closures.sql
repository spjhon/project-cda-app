-- ============================================================
-- TABLA: CASH_CLOSURES
-- ============================================================
--
-- Registra el cierre de caja diario por tenant y servicio.
--
-- Un cierre es un evento contable que congela una foto del día.
-- No modifica ni bloquea las órdenes de entrada; solo registra
-- lo que el sistema calculó y lo que el usuario reportó.
--
-- Restricción clave: un solo cierre por tenant, fecha y servicio.
-- ============================================================

CREATE TABLE public.cash_closures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    tenant_id UUID NOT NULL,

    -- Día que se está cerrando (no timestamp, solo fecha)
    closure_date DATE NOT NULL,

    -- Servicio al que aplica el cierre (RTM, etc.)
    service_type public.service_type_enum NOT NULL,

    -- Montos reportados por el usuario
    cash_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    card_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    credit_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,

    -- Total registrado por el usuario (suma de los tres)
    total_registered NUMERIC(12, 2) NOT NULL DEFAULT 0,

    -- Total calculado por el sistema al momento del cierre (snapshot)
    total_system NUMERIC(12, 2) NOT NULL DEFAULT 0,

    -- Diferencia: total_registered - total_system
    difference NUMERIC(12, 2) NOT NULL DEFAULT 0,

    -- Rutas de los comprobantes en Storage (bucket privado)
    jasper_screenshot_path TEXT NULL,
    accounting_screenshot_path TEXT NULL,

        -- Snapshot del usuario que realizó el cierre
    closed_by_name TEXT NOT NULL,
    closed_by_document_type TEXT NOT NULL,
    closed_by_document_number TEXT NOT NULL,

    -- Estado del cierre
    status TEXT NOT NULL DEFAULT 'confirmed',

    -- Observaciones libres
    notes TEXT NULL,

    -- Auditoría
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

    -- ========================================================
    -- RELACIÓN CON TENANT
    -- ========================================================

    CONSTRAINT cash_closures_tenant_id_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES public.tenants (id)
        ON DELETE CASCADE,

    -- ========================================================
    -- UN SOLO CIERRE POR TENANT, FECHA Y SERVICIO
    -- ========================================================

   create unique index cash_closures_active_unique_idx
on public.cash_closures (tenant_id, closure_date, service_type)
where (status <> 'cancelled');


    -- ========================================================
    -- VALIDACIONES DE MONTOS
    -- ========================================================

    CONSTRAINT cash_closures_cash_amount_check
        CHECK (cash_amount >= 0),

    CONSTRAINT cash_closures_card_amount_check
        CHECK (card_amount >= 0),

    CONSTRAINT cash_closures_credit_amount_check
        CHECK (credit_amount >= 0),

    CONSTRAINT cash_closures_total_registered_check
        CHECK (total_registered >= 0),

    CONSTRAINT cash_closures_total_system_check
        CHECK (total_system >= 0),

    -- ========================================================
    -- VALIDACIÓN DE ESTADO
    -- ========================================================

    CONSTRAINT cash_closures_status_check
        CHECK (status IN ('draft', 'confirmed', 'cancelled'))
);


-- ============================================================
-- COMMENTS
-- ============================================================

COMMENT ON TABLE public.cash_closures IS
'Registra el cierre de caja diario por tenant y servicio. Congela una foto del día sin modificar ni bloquear las órdenes de entrada. Un solo cierre por tenant, fecha y servicio.';

COMMENT ON COLUMN public.cash_closures.id IS
'Identificador único del cierre de caja.';

COMMENT ON COLUMN public.cash_closures.tenant_id IS
'Identificador del tenant propietario del cierre. Se mantiene directamente para facilitar el aislamiento multi-tenant y las políticas RLS.';

COMMENT ON COLUMN public.cash_closures.closure_date IS
'Día que se está cerrando. Solo fecha, sin hora. No puede ser futuro.';

COMMENT ON COLUMN public.cash_closures.service_type IS
'Servicio al que aplica el cierre (RTM, etc.). Utiliza el enum service_type_enum.';

COMMENT ON COLUMN public.cash_closures.cash_amount IS
'Monto reportado por el usuario en efectivo.';

COMMENT ON COLUMN public.cash_closures.card_amount IS
'Monto reportado por el usuario en tarjetas.';

COMMENT ON COLUMN public.cash_closures.credit_amount IS
'Monto reportado por el usuario en crédito.';

COMMENT ON COLUMN public.cash_closures.total_registered IS
'Suma de cash_amount + card_amount + credit_amount. Total reportado por el usuario.';

COMMENT ON COLUMN public.cash_closures.total_system IS
'Total calculado por el sistema al momento del cierre (snapshot). Fuente: mv_reportes_contables u otra vista contable.';

COMMENT ON COLUMN public.cash_closures.difference IS
'Diferencia entre total_registered y total_system. Positivo indica sobrante, negativo indica faltante.';

COMMENT ON COLUMN public.cash_closures.jasper_screenshot_path IS
'Ruta en Storage del comprobante de la entidad recaudadora (Jasper). Bucket privado.';

COMMENT ON COLUMN public.cash_closures.accounting_screenshot_path IS
'Ruta en Storage del comprobante del software contable (Siigo). Bucket privado.';

COMMENT ON COLUMN public.cash_closures.status IS
'Estado del cierre: draft (borrador), confirmed (confirmado), cancelled (anulado). Solo los confirmados son inmutables.';

COMMENT ON COLUMN public.cash_closures.notes IS
'Observaciones libres del usuario que realiza el cierre.';

COMMENT ON COLUMN public.cash_closures.created_at IS
'Fecha y hora en que se creó el cierre.';

COMMENT ON COLUMN public.cash_closures.updated_at IS
'Fecha y hora de la última actualización del cierre.';

COMMENT ON CONSTRAINT cash_closures_tenant_date_service_unique
ON public.cash_closures IS
'Evita que exista más de un cierre para el mismo tenant, fecha y servicio.';

COMMENT ON COLUMN public.cash_closures.closed_by_name IS
'Nombre completo del usuario que realizó el cierre de caja (snapshot al momento del cierre).';

COMMENT ON COLUMN public.cash_closures.closed_by_document_type IS
'Tipo de documento del usuario que realizó el cierre de caja (snapshot al momento del cierre).';

COMMENT ON COLUMN public.cash_closures.closed_by_document_number IS
'Número de documento del usuario que realizó el cierre de caja (snapshot al momento del cierre).';


-- ============================================================
-- ÍNDICES
-- ============================================================

-- Facilita las consultas y filtros por tenant.
CREATE INDEX cash_closures_tenant_id_idx
ON public.cash_closures (
    tenant_id
);

-- Facilita obtener los cierres de un tenant ordenados por fecha.
CREATE INDEX cash_closures_tenant_date_idx
ON public.cash_closures (
    tenant_id,
    closure_date DESC
);

-- Facilita filtrar por servicio dentro de un tenant.
CREATE INDEX cash_closures_service_type_idx
ON public.cash_closures (
    tenant_id,
    service_type
);

-- Facilita consultas por estado (ej. solo confirmados).
CREATE INDEX cash_closures_status_idx
ON public.cash_closures (
    tenant_id,
    status
);

-- NOTA:
-- No se crea un índice adicional sobre
-- (tenant_id, closure_date, service_type), porque la restricción
-- UNIQUE cash_closures_tenant_date_service_unique ya crea ese índice
-- automáticamente.


-- ============================================================
-- TRIGGER: updated_at
-- ============================================================

CREATE TRIGGER set_cash_closures_updated_at
BEFORE UPDATE ON public.cash_closures
FOR EACH ROW
EXECUTE FUNCTION public.set_updated_at();


create trigger trg_cancel_pending_orders_on_closure
after insert on public.cash_closures
for each row
execute function public.fn_cancel_pending_orders_on_closure();



-- ============================================================
-- PERMISOS
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE
ON public.cash_closures
TO authenticated;

GRANT SELECT, INSERT, UPDATE, DELETE
ON public.cash_closures
TO service_role;


-- ============================================================
-- RLS
-- ============================================================

ALTER TABLE public.cash_closures
ENABLE ROW LEVEL SECURITY;


-- ============================================================
-- SELECT
-- ============================================================

CREATE POLICY "Users can view their tenant cash closures"
ON public.cash_closures
FOR SELECT
TO authenticated
USING (
    tenant_id IN (
        SELECT public.get_my_tenants()
    )
);


-- ============================================================
-- INSERT
-- ============================================================

CREATE POLICY "Users can insert their tenant cash closures"
ON public.cash_closures
FOR INSERT
TO authenticated
WITH CHECK (
    tenant_id IN (
        SELECT public.get_my_tenants()
    )
);


-- ============================================================
-- UPDATE
-- ============================================================

CREATE POLICY "Users can update their tenant cash closures"
ON public.cash_closures
FOR UPDATE
TO authenticated
USING (
    tenant_id IN (
        SELECT public.get_my_tenants()
    )
)
WITH CHECK (
    tenant_id IN (
        SELECT public.get_my_tenants()
    )
);


-- ============================================================
-- DELETE
-- ============================================================

CREATE POLICY "Users can delete their tenant cash closures"
ON public.cash_closures
FOR DELETE
TO authenticated
USING (
    tenant_id IN (
        SELECT public.get_my_tenants()
    )
);