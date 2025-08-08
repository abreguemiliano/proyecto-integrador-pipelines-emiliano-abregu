-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS public.dim_categorias (
    id integer NOT NULL DEFAULT nextval('dim_categorias_id_seq'::regclass),
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_categorias_pkey PRIMARY KEY (id)
);

-- Insertar datos desde la tabla raw a la dimensión
INSERT INTO public.dim_categorias (
    nombre, descripcion
)
SELECT
    nombre,
    descripcion
FROM raw_dim_categorias;
