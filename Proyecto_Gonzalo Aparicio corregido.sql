-- 1. Crea el esquema de la BBDD. 
	-- Ver pestaña Public en "Proyecto_Gonzalo" > "Esquemas"

-- 2. Muestra los nombres de todas las películas con una clasificación por edades de ‘Rʼ.
select "title" as "Título Película", "rating" as "Clasificación"
from "film" 
where "rating" = 'R';

-- 3. Encuentra los nombres de los actores que tengan un “actor_idˮ entre 30 y 40.
select "actor_id" as "ID Actor", concat("first_name", ' ', "last_name") as "Nombre y apellido actor"
from "actor"
where "actor_id" between 30 and 40; 

--4. Obtén las películas cuyo idioma coincide con el idioma original.
select "title" as "Título",  "language_id" as "Lengua", "original_language_id" as "Lengua Original"
from "film"
where "language_id" = "original_language_id";
--En este caso, no hay ninguna coincidencia, dado que el campo de "original_language_id" está vacío

-- 5. Ordena las películas por duración de forma ascendente.
select "title" as "Título", "length" as "Duración"
from "film"
order by "length" asc;

-- 6. Encuentra el nombre y apellido de los actores que tengan ‘Allenʼ en su apellido. 
select concat("first_name", ' ' , "last_name") as "Nombre actor"
from "actor"
where "last_name" in ('ALLEN'); 

-- 7. Encuentra la cantidad total de películas en cada clasificación de la tabla “filmˮ y muestra la clasificación junto con el recuento.
select "rating" as "Categoría", count (*) as "Número Películas"
from "film"
group by "rating";

-- 8. Encuentra el título de todas las películas que son ‘PG-13ʼ o tienen una duración mayor a 3 horas en la tabla film.
select "title" as "Título_Película", "rating" as "Categoría", "length" as "Duración"
from "film"
where "rating" = 'PG-13' 
	or "length" > 3*60
order by "rating";

-- 9. Encuentra la variabilidad de lo que costaría reemplazar las películas.
select variance("replacement_cost") as "Variabilidad"
from "film";

-- 10. Encuentra la mayor y menor duración de una película de nuestra BBDD.
select min("length") as "Duración Mínima", max("length") as "Duración Máxima"
from "film";

-- 11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.
select "amount" as "Precio alquiler", "payment_date" as "Fecha Pago"
from "payment"
order by "payment_date" desc
limit 1
offset 3;

-- 12. Encuentra el título de las películas en la tabla “filmˮ que no sean ni ‘NC-17ʼ ni ‘Gʼ en cuanto a su clasificación.
select "title" as "Título", "rating" as "Categoría"
from "film" 
where "rating" <> 'NC-17' 
	and "rating" <> 'G'
order by "title";

-- 13. Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración.
select "rating" as "Categoría", avg("length") as "Duración Promedio"
from "film"
group by "rating"
order by "Duración Promedio";

-- 14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.
select "title" as "Título", "length" as "Duración"
from "film"
where "length" > 180;

-- 15. ¿Cuánto dinero ha generado en total la empresa?
select sum("amount") as "Dinero Generado"
from "payment";

-- 16. Muestra los 10 clientes con mayor valor de id.
select "customer_id" as "Número Cliente", concat("first_name", ' ' ,  "last_name") as "Nombre y apellido cliente"
from "customer"
order by "customer_id" desc
limit 10;

-- 17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igbyʼ.
select concat("first_name", ' ' , "last_name") as "Nombre y Apellido", "title" as "Título"
from "actor"
full join "film_actor"
	on actor.actor_id = film_actor.actor_id
full join "film"
	on film_actor.film_id = film.film_id
where "title" ='EGG IGBY';

-- 18. Selecciona todos los nombres de las películas únicos.
select distinct "title" as "Título de la película"
from "film"
order by "title";

-- 19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”.
select "title" as "Título de la película", "name" as "Categoría", "length" as "Duración"
from "category"
full join "film_category"
	on category.category_id = film_category.category_id
full join film
	on film_category.film_id = film.film_id
where "name" = 'Comedy'
	and "length" > 180; 

-- 20. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración.
select "name" as " Categoría", round(avg("length"), 2) as "Media duración"
from "category"
full join "film_category"
	on category.category_id = film_category.category_id
full join film
	on film_category.film_id = film.film_id
group by "name"
having avg("length") > 110
order by avg("length");

