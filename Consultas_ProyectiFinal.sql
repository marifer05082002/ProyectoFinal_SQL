--#1 
CREATE SCHEMA IF NOT EXISTS public;

-- 2. Muestra los nombres de todas las películas con una clasificación por edades de ‘R’
select "title" 
FROM film
WHERE rating = 'R';

-- 3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.

select "actor_id","first_name", "last_name"
from actor a 
where a.actor_id >=30 and a.actor_id <=40;

--2da opcion

SELECT first_name, last_name
FROM actor
WHERE actor_id BETWEEN 30 AND 40;

-- 4. Obtén las películas cuyo idioma coincide con el idioma original.
select "title"
from film f
where f.language_id = f.original_language_id ;

--original_language is null

-- 5. Ordena las películas por duración de forma ascendente.

select "title", "length"
from film
order by "length" asc;

-- 6. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido.
select concat("first_name",' ', "last_name") as "Actor_name" 
from actor a 
where "last_name" = 'ALLEN';

--2ND OPTION

SELECT first_name, last_name
FROM actor
WHERE last_name ILIKE '%Allen%';

-- 7.  Encuentra la cantidad total de películas en cada clasificación de la tabla
--“film” y muestra la clasificación junto con el recuento.

select "rating", count(f.rating)
from film f 
group by f.rating ;

--2nd option

SELECT rating, COUNT(*) AS total_peliculas
FROM film
GROUP BY rating
ORDER BY rating;

-- 8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una
--duración mayor a 3 horas en la tabla film.

select f.title, f.rating , f.length 
from film f
where f.rating = 'PG-13' or f.length > 180;

--9.  Encuentra la variabilidad de lo que costaría reemplazar las películas.

select variance(f.replacement_cost ) as "variability_replacement_cost"
from film f;

-- 10. Encuentra la mayor y menor duración de una película de nuestra BBDD.

select MAX(f.length ), MIN(f.length )
from film f; 

-- 11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día
select p.amount , p.payment_date  
from payment p 
order by p.payment_date desc
OFFSET 1
limit 1; 


SELECT p.amount
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
ORDER BY r.rental_date DESC
OFFSET 1
LIMIT 1;

-- 12.  Encuentra el título de las películas en la tabla “film” que no sean 
--ni ‘NC17’ ni ‘G’ en cuanto a su clasificación.

select "title", "rating"  
from film f 
where "rating" not in ('NC-17', 'G');

-- 13. Encuentra el promedio de duración de las películas para cada
--clasificación de la tabla film y muestra la clasificación junto con el
--promedio de duración.
SELECT "rating", avg("length") AS "promedio_peliculas"
FROM film
GROUP BY "rating";

-- 14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.

select f.title, f.length 
from film f 
where f.length >180;

-- 15. ¿Cuánto dinero ha generado en total la empresa?

select SUM(p.amount ) as "Dinero_Generado_Total"
from payment p ;

-- 16. Muestra los 10 clientes con mayor valor de id.

select c.customer_id, c.first_name, c.last_name 
from customer c 
order by c.customer_id desc
limit 10;

--17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.

select f.title, a.first_name  
from film f 
join film_actor fa on f.film_id = fa.film_id
join actor a on a.actor_id = fa.actor_id 
where f.title = 'EGG IGBY';


SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'EGG IGBY';

select f.title, fa.actor_id 
from film f 
join film_actor fa on f.film_id = fa.film_id
where f.title = 'EGG IGBY';

-- 18. Selecciona todos los nombres de las películas únicos.

select distinct f.title 
from film f;

-- 19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”.
select f.title, f.length , c."name" 
from film f 
join film_category fc on f.film_id = fc.film_id 
join category c  on fc.category_id = c.category_id 
where f.length >180 and c.name = 'Comedy';

-- 20. . Encuentra las categorías de películas que tienen un promedio de
--duración superior a 110 minutos y muestra el nombre de la categoría
--junto con el promedio de duración.

select AVG(f.length) as "promedio" , c."name" 
from category c 
join film_category fc on fc.category_id = c.category_id 
join film f  on f.film_id = fc.film_id 
group by c."name" 
having avg(f.length) >110 
order by promedio asc;

select  c."name", AVG(f.length )
from category c 
join film_category fc on fc.category_id = c.category_id 
join film f  on f.film_id = fc.film_id 
group by c."name" 
having avg(f.length) >110;

--21. ¿Cuál es la media de duración del alquiler de las películas?

select avg(f.rental_duration)
from film f;

-- 22. Crea una columna con el nombre y apellidos de todos los actores y actrices.

select concat(a.first_name, ' ', a.last_name ) as "nombre_actores" 
from actor a;

