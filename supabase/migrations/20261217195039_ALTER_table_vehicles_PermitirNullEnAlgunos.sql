-- Cambiar el tipo de la columna clase de character varying
-- a vehicle_class_enum
ALTER TABLE public.vehicles
  ALTER COLUMN clase TYPE public.vehicle_class_enum
  USING clase::public.vehicle_class_enum;


  -- ============================================================
-- 2. Quitar NOT NULL a color, cilindrada y capacidad_pasajeros
-- ============================================================
ALTER TABLE public.vehicles
  ALTER COLUMN color DROP NOT NULL,
  ALTER COLUMN cilindrada DROP NOT NULL,
  ALTER COLUMN capacidad_pasajeros DROP NOT NULL;