-- . 21. ¿Cuál es la media de duración del alquiler de las películas?
select avg("return_date" - "rental_date") as "Media duración alquiler"
from "rental"
where return_date is not null;

-- 22. Crea una columna con el nombre y apellidos de todos los actores y actrices.
select concat("first_name", ' ' , "last_name") as "Nombre y apellidos actor"
from "actor";

-- 23. Números de alquiler por día, ordenados por cantidad de alquiler de  forma descendente.
select date("rental_date") as "Día alquiler", count(*) as "Número alquileres"
from "rental"
group by date("rental_date")
order by "Número alquileres" desc;

-- 24. Encuentra las películas con una duración superior al promedio.
select "title" as "Título", "length" as "Duración"
from "film"
where length >
	(select avg("length")
	from  "film");

-- 25. Averigua el número de alquileres registrados por mes.
select extract(month from "rental_date") as "Mes alquiler", count("inventory_id") as "Número alquileres"
from "rental"
group by extract(month from "rental_date")
order by "Mes alquiler";

-- 26. Encuentra el promedio, la desviación estándar y varianza del total pagado.
select round(avg("amount"), 2) as "Promedio total pagado", round(stddev("amount"), 2) as "Desviación estándar total pagado", round(variance("amount"), 2) as "Varianza total pagado"
from "payment";

-- 27. ¿Qué películas se alquilan por encima del precio medio?
select "title" as "Título película", "rental_rate" as " Precio alquiler"
from "film"
where "rental_rate" >
	(select avg("rental_rate")
	from  "film");

-- 28. Muestra el id de los actores que hayan participado en más de 40 películas.
select "actor_id" as "ID actor", count("film_id") as "Total películas"
from "film_actor"
group by "actor_id"
having count("film_id") > 40;

-- 29. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.
select "title" as "Título película", count("inventory_id") as "Número películas"
from "film"
full join "inventory"
	on film.film_id = inventory.film_id
group by "title";

-- 30. Obtener los actores y el número de películas en las que ha actuado.
select concat("first_name", ' ', "last_name") as "Nombre y apellidos actor", count(film.film_id) as "Número de películas"
from "film"
full join "film_actor"
	on film.film_id = film_actor.film_id
full join "actor"
	on film_actor.actor_id = actor.actor_id
group by concat("first_name", ' ', "last_name");

-- 31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.
select "title" as "Título película", concat("first_name", ' ', "last_name") as "Nombre y apellido intérprete"
from "film"
full join "film_actor"
	on film.film_id = film_actor.film_id
full join "actor"
	on film_actor.actor_id = actor.actor_id
order by "title";

-- 32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.
select concat("first_name", ' ', "last_name") as "Nombre y apellido actor", "title" AS "Título película"
from "actor"
left join "film_actor" 
    on actor.actor_id = film_actor.actor_id
left join "film" 
    on film.film_id = film_actor.film_id
order by "Nombre y apellido actor";

-- 33. Obtener todas las películas que tenemos y todos los registros de alquiler.
select "title" as "Título Película", "inventory_id" as "Número Inventario", "store_id" as "Número tienda", inventory.last_update as "Última actualización"
from "film"
full join "inventory"
	on film.film_id = inventory.film_id
order by "title";

-- 34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.
select concat("first_name", ' ', "last_name") as "Nombre y apellido cliente", sum("amount") as "Total gastado"
from "payment"
full join "customer"
	on payment.customer_id = customer.customer_id
group by customer.customer_id
order by sum("amount") desc
limit 5;

-- 35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.
select "first_name", "last_name"
from "actor"
where "first_name" = 'JOHNNY';

-- 36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.
select "first_name" as "Nombre", "last_name" as "Apellido"
from "actor"
where "first_name" = 'JOHNNY';

-- 37. Encuentra el ID del actor más bajo y más alto en la tabla actor.
select min("actor_id") as "ID actor mínimo", max("actor_id") as "ID actor máximo"
from actor;

-- 38. Cuenta cuántos actores hay en la tabla “actor”.
select count("actor_id") as "Número actores"
from "actor";

-- 39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.
select concat("first_name", ' ', "last_name") as "Nombre actor"
from "actor"
order by "last_name" asc;

-- 40. Selecciona las primeras 5 películas de la tabla “film”.
select "title"
from "film"
limit 5;

-- 41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?
select "first_name" as "Nombre actor", count("first_name") as "Recuento nombre actores"
from "actor"
group by "first_name"
order by count("first_name") desc;
-- Los nombres más repetidos son KENNETH, PENELOPE y JULIA, con 4 repeticiones cada uno.