SELECT actor_id,
       first_name || ' ' || last_name AS nombre_completo
FROM actor;

-- 23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.

select count(r.rental_id ), date(r.rental_date)
from rental r
group by date(r.rental_date) 
order by count(r.rental_id ) desc;

SELECT DATE(rental_date) AS dia,
       COUNT(*) AS numero_alquileres
FROM rental
GROUP BY DATE(rental_date)
ORDER BY numero_alquileres DESC;

--24.  Encuentra las películas con una duración superior al promedio.

select AVG(f.length )
from film f ;

select f.title, f.length 
from film f 
where f.length > 115.272;

SELECT f.title, f.length
FROM film f
WHERE length > (
    SELECT AVG(length)
    FROM film
)
ORDER BY length DESC;

-- 25. Averigua el número de alquileres registrados por mes.

select count(r.rental_id )as "numero_alquileres", extract (month from r.rental_date) as "mes"
from rental r
group by "mes"
order by "numero_alquileres" desc;


SELECT EXTRACT(YEAR FROM rental_date) AS anio,
       EXTRACT(MONTH FROM rental_date) AS mes,
       COUNT(*) AS numero_alquileres
FROM rental
GROUP BY EXTRACT(YEAR FROM rental_date), EXTRACT(MONTH FROM rental_date)
ORDER BY anio, mes;

-- 26. Encuentra el promedio, la desviación estándar y varianza del total pagado.

select AVG(amount) as "promedio", stddev(amount) as "des_estandar", variance(amount) as "variance"
from payment;


-- 27. ¿Qué películas se alquilan por encima del precio medio?

SELECT f.title, p.amount 
FROM film f
join inventory i on f.film_id = i.film_id 
join rental r  on i.inventory_id = r.inventory_id
join payment p  on r.rental_id = p.rental_id 
WHERE p.amount  > (
    SELECT AVG(p.amount)
    FROM payment p 
)
ORDER BY p.amount DESC;

--2nd option 
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
)
ORDER BY rental_rate DESC;

-- 28. Muestra el id de los actores que hayan participado en más de 40 películas.

select fa.actor_id, count(distinct fa.film_id) as "numero_pelis"
from film_actor fa 
group by fa.actor_id
having count(distinct fa.film_id) > 40
order by "numero_pelis" desc;

SELECT actor_id,
       COUNT(film_id) AS total_peliculas
FROM film_actor
GROUP BY actor_id
HAVING COUNT(film_id) > 40
ORDER BY total_peliculas DESC;

-- 29.  Obtener todas las películas y, si están disponibles en el inventario,
--mostrar la cantidad disponible.

 select f.title, f.film_id, count(i.inventory_id) as "total_inventario" 
 from film f 
 join inventory i on f.film_id = i.film_id
 group by f.title, f.film_id 
 order by "total_inventario" desc ;

 --with left join to show all the movies
 SELECT f.film_id,
       f.title,
       COUNT(i.inventory_id) AS cantidad_disponible
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
GROUP BY f.film_id, f.title
ORDER BY cantidad_disponible desc;

-- 30. Obtener los actores y el número de películas en las que ha actuado.

select fa.actor_id, concat(a.first_name ,' ', a.last_name ) as "actor_name", count(distinct fa.film_id) as "numero_pelis"
from film_actor fa 
join actor a on fa.actor_id = a.actor_id 
group by fa.actor_id, actor_name 
order by "numero_pelis" desc;

SELECT a.actor_id,
       a.first_name,
       a.last_name,
       COUNT(fa.film_id) AS numero_peliculas
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY numero_peliculas DESC;

-- 31. Obtener todas las películas y mostrar los actores que han actuado en
--ellas, incluso si algunas películas no tienen actores asociados.

SELECT f.film_id,
       f.title,
       a.actor_id,
       a.first_name,
       a.last_name
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
LEFT JOIN actor a ON fa.actor_id = a.actor_id
ORDER BY f.film_id, a.actor_id;

-- 32. Obtener todos los actores y mostrar las películas en las que han
--actuado, incluso si algunos actores no han actuado en ninguna película.

SELECT a.actor_id,
       a.first_name,
       a.last_name, 
       f.film_id,
       f.title 
FROM film_actor fa 
LEFT JOIN actor a ON fa.actor_id = a.actor_id
LEFT JOIN film f  ON fa.film_id = f.film_id
ORDER BY  a.actor_id, f.film_id;

-- 33. Obtener todas las películas que tenemos y todos los registros de alquiler.


select i.film_id, r.rental_id 
from inventory i 
left join rental r on i.inventory_id = r.inventory_id;

SELECT f.film_id,
       f.title,
       r.rental_id,
       r.rental_date,
       r.return_date,
       r.customer_id
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
ORDER BY f.film_id, r.rental_date;

