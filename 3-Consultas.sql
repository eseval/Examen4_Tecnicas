-- Consultar las monedas registradas
SELECT id, Moneda, Sigla, Simbolo, Emisor
FROM moneda
ORDER BY id;


-- Se consulta el resumen de las monedas
SELECT m.Sigla                          AS Moneda,
       m.Moneda                         AS NombreCompleto,
       COUNT(c.Fecha)                   AS TotalRegistros,
       MIN(c.Fecha)::DATE               AS PrimeraFecha,
       MAX(c.Fecha)::DATE               AS UltimaFecha,
       ROUND(AVG(c.Cambio)::numeric, 2) AS PromedioTasa
FROM moneda m
         LEFT JOIN cambiomoneda c ON m.id = c.idMoneda
GROUP BY m.id, m.Sigla, m.Moneda
ORDER BY m.Sigla;

-- Primeros 5 días de cada moneda
SELECT m.Sigla                     AS Moneda,
       c.Fecha::DATE               AS Fecha,
       ROUND(c.Cambio::numeric, 2) AS Tasa
FROM cambiomoneda c
         INNER JOIN moneda m ON c.idMoneda = m.id
ORDER BY c.Fecha ASC, m.Sigla
LIMIT 20;

-- Últimos 5 días de cada moneda
SELECT m.Sigla                     AS Moneda,
       c.Fecha::DATE               AS Fecha,
       ROUND(c.Cambio::numeric, 2) AS Tasa
FROM cambiomoneda c
         INNER JOIN moneda m ON c.idMoneda = m.id
ORDER BY c.Fecha DESC, m.Sigla
LIMIT 20;

-- Información detallada de cada moneda
SELECT m.Sigla                                            AS Moneda,
       COUNT(c.Cambio)                                    AS TotalDias,
       ROUND(MIN(c.Cambio)::numeric, 2)                   AS TasaMinima,
       ROUND(MAX(c.Cambio)::numeric, 2)                   AS TasaMaxima,
       ROUND(AVG(c.Cambio)::numeric, 2)                   AS TasaPromedio,
       ROUND(STDDEV(c.Cambio)::numeric, 2)                AS DesviacionEstandar,
       ROUND((MAX(c.Cambio) - MIN(c.Cambio))::numeric, 2) AS RangoVariacion
FROM cambiomoneda c
         INNER JOIN moneda m ON c.idMoneda = m.id
GROUP BY m.Sigla
ORDER BY m.Sigla;

-- Promedios mensuales por moneda
SELECT m.Sigla                          AS Moneda,
       TO_CHAR(c.Fecha, 'YYYY-MM')      AS Mes,
       COUNT(*)                         AS DiasRegistrados,
       ROUND(AVG(c.Cambio)::numeric, 2) AS PromedioMensual,
       ROUND(MIN(c.Cambio)::numeric, 2) AS MinimoMensual,
       ROUND(MAX(c.Cambio)::numeric, 2) AS MaximoMensual
FROM cambiomoneda c
         INNER JOIN moneda m ON c.idMoneda = m.id
GROUP BY m.Sigla, TO_CHAR(c.Fecha, 'YYYY-MM')
ORDER BY Mes, m.Sigla;