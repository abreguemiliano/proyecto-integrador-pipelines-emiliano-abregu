CREATE TABLE IF NOT EXISTS public.raw_dim_metodos_pago (
    id SERIAL,
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_metodos_pago_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_dim_usuarios (
    id SERIAL,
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

CREATE TABLE IF NOT EXISTS public.raw_fact_carrito (
    id SERIAL,
    usuario_id integer,
    producto_id integer,
    cantidad integer,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fact_carrito_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_fact_detalle_ordenes (
    id SERIAL,
    orden_id integer,
    producto_id integer,
    cantidad integer,
    precio_unitario double precision,
    CONSTRAINT fact_detalle_ordenes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_dim_direcciones_envio (
    id SERIAL,
    usuario_id integer,
    calle character varying COLLATE pg_catalog."default",
    ciudad character varying COLLATE pg_catalog."default",
    departamento character varying COLLATE pg_catalog."default",
    provincia character varying COLLATE pg_catalog."default",
    distrito character varying COLLATE pg_catalog."default",
    estado character varying COLLATE pg_catalog."default",
    codigo_postal character varying COLLATE pg_catalog."default",
    pais character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_direcciones_envio_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_fact_historial_pagos (
    id SERIAL,
    orden_id integer,
    metodo_pago_id integer,
    monto double precision,
    fecha_pago timestamp without time zone,
    estado_pago character varying COLLATE pg_catalog."default",
    CONSTRAINT fact_historial_pagos_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_fact_ordenes (
    id SERIAL,
    usuario_id integer,
    fecha_orden timestamp without time zone,
    total double precision,
    estado character varying COLLATE pg_catalog."default",
    CONSTRAINT fact_ordenes_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_fact_ordenes_metodo_pago (
    id SERIAL,
    orden_id integer,
    metodo_pago_id integer,
    monto_pagado double precision,
    CONSTRAINT fact_ordenes_metodo_pago_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_fact_resenas_productos (
    id SERIAL,
    usuario_id integer,
    producto_id integer,
    calificacion integer,
    comentario character varying COLLATE pg_catalog."default",
    fecha timestamp without time zone,
    CONSTRAINT fact_resenas_productos_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_dim_productos (
    id SERIAL,
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    precio double precision,
    stock integer,
    categoriaid integer,
    CONSTRAINT dim_productos_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.raw_dim_categorias (
    id SERIAL,
    nombre character varying COLLATE pg_catalog."default",
    descripcion character varying COLLATE pg_catalog."default",
    CONSTRAINT dim_categorias_pkey PRIMARY KEY (id)
);

CREATE TABLE raw_clima_simple (
    provincia VARCHAR,
    fecha VARCHAR,
    temperatura FLOAT
);
