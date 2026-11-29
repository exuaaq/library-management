-- Library management: database schema and sample data (MySQL)
-- Usage:  mysql -u root -p < database/database.sql

CREATE DATABASE IF NOT EXISTS biblioteka;
USE biblioteka;

-- Libraries
CREATE TABLE IF NOT EXISTS biblioteka (
    id_biblioteka INT NOT NULL,
    naziv         VARCHAR(30),
    adresa        VARCHAR(30),
    telefon       VARCHAR(30),
    PRIMARY KEY (id_biblioteka)
);

-- Member cards: one row per borrowed book (member, book, dates, library)
CREATE TABLE IF NOT EXISTS kartica (
    id_kartica    INT NOT NULL,
    ime           VARCHAR(30),
    prezime       VARCHAR(30),
    adresa        VARCHAR(30),
    datumd        VARCHAR(30),   -- date borrowed (free text, e.g. 24/7/2025)
    datumv        VARCHAR(30),   -- date returned (free text)
    naziv         VARCHAR(30),   -- book title
    pisac         VARCHAR(30),   -- book author
    id_biblioteka INT NOT NULL,
    PRIMARY KEY (id_kartica),
    FOREIGN KEY (id_biblioteka) REFERENCES biblioteka (id_biblioteka)
);

-- Sample data (a library must exist before cards can reference it)
INSERT INTO biblioteka (id_biblioteka, naziv, adresa, telefon) VALUES
    (1, 'Gradska biblioteka', 'Glavna 1', '032123456'),
    (2, 'Univerzitetska biblioteka', 'Fakultetska 5', '032654321');

INSERT INTO kartica (id_kartica, ime, prezime, adresa, datumd, datumv, naziv, pisac, id_biblioteka) VALUES
    (1, 'Amir', 'Hodzic', 'Zenica', '2025-10-01', '2025-10-15', 'Na Drini cuprija', 'Ivo Andric', 1),
    (2, 'Lejla', 'Kovac', 'Visoko', '2025-10-03', '2025-10-17', 'Dervis i smrt', 'Mesa Selimovic', 2);
