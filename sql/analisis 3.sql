-- Pregunta 1: meses de mayor y menor ocupación en Córdoba
-- Hallazgo: enero 60.9%, mayo 23.6%. Julio es tercero por las vacaciones de invierno.
SELECT EXTRACT(MONTH FROM indice_tiempo) AS mes,
       ROUND(AVG(tasa_de_ocupacion_habitaciones) * 100, 1) AS ocupacion_promedio
FROM crudo_ocupacion_habitaciones
WHERE region_de_destino = 'Córdoba'
  AND categoria_del_hotel = 'Total'
  AND tasa_de_ocupacion_habitaciones IS NOT NULL
GROUP BY mes
ORDER BY ocupacion_promedio DESC;
-- Pregunta 2: evolución anual de la ocupación en Córdoba
-- Hallazgo: bajó de 36,5% (2012) a 32,7% (2014), subió hasta 40,1% (2019)
-- y el pico fue 2022 con 41,1%. 2020 tiene solo 5 meses (pandemia) y 2025, 11.

SELECT EXTRACT(YEAR FROM indice_tiempo) AS año,
	ROUND(AVG(tasa_de_ocupacion_habitaciones)*100,1) AS ocupacion_promedio,
COUNT(tasa_de_ocupacion_habitaciones)AS meses_con_dato	
FROM crudo_ocupacion_habitaciones WHERE region_de_destino = 'Córdoba'AND categoria_del_hotel = 'Total' GROUP BY año ORDER BY año ASC;
