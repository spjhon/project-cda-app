-- Agregar campo para comentarios realizados por la oficina
ALTER TABLE public.entry_orders
ADD COLUMN oficina_comentario TEXT NULL;