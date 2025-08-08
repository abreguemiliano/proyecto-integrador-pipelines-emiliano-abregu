-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_carrito (
    id integer NOT NULL DEFAULT nextval('fact_carrito_id_seq'::regclass),
    usuario_id integer,
    producto_id integer,
    cantidad integer,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fact_carrito_pkey PRIMARY KEY (id),
    CONSTRAINT fact_carrito_producto_id_fkey FOREIGN KEY (producto_id)
        REFERENCES public.dim_productos (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT fact_carrito_usuario_id_fkey FOREIGN KEY (usuario_id)
        REFERENCES public.dim_usuarios (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_carrito (usuario_id, producto_id, cantidad)
SELECT
    usuario_id,
    producto_id,
    cantidad,
    fecha_agregado
FROM raw_fact_carrito;