-- 42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.
select "title" as "Título de la película", concat("first_name", ' ', "last_name") as "Nombre cliente"
from "rental"
full join "customer"
	on rental.customer_id = customer.customer_id
full join "inventory"
	on rental.inventory_id = inventory.inventory_id
full join "film"
	on inventory.film_id = film.film_id
order by "title";

-- 43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.
select concat("first_name", ' ', "last_name") as "Nombre cliente", "title" as "Título de la película"
from "rental"
full join "customer"
	on rental.customer_id = customer.customer_id
full join "inventory"
	on rental.inventory_id = inventory.inventory_id
full join "film"
	on inventory.film_id = film.film_id
order by concat("first_name", ' ', "last_name");

-- 44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación.
select * 
from "film"
cross join "category";
-- A mi modo de ver, este tipo de join no aporta valor, dado que cada película tiene su categoría y en este caso, el resultado obtenido es la mezcla de cada título de película con cada uno de las categorías, por lo que el resultado obtenido no es algo con lo que se pueda llevar a cabo un estudio.

-- 45. Encuentra los actores que han participado en películas de la categoría 'Action'.
select concat("first_name", ' ', "last_name") as "Nombre actor", "name" "Categoría"
from "actor"
full join "film_actor"
	on actor.actor_id = film_actor.actor_id
full join "film_category"
	on film_actor.film_id = film_category.film_id
full join "category"
	on film_category.category_id = category.category_id
where "name" = 'Action'
order by concat("first_name", ' ', "last_name");

-- 46. Encuentra todos los actores que no han participado en películas.
select concat("first_name", ' ', "last_name") as "Nombre actor", "title" as "Título película"
from "actor"
full join "film_actor"
	on actor.actor_id = film_actor.actor_id
full join "film"
	on film_actor.film_id = film.film_id
where "title" is null;
-- No hay ningun actor que no haya participado en ninguna película

-- 47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.
select concat("first_name", ' ', "last_name") as "Nombre actor", count("title") as "Número películas"
from "actor"
full join "film_actor"
	on actor.actor_id = film_actor.actor_id
full join "film"
	on film_actor.film_id = film.film_id
group by concat("first_name", ' ', "last_name")
order by concat("first_name", ' ', "last_name")
offset 1;

-- 48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado.
create view actor_numero_peliculas as
select concat("first_name", ' ', "last_name") as "Nombre actor", count("film"."film_id") as "Número películas"
from "actor"
left join "film_actor" 
    on "actor"."actor_id" = "film_actor"."actor_id"
left join "film" 
    on "film_actor"."film_id" = "film"."film_id"
group by "actor"."first_name", "actor"."last_name";

select * 
from actor_numero_peliculas;

-- 49. Calcula el número total de alquileres realizados por cada cliente.
select "customer_id" as "Número cliente", count("rental_id") as "Número alquileres"
from "rental"
group by "customer_id"
order by "customer_id";

-- 50. Calcula la duración total de las películas en la categoría 'Action'.
select sum("length") as "Total duración películas 'Action'"
from "film"
full join "film_category"
	on film.film_id = film_category.film_id
full join "category"
	on film_category.category_id = category.category_id
where "name" = 'Action';

-- 51. Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.
with cliente_rentas_temporal as 
	(select "customer_id" as "Número cliente", count("rental_id") as "Número alquileres"
	from "rental"
	group by "customer_id"
	order by "customer_id")
select "Número cliente", "Número alquileres"
from cliente_rentas_temporal;

-- 52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.
with "peliculas_alquiladas" as (
	select "title" as "Título película", count(inventory.inventory_id) as "Total alquileres"
	from "film"
	full join "inventory"
		on film.film_id = inventory.film_id
	full join "rental"
		on inventory.inventory_id = rental.inventory_id
	group by film.title
	having count(inventory.inventory_id) >= 10
	order by count(inventory.inventory_id))
select "Título película", "Total alquileres"
from "peliculas_alquiladas";

-- 53. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película.
select title as "Título", concat ("first_name", ' ', "last_name") as "Nombre cliente", rental.return_date as "Fecha devolución"
from "film"
full join "inventory"
	on film.film_id = inventory.film_id
full join "rental"
	on inventory.inventory_id = rental.inventory_id
full join "customer"
	on rental.customer_id = customer.customer_id
where concat ("first_name", ' ', "last_name") = 'TAMMY SANDERS'
and rental.return_date is null
order by "title" asc;

