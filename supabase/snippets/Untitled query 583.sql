SELECT 
    p.proname AS function_name,
    n.nspname AS schema_name,
    pg_get_functiondef(p.oid) AS full_definition
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
  AND p.prokind = 'f'
  AND (
      p.prosrc ILIKE '%clase%'
      OR pg_get_functiondef(p.oid) ILIKE '%vehicle_class_enum%'
  );