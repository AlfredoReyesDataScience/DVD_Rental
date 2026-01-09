/* ---------------------------------------------------------------------------------
 * --------------------------- DQL - Data Query Languaje ---------------------------
 * by Ivan Alducin
 */


--1. Vamos a seleccionar el nombre y apellido de los actores
 SELECT first_name, last_name FROM dbo.actor; 
	
	

--2. Vamos a seleccionar el nombre completo del actor en una sola columna
SELECT CONCAT(first_name, ' ', last_name) 
AS full_name 
FROM dbo.actor;

	
	

--3. Selecciona los actores que su nombre empieza con "D"
SELECT first_name, last_name 
FROM dbo.actor 
WHERE first_name LIKE 'D%';

	
	

--4. ¿Tenemos algún actor con el mismo nombre?
SELECT first_name, last_name, 
COUNT(*) AS name_count 
FROM dbo.actor 
GROUP BY first_name, last_name 
HAVING COUNT(*) > 1;

--5. ¿Cuál es el costo máximo de renta de una película?
SELECT MAX(rental_rate) 
AS max_rental_cost 
FROM dbo.film;
	


--6. ¿Cuáles son las peliculas que fueron rentadas con ese costo?	
SELECT title, rental_rate 
FROM dbo.film 
WHERE rental_rate = (SELECT MAX(rental_rate) 
FROM dbo.film);


	

--7. ¿Cuantás películas hay por el tipo de audencia (rating)?
SELECT rating, 
COUNT(film_id) 
AS movie_count 
FROM dbo.film GROUP BY rating;
	


--8. Selecciona las películas que no tienen un rating R o NC-17
SELECT title, rating 
FROM dbo.film 
WHERE rating NOT IN ('R', 'NC-17');

	
	
	
--9. ¿Cuantos clientes hay en cada tienda?
SELECT store_id, 
COUNT(customer_id) AS customer_count 
FROM dbo.customer 
GROUP BY store_id;

	

--10. ¿Cuál es la pelicula que mas veces se rento?
SELECT TOP 1 f.title, COUNT(*) AS veces_rentada
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY f.film_id, f.title
ORDER BY veces_rentada DESC;
	
	

--11. ¿Qué peliculas no se han rentado?
SELECT f.title
FROM dbo.film AS f
LEFT JOIN dbo.inventory AS i ON f.film_id = i.film_id
LEFT JOIN dbo.rental AS r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;
	
	
	
--12. ¿Qué clientes no han rentado ninguna película?
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;

	
	
--13. ¿Qué actores han actuado en más de 30 películas?

SELECT
    a.first_name, a.last_name,
    COUNT(fa.film_id) AS movie_count
FROM dbo.actor AS a
JOIN dbo.film_actor AS fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 30;	
	

--14. Muestra las ventas totales por tienda
SELECT s.store_id,
    SUM(CAST(p.amount AS decimal(10, 2))) AS total_sales
FROM dbo.payment p
JOIN dbo.staff s ON p.staff_id = s.staff_id
GROUP BY s.store_id;

	

--15. Muestra los clientes que rentaron una pelicula más de una vez
SELECT c.first_name, c.last_name, f.title,
    COUNT(*) AS rental_count
FROM dbo.customer AS c
JOIN dbo.rental AS r ON c.customer_id = r.customer_id
JOIN dbo.inventory AS i ON r.inventory_id = i.inventory_id
JOIN dbo.film AS f ON i.film_id = f.film_id
GROUP BY c.customer_id, c.first_name, c.last_name, f.title
HAVING COUNT(*) > 1;

	
	