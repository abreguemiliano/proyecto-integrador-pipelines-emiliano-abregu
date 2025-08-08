-- Crear tabla si no existe
CREATE TABLE IF NOT EXISTS public.dw_detalle_ordenes (
    id integer PRIMARY KEY,
    orden_id integer,
    producto_id integer,
    cantidad integer,
    precio_unitario double precision,
    usuario_id integer,
    total double precision,
    estado character varying COLLATE pg_catalog."default",
    monto_pagado double precision,
    metodo_pago_id integer
);

-- Insertar datos combinados desde las tablas de hechos
INSERT INTO public.dw_detalle_ordenes (
    id, orden_id, producto_id, cantidad, precio_unitario,
    usuario_id, total, estado, monto_pagado, metodo_pago_id
)
SELECT
    detalle.id,
    detalle.orden_id,
    detalle.producto_id,
    detalle.cantidad,
    detalle.precio_unitario,
    ordenes.usuario_id,
    ordenes.total,
    ordenes.estado,
    metodos_pago.monto_pagado,
    metodos_pago.metodo_pago_id
FROM fact_detalle_ordenes AS detalle
LEFT JOIN fact_ordenes AS ordenes ON detalle.orden_id = ordenes.id
LEFT JOIN fact_ordenes_metodo_pago AS metodos_pago ON detalle.orden_id = metodos_pago.orden_id;
