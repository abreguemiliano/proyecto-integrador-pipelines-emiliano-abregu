-- Crear tabla de hechos si no existe
CREATE TABLE IF NOT EXISTS public.fact_historial_pagos (
    id integer NOT NULL DEFAULT nextval('fact_historial_pagos_id_seq'::regclass),
    orden_id integer,
    metodo_pago_id integer,
    monto double precision,
    fecha_pago timestamp without time zone,
    estado_pago character varying COLLATE pg_catalog."default",
    CONSTRAINT fact_historial_pagos_pkey PRIMARY KEY (id)
);

-- Insertar datos desde la tabla raw a la tabla de hechos
INSERT INTO public.fact_historial_pagos (orden_id, metodo_pago_id, monto, fecha_pago, estado_pago)
SELECT
    orden_id,
    metodo_pago_id,
    monto,
    fecha_pago,
    estado_pago
FROM raw_fact_historial_pagos;
