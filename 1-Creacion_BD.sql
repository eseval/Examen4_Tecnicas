-- Ejecutar primero
DROP DATABASE IF EXISTS CambiosMoneda WITH (FORCE);

-- Ejecutar segundo
CREATE DATABASE CambiosMoneda;

-- Conectarse a la base de datos CambiosMoneda antes de continuar.

-- Crear tabla moneda
CREATE TABLE moneda
(
    id      INT PRIMARY KEY,
    Moneda  VARCHAR(100) NOT NULL,
    Sigla   VARCHAR(5)   NOT NULL UNIQUE,
    Simbolo VARCHAR(5),
    Emisor  VARCHAR(100),
    Imagen  BYTEA
);
CREATE INDEX ixMoneda ON moneda (Sigla);

-- Crear tabla cambiomoneda
CREATE TABLE cambiomoneda
(
    idMoneda INT       NOT NULL,
    Fecha    TIMESTAMP NOT NULL,
    Cambio   FLOAT     NOT NULL,
    PRIMARY KEY (idMoneda, Fecha),
    CONSTRAINT fkCambioMoneda_IdMoneda FOREIGN KEY (idMoneda)
        REFERENCES moneda (id) ON DELETE CASCADE
);
CREATE INDEX ixCambioMoneda ON cambiomoneda (idMoneda, Fecha);

-- Crar tabla pais
CREATE TABLE pais
(
    id          SERIAL PRIMARY KEY,
    Pais        VARCHAR(50) NOT NULL,
    CodigoAlfa2 VARCHAR(5),
    CodigoAlfa3 VARCHAR(5),
    IdMoneda    INT,
    Mapa        BYTEA,
    Bandera     BYTEA
);
CREATE INDEX ixPais ON pais (Pais);


ALTER TABLE pais
    ADD CONSTRAINT fkPais_IdMoneda FOREIGN KEY (IdMoneda)
        REFERENCES moneda (id) ON DELETE SET NULL;
CREATE INDEX fkPais_IdMoneda ON pais (IdMoneda);