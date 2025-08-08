-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_ordenes (
    id integer NOT NULL DEFAULT nextval('fact_ordenes_id_seq'::regclass),
    usuario_id integer,
    fecha_orden timestamp without time zone,
    total double precision,
    estado character varying COLLATE pg_catalog."default",
    CONSTRAINT fact_ordenes_pkey PRIMARY KEY (id),
    CONSTRAINT fact_ordenes_usuario_id_fkey FOREIGN KEY (usuario_id)
        REFERENCES public.dim_usuarios (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_ordenes (
    usuario_id, fecha_orden, total, estado
)
SELECT
    usuario_id,
    fecha_orden,
    total,
    estado
FROM raw_fact_ordenes;
