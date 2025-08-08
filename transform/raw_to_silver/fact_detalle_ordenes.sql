-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_detalle_ordenes (
    id integer NOT NULL DEFAULT nextval('fact_detalle_ordenes_id_seq'::regclass),
    orden_id integer,
    producto_id integer,
    cantidad integer,
    precio_unitario double precision,
    CONSTRAINT fact_detalle_ordenes_pkey PRIMARY KEY (id),
    CONSTRAINT fact_detalle_ordenes_orden_id_fkey FOREIGN KEY (orden_id)
        REFERENCES public.fact_ordenes (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT fact_detalle_ordenes_producto_id_fkey FOREIGN KEY (producto_id)
        REFERENCES public.dim_productos (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_detalle_ordenes (orden_id, producto_id, cantidad, precio_unitario)
SELECT
    orden_id,
    producto_id,
    cantidad,
    precio_unitario
FROM raw_fact_detalle_ordenes;
