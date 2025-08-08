-- Crear tabla si no existe
CREATE TABLE IF NOT EXISTS public.dw_usuarios_con_multiples_ordenes (
    usuario_id integer PRIMARY KEY,
    cantidad_ordenes integer
);

-- Insertar datos desde dw_detalle_ordenes
INSERT INTO public.dw_usuarios_con_multiples_ordenes (
    usuario_id, cantidad_ordenes
)
SELECT 
    usuario_id,
    COUNT(DISTINCT orden_id) AS cantidad_ordenes
FROM dw_detalle_ordenes
GROUP BY usuario_id
HAVING COUNT(DISTINCT orden_id) > 1;
