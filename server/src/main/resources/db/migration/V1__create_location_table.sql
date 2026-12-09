CREATE TABLE location (
    id                      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    provider                VARCHAR(20) NOT NULL,
    provider_location_id    VARCHAR(50) NOT NULL,
    name                    VARCHAR(255) NOT NULL,
    latitude   DOUBLE PRECISION NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude  DOUBLE PRECISION NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    UNIQUE (provider, provider_location_id)
);