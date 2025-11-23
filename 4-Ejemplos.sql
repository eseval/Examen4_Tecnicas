-- Actualizar datos para una moneda existente, en este caso para CAD que ya existe
INSERT INTO moneda (id, Moneda, Sigla, Simbolo, Emisor)
VALUES (1, 'Dólar Canadiense ACTUALIZADO', 'CAD', 'C$', 'Bank of Canada')
ON CONFLICT (Sigla)
    DO UPDATE SET Moneda  = EXCLUDED.Moneda,
                  Simbolo = EXCLUDED.Simbolo,
                  Emisor  = EXCLUDED.Emisor;

-- Verificar actualización
SELECT *
FROM moneda
WHERE Sigla = 'CAD';

-- Agregar una nueva moneda no existente incialmente, en este caso USD
INSERT INTO moneda (id, Moneda, Sigla, Simbolo, Emisor)
VALUES (5, 'Dólar Estadounidense', 'USD', '$', 'Reserva Federal de Estados Unidos')
ON CONFLICT (Sigla)
    DO UPDATE SET Moneda  = EXCLUDED.Moneda,
                  Simbolo = EXCLUDED.Simbolo,
                  Emisor  = EXCLUDED.Emisor;

-- Verificar que si fue agregada
SELECT *
FROM moneda
WHERE Sigla = 'USD';