--34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

select c.first_name, c.last_name, p.amount 
from customer c 
left join payment p on c.customer_id = p.customer_id
order by p.amount desc;


select c.first_name, c.last_name, sum(p.amount) as "total_gastado"
from customer c 
left join payment p on c.customer_id = p.customer_id
group by c.customer_id 
order by total_gastado desc
limit 5;

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(p.amount) AS total_gastado
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_gastado DESC
LIMIT 5;

-- 35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.

select a.first_name, a.last_name  
from actor a 
where a.first_name = 'JOHNNY';

--36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.
select a.first_name as nombre, a.last_name  as apellido 
from actor a ;

-- 37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

SELECT MIN(actor_id) AS actor_id_mas_bajo,
       MAX(actor_id) AS actor_id_mas_alto
FROM actor;

-- 38. Cuenta cuántos actores hay en la tabla “actor”.

select count(a.actor_id )
from actor a;

-- 39. . Selecciona todos los actores y ordénalos por apellido en orde ascendente.

select a.last_name 
from actor a 
order by a.last_name asc ;

-- 40. Selecciona las primeras 5 películas de la tabla “film”

select f.film_id ,f.title 
from film f
limit 5;

-- 41.  Agrupa los actores por su nombre y cuenta cuántos actores tienen el
--mismo nombre. ¿Cuál es el nombre más repetido?

select a.first_name , count(a.first_name )
from actor a 
group by a.first_name;

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.

select r.rental_id, concat(c.first_name, ' ', c.last_name) as nombre_completo
from rental r 
left join customer c on r.customer_id = c.customer_id;

-- 43. Muestra todos los clientes y sus alquileres si existen, incluyendo
--aquellos que no tienen alquileres.


select concat(c.first_name, ' ', c.last_name) as nombre_completo, r.rental_id
from customer c 
left join rental r  on r.customer_id = c.customer_id
order by r.rental_id desc;

-- 44.  Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor
--esta consulta? ¿Por qué? Deja después de la consulta la contestación.

select *
from film f 
cross join category c;

-- Contestación:
-- Esta consulta normalmente no aporta mucho valor analítico directo,
-- porque combina cada película con todas las categorías posibles,
-- aunque no pertenezca realmente a ellas.
-- Solo sería útil si quieres generar todas las combinaciones posibles
-- entre ambas tablas para pruebas, simulaciones o análisis teóricos.
-- En un caso real, lo correcto suele ser usar film_category.

--45. Encuentra los actores que han participado en películas de la categoría 'Action'

select concat(a.first_name, ' ', a.last_name ) as nombre_completo, c."name" 
from actor a 
join film_actor fa on a.actor_id = fa.actor_id
join film f on fa.film_id = f.film_id
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name =  'Action';

-- 46. Encuentra todos los actores que no han participado en películas.

select concat(a.first_name, ' ', a.last_name ) as nombre_completo
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
where fa.film_id is null ;

SELECT a.actor_id,
       a.first_name,
       a.last_name
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
WHERE fa.film_id IS NULL;

-- 47. Selecciona el nombre de los actores y la cantidad de películas en las
--que han participado.

select concat(a.first_name, ' ', a.last_name ) as nombre_completo, count(fa.film_id )
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id
group by nombre_completo;


--48.  Crea una vista llamada “actor_num_peliculas” que muestre los nombres
--de los actores y el número de películas en las que han participado.

create view actor_num_peliculas as 
select concat(a.first_name, ' ', a.last_name ) as nombre_completo, count(fa.film_id )
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id
group by nombre_completo;


CREATE VIEW actor_num_peliculass AS
SELECT CONCAT(a.first_name, ' ', a.last_name) AS nombre_completo,
       COUNT(fa.film_id)
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY nombre_completo;

-- 49.  Calcula el número total de alquileres realizados por cada cliente.

select concat(c.first_name, ' ', c.last_name) as nombre_completo, count(r.rental_id)
from customer c 
left join rental r  on r.customer_id = c.customer_id
group by nombre_completo ;

-- 50. Calcula la duración total de las películas en la categoría 'Action'.

select f.title, f.length, c."name" 
from film f 
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name = 'Action';

-- 51. Crea una tabla temporal llamada “cliente_rentas_temporal” para
--almacenar el total de alquileres por cliente.
 
create temp table cliente_rentas_temporal as
select concat(c.first_name, ' ', c.last_name) as nombre_completo, count(r.rental_id)
from customer c 
left join rental r  on r.customer_id = c.customer_id
group by nombre_completo;

SELECT *
FROM cliente_rentas_temporal;

--52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las
--películas que han sido alquiladas al menos 10 veces.

