-- Exercício 1.1: Listar o id do filme, título do filme e nome da categoria de todos os filmes.

SELECT 
    film_category.category_id, 
    film.title, 
    category.name
FROM film_category
    INNER JOIN category ON film_category.category_id = category.category_id
    INNER JOIN film ON film_category.film_id = film.film_id

-- Exercício 1.2: Listar atores com o número de filmes que atuaram, e ordenar pelo atores que mais atuaram.

SELECT 
    a.actor_id, 
    a.first_name, 
    a.last_name, 
    COUNT(fa.actor_id) AS num_filmes
FROM actor a
    INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY num_filmes DESC

-- Exercício 1.3: Listar os atores que atuaram em filmes com mais de 2 horas (120 min), e ordernar pelo numero de filmes que participaram.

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
ORDER BY filmes_mais_120min DESC

