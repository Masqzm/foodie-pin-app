CREATE TABLE pin (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id         BIGINT NOT NULL REFERENCES app_user (id) ON DELETE CASCADE,
    location_id     BIGINT NOT NULL REFERENCES location (id),
    status          VARCHAR(12) NOT NULL DEFAULT 'TO_CHECKOUT',
    rating          SMALLINT DEFAULT NULL,
    notes           TEXT DEFAULT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    visited_on      DATE DEFAULT NULL,
    CONSTRAINT chk_pin_status CHECK (status IN ('TO_CHECKOUT', 'VISITED')),
    CONSTRAINT chk_pin_rating CHECK (rating IS NULL OR rating BETWEEN 1 AND 5)
);

CREATE INDEX idx_pin_user_id ON pin (user_id);