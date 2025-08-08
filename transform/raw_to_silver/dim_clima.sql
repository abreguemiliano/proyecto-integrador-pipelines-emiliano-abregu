-- Crear tabla de dimensión si no existe
CREATE TABLE IF NOT EXISTS dim_clima (
    id_clima SERIAL PRIMARY KEY,
    provincia VARCHAR NOT NULL,
    temperatura_promedio FLOAT
);

-- Insertar datos agregados desde la tabla raw
INSERT INTO dim_clima (provincia, temperatura_promedio)
SELECT
    provincia,
    AVG(temperatura) AS temperatura_promedio
FROM raw_clima_simple
GROUP BY provincia;