create temp table peliculas_alquiladas as
select f.title, count(r.rental_id ) as cantidad_alquiladas
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by f.title
having count(r.rental_id )> 10
order by cantidad_alquiladas asc;


select *
from peliculas_alquiladas;

--53.Encuentra el título de las películas que han sido alquiladas por el cliente
--con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena
--los resultados alfabéticamente por título de película.

select distinct f.title 
from customer c 
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
join film f on i.film_id = f.film_id
where c.first_name = 'TAMMY' and c.last_name = 'SANDERS' and r.return_date is null
order by f.title asc;

--54. Encuentra los nombres de los actores que han actuado en al menos una
--película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados
--alfabéticamente por apellido.

select concat(a.first_name, ' ', a.last_name ) as nombre_completo
from actor a 
join film_actor fa on a.actor_id = fa.actor_id
join film f on fa.film_id = f.film_id
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name =  'Sci-Fi'
order by nombre_completo asc;

--55. Encuentra el nombre y apellido de los actores que han actuado en
--películas que se alquilaron después de que la película ‘Spartacus
--Cheaper’ se alquilara por primera vez. Ordena los resultados
--alfabéticamente por apellido.

select concat(a.first_name , ' ', a.last_name ) as nombre_completo, r.rental_date 
from film f 
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id 
join film_actor fa on f.film_id = fa.film_id
join actor a on fa.actor_id = a.actor_id
where r.rental_date > (
	select MIN(r2.rental_date)
	from film f2 
	join inventory i2 on f2.film_id = i2.film_id
	join rental r2 on i.inventory_id = r2.inventory_id
	where f2.title = 'SPARTACUS CHEAPER'
)
order by nombre_completo asc ;

-- 56.  Encuentra el nombre y apellido de los actores que no han actuado en
--ninguna película de la categoría ‘Music’.

select distinct concat(a.first_name , ' ', a.last_name ) as nombre_completo
from actor a 
where a.actor_id not in (
	select fa.actor_id
	from film_actor fa 
	join film_category fc on fa.film_id = fc.film_id
	join category c on fc.category_id = c.category_id
	where c.name = 'Music')
order by nombre_completo asc;

SELECT a.first_name,
       a.last_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor fa
    JOIN film_category fc ON fa.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Music'
)
ORDER BY a.first_name ASC;

-- 57. . Encuentra el título de todas las películas que fueron alquiladas por más
--de 8 días.

select (r.return_date - r.rental_date) as days_rented
from rental r;

select distinct f.title, (r.return_date - r.rental_date) as days_rented
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
where r.return_date IS NOT NULL
  and (r.return_date - r.rental_date) > INTERVAL '8 days'
order by f.title ASC;

--58. Encuentra el título de todas las películas que son de la misma categoría
--que ‘Animation’.

select f.title, c."name" 
from film f 
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c."name" = 'Animation';

--59. Encuentra los nombres de las películas que tienen la misma duración
--que la película con el título ‘Dancing Fever’. Ordena los resultados
--alfabéticamente por título de película.

select f.title 
from film f 
where f.length = (
	select f2.length 
	from film f2
	where f2.title = 'DANCING FEVER')
order by f.title asc;

--60.  Encuentra los nombres de los clientes que han alquilado al menos 7
--películas distintas. Ordena los resultados alfabéticamente por apellido.


select concat(c.first_name, ' ', c.last_name) as nombre_completo, count(distinct i.film_id)
from customer c
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
group by c.customer_id, nombre_completo
having count(distinct i.film_id) >= 7
order by nombre_completo asc;

-- 61. . Encuentra la cantidad total de películas alquiladas por categoría y
--muestra el nombre de la categoría junto con el recuento de alquileres.

select c."name" , count (distinct r.rental_id ) as numerototal_alquileres
from category c 
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by c."name"
order by numerototal_alquileres desc;

--62. Encuentra el número de películas por categoría estrenadas en 2006.

select c."name" , count(distinct f.film_id ) as numero_pelitotal  
from category c 
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
where f.release_year = 2006
group by c."name" ;

-- 63. Obtén todas las combinaciones posibles de trabajadores con las tiendas
--que tenemos.

select concat(s.first_name , ' ', s.last_name ) as nombre_completo, store.store_id 
from staff s 
cross join store;

--64. Encuentra la cantidad total de películas alquiladas por cada cliente y
--muestra el ID del cliente, su nombre y apellido junto con la cantidad de
--películas alquiladas.

select c.first_name, c.last_name , c.customer_id, count(r.rental_id ) as cantidad_total
from customer c 
join rental r on c.customer_id = r.customer_id
group by c.first_name, c.last_name, c.customer_id
order by cantidad_total desc;




































