-- ============================================================
-- BUCKET: cash-closure-evidence
-- ============================================================
-- Almacena las capturas de Jasper y Siigo para los cierres de caja.
-- Es privado: solo usuarios autenticados con acceso al tenant pueden
-- subir, leer y borrar sus propios archivos.
-- ============================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'cash-closure-evidence',
    'cash-closure-evidence',
    false,
    5242880, -- 5 MB límite por archivo
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO NOTHING;


-- ============================================================
-- POLÍTICAS RLS para storage.objects
-- ============================================================
-- La estructura de ruta que usaremos será:
--   {tenant_id}/{fecha}/jasper.jpg
--   {tenant_id}/{fecha}/siigo.jpg
--
-- Así el primer nivel de la carpeta es el tenant_id, lo que permite
-- aislar los archivos por tenant usando get_my_tenants().
-- ============================================================

-- 1. INSERT: usuarios autenticados pueden subir archivos a su tenant
CREATE POLICY "Users can upload cash closure evidence"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (
    bucket_id = 'cash-closure-evidence'
    AND (storage.foldername(name))[1]::uuid IN (
        SELECT public.get_my_tenants()
    )
);

-- 2. SELECT: usuarios autenticados pueden leer archivos de su tenant
CREATE POLICY "Users can view their tenant cash closure evidence"
ON storage.objects
FOR SELECT
TO authenticated
USING (
    bucket_id = 'cash-closure-evidence'
    AND (storage.foldername(name))[1]::uuid IN (
        SELECT public.get_my_tenants()
    )
);

-- 3. UPDATE: usuarios autenticados pueden actualizar archivos de su tenant
CREATE POLICY "Users can update their tenant cash closure evidence"
ON storage.objects
FOR UPDATE
TO authenticated
USING (
    bucket_id = 'cash-closure-evidence'
    AND (storage.foldername(name))[1]::uuid IN (
        SELECT public.get_my_tenants()
    )
)
WITH CHECK (
    bucket_id = 'cash-closure-evidence'
    AND (storage.foldername(name))[1]::uuid IN (
        SELECT public.get_my_tenants()
    )
);

-- 4. DELETE: usuarios autenticados pueden borrar archivos de su tenant
CREATE POLICY "Users can delete their tenant cash closure evidence"
ON storage.objects
FOR DELETE
TO authenticated
USING (
    bucket_id = 'cash-closure-evidence'
    AND (storage.foldername(name))[1]::uuid IN (
        SELECT public.get_my_tenants()
    )
);