# Proyecto SQL - Base de datos Shakila

## Objetivo del proyecto
El objetivo de este proyecto es resolver un conjunto de consultas SQL sobre la base de datos **Shakila** (modelo tipico de alquiler de peliculas) y documentar el proceso realizado para comprender su estructura (tablas y relaciones) y ejecutar correctamente cada enunciado.

## Archivos incluidos en el repositorio
1. `README.md`: pasos del proyecto y analisis realizado.
2. `Shakila.png`: esquema/diagrama del modelo de datos (tablas y claves).
3. `BBDD_Proyecto_shakila_sinuser_database.sql`: script SQL para crear/cargar la base de datos Shakila (sin usuario).
4. `Consultas_ProyectiFinal.sql`: archivo con las consultas resueltas (cada una identificada por numero y enunciado como comentario).

## Pasos seguidos durante el proyecto
1. Descargue la base de datos `BBDD_Proyecto_shakila_sinuser_database.sql` proporcionada para el curso.
2. Importe ese script en una base de datos funcional usando **DBeaver**.
3. A partir de la base ya importada, genere el diagrama/esquema para visualizar mejor las **tables** y sus **keys** y poder relacionarlas con claridad. El resultado se exporto en `Shakila.png`.
4. Con el modelo de datos visualizado, fui resolviendo los enunciados propuestos siguiendo los **prompts** indicados en el curso.
5. A cada consulta le asigne su **numero** correspondiente y respete la estructura de documentacion en el archivo final.
6. Finalmente, guarde todas las consultas resueltas en `Consultas_ProyectiFinal.sql` en formato SQL.

## Analisis de la base de datos y enfoque de las consultas
El modelo Shakila se organiza principalmente alrededor de entidades y relaciones como:
- **Peliculas** (`film`) y su informacion de idioma/clasificacion (`language`, `rating`, etc.).
- **Actores** (`actor`) y la relacion N:N con peliculas mediante `film_actor`.
- **Categorias** (`category`) y su relacion con peliculas mediante `film_category`.
- **Inventario** (`inventory`) como puente entre peliculas y unidades disponibles.
- **Alquileres** (`rental`) y su **pago** (`payment`), lo que permite obtener estadisticas de ingresos, duracion de alquiler, etc.
- **Clientes** (`customer`) y su relacion con **alquileres** y pagos.
- **Tiendas y personal** (`store`, `staff`) para consultas que relacionan trabajadores con sedes.
- **Geolocalizacion** (`address`, `city`, `country`) para consultas que implican direcciones o procedencia.

Para resolver los enunciados se aplicaron tecnicas habituales de SQL, como:
- `JOIN` entre tablas relacionadas (incluyendo tablas puente como `film_actor` y `film_category`).
- Funciones de agregacion (`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`) y agrupaciones (`GROUP BY`).
- Filtros sobre agregados con `HAVING` (cuando el criterio depende de resultados agregados).
- Subconsultas y comparaciones con valores calculados (por ejemplo, usando maximos/minimos o exclusiones).
- Ordenacion (`ORDER BY`) y casos que requieren seleccionar solo ciertos registros (por fechas o limites).

## Requisitos para la correccion (importante)
Este repositorio debe estar publicado como **publico** hasta la finalizacion del curso para poder realizar la correccion.

