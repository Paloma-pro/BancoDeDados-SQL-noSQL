-- Exercício 2: Listar os números de registros encontrados nas concultas anteriores.

-- 2.1: Número de filmes por categoria.

SELECT COUNT(*) AS total_filmes
FROM (
    SELECT 
        film_category.category_id, 
        film.title, 
        category.name
    FROM film_category
    INNER JOIN category ON film_category.category_id = category.category_id
    INNER JOIN film ON film_category.film_id = film.film_id
) AS subquery;

-- 2.2: Número de atores com o número de filmes que atuaram.

SELECT COUNT(*) AS total_atores
FROM (
    SELECT 
        a.actor_id, 
        a.first_name, 
        a.last_name, 
        COUNT(fa.actor_id) AS num_filmes
    FROM actor a
    INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, a.first_name, a.last_name
) AS subquery;

-- 2.3: Número de atores que atuaram em filmes com mais de 2 horas (120 min).

SELECT COUNT(*) AS total_atores_mais_120min
FROM (
    SELECT 
        a.actor_id, 
        a.first_name, 
        a.last_name, 
        COUNT(f.film_id) AS filmes_mais_120min
    FROM actor a
    INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
    INNER JOIN film f ON fa.film_id = f.film_id
    WHERE f.length > 120
    GROUP BY a.actor_id, a.first_name, a.last_name
) AS subquery;