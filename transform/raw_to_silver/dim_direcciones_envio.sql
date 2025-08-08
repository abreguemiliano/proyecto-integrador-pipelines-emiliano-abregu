-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS public.dim_direcciones_envio (
    id integer NOT NULL DEFAULT nextval('dim_direcciones_envio_id_seq'::regclass),
    usuario_id integer,
    calle character varying COLLATE pg_catalog."default",
    ciudad character varying COLLATE pg_catalog."default",
    departamento character varying COLLATE pg_catalog."default",
    provincia character varying COLLATE pg_catalog."default",
    distrito character varying COLLATE pg_catalog."default",
    estado character varying COLLATE pg_catalog."default",
    codigo_postal character varying COLLATE pg_catalog."default",
    pais character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_direcciones_envio_pkey PRIMARY KEY (id),
    CONSTRAINT dim_direcciones_envio_usuario_id_fkey FOREIGN KEY (usuario_id)
        REFERENCES public.dim_usuarios (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la dimensión
INSERT INTO public.dim_direcciones_envio (
    usuario_id, calle, ciudad, departamento, provincia,
    distrito, estado, codigo_postal, pais
)
SELECT
    usuario_id,
    calle,
    ciudad,
    departamento,
    provincia,
    distrito,
    estado,
    codigo_postal,
    pais
FROM raw_dim_direcciones_envio;