-- 54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados alfabéticamente por apellido.
select concat("first_name", ' ', "last_name") as "Nombre actor", count(*) as "Número películas Sci-Fi"
from "actor"
inner join "film_actor" 
    on "actor"."actor_id" = "film_actor"."actor_id"
inner join "film" 
    on "film_actor"."film_id" = "film"."film_id"
inner join "film_category" 
    on "film"."film_id" = "film_category"."film_id"
inner join "category" 
    on "film_category"."category_id" = "category"."category_id"
where "category"."name" = 'Sci-Fi'
group by "actor"."actor_id", "actor"."first_name", "actor"."last_name"
ORDER BY "actor"."last_name" asc;

-- 55. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaper’ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.
select distinct actor.first_name as "Nombre actor", actor.last_name as "Apellido actor"
from "actor"
inner join "film_actor"
	on actor.actor_id = film_actor.actor_id
inner join "film"
	on film_actor.film_id = film.film_id
inner join "inventory"
	on film.film_id = inventory.film_id
inner join "rental"
	on inventory.inventory_id = rental.inventory_id
where "rental_date" >
	(select min(rental_date)
	from rental 
	inner join "inventory"
		on rental.inventory_id = inventory.inventory_id
	inner join "film"
		on inventory.film_id = film.film_id
	where "title" = 'SPARTACUS CHEAPER')
order by actor.last_name asc;

-- 56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’.
select concat("first_name", ' ', "last_name") as "Nombre y apellido actor"
from actor
where actor_id not in
(select actor.actor_id
from "actor"
inner join "film_actor"
	on actor.actor_id = film_actor.actor_id
inner join "film"
	on film_actor.film_id = film.film_id
inner join "film_category"
	on film.film_id = film_category.film_id
inner join "category"
	on film_category.category_id = category.category_id
where category.name = 'Music')
order by "first_name";

-- 57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.
select "title" as "Título película", "rental_duration" as "Duración alquiler"
from "film"
full join "inventory"
	on film.film_id = inventory.film_id
full join "rental"
	on inventory.inventory_id = rental.inventory_id
full join "customer"
	on rental.customer_id = customer.customer_id
where "rental_duration" > 8;
-- En esta base de datos, no hay ninguna película que se haya alquilado 8 días o más. 

-- 58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’.
select "title" as "Título película", "name" as "Categoría"
from "film"
full join "film_category"
	on film.film_id = film_category.film_id
full join "category"
	on film_category.category_id = category.category_id
where "name" = 'Animation'
order by "title";

-- 59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena los resultados alfabéticamente por título de película.
select "title" as "Título película", "length" as "Duración película"
from  "film"
where "length" = 
	(select "length"
	from  "film"
	where "title" = 'DANCING FEVER')
order by "title" asc;

-- 60. Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido.
select concat("first_name", ' ', "last_name") as "Nombre y apellido cliente", count(distinct film_id) as "Número películas"
from rental 
inner join inventory 
	on rental.inventory_id = inventory.inventory_id
inner join customer 
	on rental.customer_id = customer.customer_id
group by customer.customer_id
having count(distinct film_id) >= 7
order by "last_name" asc;

-- 61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.
select "name" as "Categoría", count(category.category_id) as "Recuento alquileres"
from "category"
full join "film_category"
	on category.category_id = film_category.category_id
full join "film"
	on film_category.film_id = film.film_id
full join "inventory"
	on film.film_id = inventory.film_id 
full join "rental"
	on inventory.inventory_id = rental.inventory_id
group by category.category_id
order by "name";
	
--62. Encuentra el número de películas por categoría estrenadas en 2006.
select category.category_id as "Categoría", count(category.category_id) as "Núnmero películas"
from "film"
full join "film_category"
	on film.film_id = film_category.film_id
full join "category"
	on film_category.category_id = category.category_id
where "release_year" = 2006
group by category.category_id
order by category.category_id;

--63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.
select staff.staff_id as "Número empleado", concat("first_name", ' ', "last_name") as "Nombre y apellido empleado", store.store_id as "Número de tienda"
from "staff"
cross join "store";

-- 64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad de películas alquiladas.
select customer.customer_id as "Número de cliente", concat("first_name", ' ', "last_name") as "Nombre y apellido cliente", count(film_id) as "Número películas"
from rental 
inner join inventory
	on rental.inventory_id = inventory.inventory_id
inner join customer 
	on rental.customer_id = customer.customer_id
group by customer.customer_id
order by customer.customer_id;


