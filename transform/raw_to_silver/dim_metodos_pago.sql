-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS public.dim_metodos_pago (
    id integer NOT NULL DEFAULT nextval('dim_metodos_pago_id_seq'::regclass),
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_metodos_pago_pkey PRIMARY KEY (id)
);

-- Insertar datos únicos desde la tabla raw a la dimensión
INSERT INTO public.dim_metodos_pago (nombre, descripcion)
SELECT DISTINCT
    nombre,
    descripcion
FROM raw_dim_metodos_pago
WHERE NOT EXISTS (
    SELECT 1
    FROM public.dim_metodos_pago d
    WHERE d.nombre = raw_dim_metodos_pago.nombre
);
