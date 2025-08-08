-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS public.dim_productos (
    id integer NOT NULL DEFAULT nextval('dim_productos_id_seq'::regclass),
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    precio double precision,
    stock integer,
    categoriaid integer,
    CONSTRAINT dim_productos_pkey PRIMARY KEY (id),
    CONSTRAINT dim_productos_categoriaid_fkey FOREIGN KEY (categoriaid)
        REFERENCES public.dim_categorias (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la dimensión
INSERT INTO public.dim_productos (
    nombre, descripcion, precio, stock, categoriaid
)
SELECT
    nombre,
    descripcion,
    precio,
    stock,
    categoriaid
FROM raw_dim_productos;
