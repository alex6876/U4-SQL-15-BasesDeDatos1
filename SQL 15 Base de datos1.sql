CREATE DATABASE IF NOT EXISTS esports_torneos_3fn;
USE esports_torneos_3fn;

CREATE TABLE Videojuegos (
    id_codigo_videojuego VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    genero VARCHAR(60) NOT NULL,
    desarrollador VARCHAR(100) NOT NULL,
    plataforma VARCHAR(80) NOT NULL
);

CREATE TABLE Torneo (
    id_Torneo VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    id_codigo_videojuego VARCHAR(30) NOT NULL,
    CONSTRAINT fk_torneo_videojuego
        FOREIGN KEY (id_codigo_videojuego) REFERENCES Videojuegos(id_codigo_videojuego)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Equipo (
    id_Equipo VARCHAR(30) PRIMARY KEY,
    tag VARCHAR(30) NOT NULL UNIQUE,
    razon_social VARCHAR(120) NOT NULL,
    pais_origen VARCHAR(80) NOT NULL,
    fecha_fundacion DATE NOT NULL
);

CREATE TABLE Inscripcion_Equipo (
    id_Torneo VARCHAR(30) NOT NULL,
    id_Equipo VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_Torneo, id_Equipo),
    CONSTRAINT fk_inscripcion_torneo
        FOREIGN KEY (id_Torneo) REFERENCES Torneo(id_Torneo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_inscripcion_equipo
        FOREIGN KEY (id_Equipo) REFERENCES Equipo(id_Equipo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Jugador (
    id_Jugador VARCHAR(30) PRIMARY KEY,
    nickname VARCHAR(60) NOT NULL UNIQUE,
    nombre_real VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(80) NOT NULL,
    id_Equipo VARCHAR(30) NOT NULL,
    CONSTRAINT fk_jugador_equipo
        FOREIGN KEY (id_Equipo) REFERENCES Equipo(id_Equipo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Plantilla (
    id_Torneo VARCHAR(30) NOT NULL,
    id_Equipo VARCHAR(30) NOT NULL,
    id_Jugador VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_Torneo, id_Equipo, id_Jugador),
    CONSTRAINT fk_plantilla_inscripcion
        FOREIGN KEY (id_Torneo, id_Equipo) REFERENCES Inscripcion_Equipo(id_Torneo, id_Equipo)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_plantilla_jugador
        FOREIGN KEY (id_Jugador) REFERENCES Jugador(id_Jugador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Partido (
    id_Partido VARCHAR(30) PRIMARY KEY,
    id_Torneo VARCHAR(30) NOT NULL,
    fecha_y_hora DATETIME NOT NULL,
    id_equipo1 VARCHAR(30) NOT NULL,
    id_equipo2 VARCHAR(30) NOT NULL,
    mapa_set_equipo1 VARCHAR(80),
    mapa_set_equipo2 VARCHAR(80),
    CONSTRAINT fk_partido_torneo
        FOREIGN KEY (id_Torneo) REFERENCES Torneo(id_Torneo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_partido_equipo1
        FOREIGN KEY (id_equipo1) REFERENCES Equipo(id_Equipo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_partido_equipo2
        FOREIGN KEY (id_equipo2) REFERENCES Equipo(id_Equipo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Estadistica_Jugador (
    id_Jugador VARCHAR(30) NOT NULL,
    id_Partido VARCHAR(30) NOT NULL,
    muertes INT NOT NULL,
    bajas INT NOT NULL,
    dano_total INT NOT NULL,
    asistencia INT NOT NULL,
    PRIMARY KEY (id_Jugador, id_Partido),
    CONSTRAINT fk_estadistica_jugador
        FOREIGN KEY (id_Jugador) REFERENCES Jugador(id_Jugador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_estadistica_partido
        FOREIGN KEY (id_Partido) REFERENCES Partido(id_Partido)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Videojuegos (id_codigo_videojuego, nombre, genero, desarrollador, plataforma) VALUES
    ('VG-01', 'Valorant', 'Shooter tactico', 'Riot Games', 'PC'),
    ('VG-02', 'Rocket League', 'Deportes vehiculos', 'Psyonix', 'PC / Consola');

INSERT INTO Torneo (id_Torneo, nombre, fecha_inicio, fecha_fin, id_codigo_videojuego) VALUES
    ('TRN-10', 'Copa Cono Sur', '2026-11-10', '2026-11-25', 'VG-01'),
    ('TRN-20', 'Liga Andina', '2026-12-01', '2026-12-18', 'VG-02');

INSERT INTO Equipo (id_Equipo, tag, razon_social, pais_origen, fecha_fundacion) VALUES
    ('EQ-01', 'KRU', 'KRUEsports Latam SA', 'Argentina', '2020-10-15'),
    ('EQ-02', 'LEV', 'Leviatan Esports SpA', 'Chile', '2020-01-01');

INSERT INTO Inscripcion_Equipo (id_Torneo, id_Equipo) VALUES
    ('TRN-10', 'EQ-01'),
    ('TRN-10', 'EQ-02'),
    ('TRN-20', 'EQ-01');

INSERT INTO Jugador (id_Jugador, nickname, nombre_real, nacionalidad, id_Equipo) VALUES
    ('JUG-1', 'Keznit', 'Angelo Mori', 'Chile', 'EQ-01'),
    ('JUG-2', 'aspas', 'Erick Santos', 'Brasil', 'EQ-02');

INSERT INTO Plantilla (id_Torneo, id_Equipo, id_Jugador) VALUES
    ('TRN-10', 'EQ-01', 'JUG-1'),
    ('TRN-10', 'EQ-02', 'JUG-2');

INSERT INTO Partido (id_Partido, id_Torneo, fecha_y_hora, id_equipo1, id_equipo2, mapa_set_equipo1, mapa_set_equipo2) VALUES
    ('PRT-100', 'TRN-10', '2026-11-12 18:00:00', 'EQ-01', 'EQ-02', 'Ascent (13-9)', 'Haven (11-13)'),
    ('PRT-101', 'TRN-20', '2026-12-03 20:30:00', 'EQ-01', 'EQ-02', 'DFH Stadium (3-2)', 'Mannfield (1-4)');

INSERT INTO Estadistica_Jugador (id_Jugador, id_Partido, muertes, bajas, dano_total, asistencia) VALUES
    ('JUG-1', 'PRT-100', 14, 22, 24500, 6),
    ('JUG-2', 'PRT-100', 16, 19, 21800, 5);

SELECT * FROM Videojuegos;

SELECT
    id_Partido AS partido,
    id_Torneo AS torneo,
    fecha_y_hora AS fecha_hora,
    mapa_set_equipo1 AS resultado_eq1,
    mapa_set_equipo2 AS resultado_eq2
FROM Partido;

SELECT DISTINCT pais_origen
FROM Equipo;

SELECT id_Jugador, id_Partido, bajas, muertes, asistencia, dano_total
FROM Estadistica_Jugador
WHERE bajas >= 15 AND dano_total >= 20000;

SELECT id_Jugador, nickname, nombre_real, nacionalidad
FROM Jugador
WHERE nacionalidad LIKE '%Chile%';

SELECT id_Partido, mapa_set_equipo1, mapa_set_equipo2
FROM Partido
WHERE mapa_set_equipo1 IS NOT NULL;

SELECT id_Jugador, id_Partido, bajas, dano_total
FROM Estadistica_Jugador
ORDER BY bajas DESC, dano_total DESC;

SELECT id_Torneo, nombre, fecha_inicio, fecha_fin
FROM Torneo
ORDER BY fecha_inicio ASC;

UPDATE Estadistica_Jugador
SET bajas = 24, dano_total = 26100
WHERE id_Jugador = 'JUG-1' AND id_Partido = 'PRT-100';

UPDATE Partido
SET mapa_set_equipo2 = 'Haven (13-11)'
WHERE id_Partido = 'PRT-100';

DELETE FROM Plantilla
WHERE id_Torneo = 'TRN-10' AND id_Equipo = 'EQ-02' AND id_Jugador = 'JUG-2';