CREATE TABLE tickets (
                         id          UUID         PRIMARY KEY,
                         title       VARCHAR(200) NOT NULL,
                         description TEXT         NOT NULL,
                         status      VARCHAR(20)  NOT NULL,
                         created_at  TIMESTAMPTZ  NOT NULL,
                         updated_at  TIMESTAMPTZ  NOT NULL,
                         CONSTRAINT chk_tickets_status
                             CHECK (status IN ('OPEN', 'IN_PROGRESS', 'RESOLVED', 'CLOSED'))
);