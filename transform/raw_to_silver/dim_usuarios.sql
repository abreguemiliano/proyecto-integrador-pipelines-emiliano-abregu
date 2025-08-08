-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS public.dim_usuarios (
    id integer NOT NULL DEFAULT nextval('dim_usuarios_id_seq'::regclass),
    nombre character varying COLLATE pg_catalog."default",
    apellido character varying COLLATE pg_catalog."default",
    dni character varying COLLATE pg_catalog."default",
    email character varying COLLATE pg_catalog."default",
    contrasena character varying COLLATE pg_catalog."default",
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT dim_usuarios_pkey PRIMARY KEY (id),
    CONSTRAINT dim_usuarios_dni_key UNIQUE (dni),
    CONSTRAINT dim_usuarios_email_key UNIQUE (email)
);

-- Insertar datos únicos desde la tabla raw a la dimensión
INSERT INTO public.dim_usuarios (nombre, apellido, dni, email, contrasena)
SELECT DISTINCT
    nombre,
    apellido,
    dni,
    email,
    contrasena
FROM raw_dim_usuarios
WHERE NOT EXISTS (
    SELECT 1
    FROM public.dim_usuarios d
    WHERE d.dni = raw_dim_usuarios.dni
       OR d.email = raw_dim_usuarios.email
);
