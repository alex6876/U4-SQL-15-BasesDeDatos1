# Gestion de Torneos de Esports, Equipos, Jugadores, Partidos y Estadisticas en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de gestion de competencias de videojuegos y esports que administra videojuegos, torneos, equipos, inscripciones de equipos, jugadores, plantillas por torneo, partidos y estadisticas de rendimiento por jugador.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `esports_torneos_3fn` y de sus 8 tablas (`Videojuegos`, `Torneo`, `Equipo`, `Inscripcion_Equipo`, `Jugador`, `Plantilla`, `Partido` y `Estadistica_Jugador`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre titulos competitivos, torneos, organizaciones deportivas, inscripciones, convocatorias de plantilla, enfrentamientos y metricas de partida.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de estadisticas de jugadores y resultados de partidos, y eliminacion puntual de registros en `Plantilla` manteniendo la coherencia del modelo.

## Objetivo del Repositorio

Servir como respaldo y guia practica de implementacion SQL y manipulacion de datos sobre un modelo relacional normalizado en 3FN listo para ejecutarse y verificarse en un motor SQL.



<img width="331" height="73" alt="image" src="https://github.com/user-attachments/assets/1da59419-a60e-4cd6-a0d6-f25f5b6d843d" />
