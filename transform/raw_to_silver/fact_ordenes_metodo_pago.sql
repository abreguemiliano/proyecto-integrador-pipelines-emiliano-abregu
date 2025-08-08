-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_ordenes_metodo_pago (
    id integer NOT NULL DEFAULT nextval('fact_ordenes_metodo_pago_id_seq'::regclass),
    orden_id integer,
    metodo_pago_id integer,
    monto_pagado double precision,
    CONSTRAINT fact_ordenes_metodo_pago_pkey PRIMARY KEY (id),
    CONSTRAINT fact_ordenes_metodo_pago_metodo_pago_id_fkey FOREIGN KEY (metodo_pago_id)
        REFERENCES public.fact_ordenes (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT fact_ordenes_metodo_pago_orden_id_fkey FOREIGN KEY (orden_id)
        REFERENCES public.fact_ordenes (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_ordenes_metodo_pago (
    orden_id, metodo_pago_id, monto_pagado
)
SELECT
    orden_id,
    metodo_pago_id,
    monto_pagado
FROM raw_fact_ordenes_metodo_pago;
