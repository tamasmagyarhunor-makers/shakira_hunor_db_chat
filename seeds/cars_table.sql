DROP TABLE IF EXISTS cars;
DROP SEQUENCE IF EXISTS cars_id_seq;

CREATE SEQUENCE IF NOT EXISTS cars_id_seq;
CREATE TABLE cars (
    id SERIAL PRIMARY KEY,
    make VARCHAR(255),
    model VARCHAR(255)
);

INSERT INTO cars (make, model) VALUES
    ('Ford', 'Ka'),
    ('Porsche', '911'),
    ('BMW', 'M4'),
    ('Mini', 'Cooper');