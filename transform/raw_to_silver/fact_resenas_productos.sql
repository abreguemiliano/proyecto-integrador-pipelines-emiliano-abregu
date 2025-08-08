-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_resenas_productos (
    id integer NOT NULL DEFAULT nextval('fact_resenas_productos_id_seq'::regclass),
    usuario_id integer,
    producto_id integer,
    calificacion integer,
    comentario character varying COLLATE pg_catalog."default",
    fecha timestamp without time zone,
    CONSTRAINT fact_resenas_productos_pkey PRIMARY KEY (id),
    CONSTRAINT fact_resenas_productos_producto_id_fkey FOREIGN KEY (producto_id)
        REFERENCES public.dim_productos (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT fact_resenas_productos_usuario_id_fkey FOREIGN KEY (usuario_id)
        REFERENCES public.dim_usuarios (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_resenas_productos (
    usuario_id, producto_id, calificacion, comentario, fecha
)
SELECT
    usuario_id,
    producto_id,
    calificacion,
    comentario,
    fecha
FROM raw_fact_resenas_productos;
