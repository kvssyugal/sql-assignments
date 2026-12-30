USE sakila;

#FIRST QUESTION
SELECT * FROM customer WHERE first_name LIKE 'J%' AND  active = TRUE;
#SECOND QUESTION
SELECT * FROM film WHERE (title LIKE '%ACTION%') OR (description LIKE '%WAR%');
# 3'rd Q
SELECT * FROM customer WHERE last_name != 'SMITH' AND first_name LIKE '%a';
#4th q
SELECT * FROM film WHERE rental_rate > 3.0 AND replacement_cost IS NOT NULL;
#5th q
SELECT store_id ,COUNT(*) AS TOTAL_CUSTOMERS  FROM customer WHERE ACTIVE = 1 GROUP BY store_id ;
#6TH Q
SELECT DISTINCT rating FROM film;
#7TH Q
SELECT rental_duration, COUNT(*) AS number_of_films FROM film GROUP BY rental_duration HAVING AVG(LENGTH) > 100;
#8th q
SELECT DATE(payment_date) ,SUM(amount) FROM payment GROUP BY DATE(payment_date) HAVING count(customer_id) > 100;
# 9TH Q
SELECT * FROM customer WHERE (email IS NULL) OR (email LIKE '%.org' ) ;
#10th q
SELECT * FROM film WHERE (rating = 'PG') OR (rating = 'G') ORDER BY rental_rate DESC;
#11TH Q
SELECT length,COUNT(*) AS total_films FROM film  WHERE title LIKE 't%'  GROUP BY length HAVING COUNT(*) > 5 ;
# 12th q
SELECT actor_id , COUNT(*) AS film_count  FROM film_actor GROUP BY actor_id HAVING COUNT(*) > 10 ;
#13th q
SELECT title, rental_rate, length FROM film ORDER BY rental_rate DESC, length DESC LIMIT 5;
#14th q
SELECT customer_id , COUNT(*) AS total_rentals FROM rental GROUP BY customer_id ORDER BY COUNT(*) DESC ;
# 15 th q
SELECT f.title FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r    ON i.inventory_id  = r.inventory_id
WHERE r.rental_id IS NULL;













