-- Tabla cruda: ocupación de habitaciones por región y categoría (CSV tal cual viene)
CREATE TABLE crudo_ocupacion_habitaciones (
    indice_tiempo                   DATE,
    region_de_destino               VARCHAR(50),
    categoria_del_hotel             VARCHAR(50),
    tasa_de_ocupacion_habitaciones  NUMERIC(5,4),
    observaciones                   TEXT
);