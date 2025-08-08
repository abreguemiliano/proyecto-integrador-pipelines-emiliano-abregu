-- Crear tabla si no existe
CREATE TABLE IF NOT EXISTS public.dw_top_usuarios_gasto (
    usuario character varying COLLATE pg_catalog."default",
    gasto_total double precision
);

-- Insertar los 10 usuarios con mayor gasto total
INSERT INTO public.dw_top_usuarios_gasto (usuario, gasto_total)
SELECT 
    u.nombre AS usuario,
    SUM(o.total) AS gasto_total
FROM (
    SELECT DISTINCT orden_id, usuario_id, total
    FROM dw_detalle_ordenes
) o
JOIN dim_usuarios u ON o.usuario_id = u.id
GROUP BY u.nombre
ORDER BY gasto_total DESC
LIMIT 10;
