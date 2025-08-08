CREATE TABLE IF NOT EXISTS dw_ordenes_por_clima_provincia AS
SELECT
    c.provincia,
    cl.temperatura_promedio,
    COUNT(o.id) AS total_ordenes,
    AVG(o.total) AS monto_promedio
FROM fact_ordenes o
JOIN dim_usuarios u ON o.usuario_id = u.id
JOIN dim_direcciones_envio c ON u.id = c.usuario_id
JOIN dim_clima cl ON c.provincia = cl.provincia
GROUP BY c.provincia, cl.temperatura_promedio
ORDER BY total_ordenes DESC;
