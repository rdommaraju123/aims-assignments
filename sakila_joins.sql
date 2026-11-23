
use sakila;
#1. List all customers along with the films they have rented.

SELECT c.first_name, c.last_name, f.title
from customer c
join rental r
on c.customer_id =r.customer_id
join inventory i
on r.inventory_id= i.inventory_id
join film f
on i.film_id= f.film_id
order by c.customer_id;

#2. List all customers and show their rental count, including those who haven't rented any films.

select c.first_name, c.last_name, count(r.rental_id) as total_count
from customer c
left join rental r
on c.customer_id=r.customer_id
group by c.customer_id,c.first_name;

#3. Show all films along with their category. Include films that don't have a category assigned.
SELECT
    f.film_id,
    f.title,
    c.name AS category_name
FROM film f
LEFT JOIN film_category fc
    ON f.film_id = fc.film_id
LEFT JOIN category c
    ON fc.category_id = c.category_id;

#4.Show all customers and staff emails from both customer and staff tables using a full outer join (simulate using LEFT + RIGHT + UNION).

SELECT c.email AS customer_email,s.email AS staff_email
FROM customer c
LEFT JOIN staff s
ON c.email = s.email
UNION
SELECT c.email AS customer_email,s.email AS staff_email
FROM customer c
RIGHT JOIN staff s
ON c.email = s.email;


#5. Find all actors who acted in the film "ACADEMY DINOSAUR"

select *
from actor a
inner join film_actor fa
on a.actor_id=fa.actor_id
inner join film f
on fa.film_id=f.film_id
where f.title = 'ACADEMY DINOSAUR';

#6. List all stores and the total number of staff members working in each store, even if a store has no staff.

select s.store_id,count(st.staff_id) as total_staff
from store s
left join  staff st
on s.store_id = st.store_id
group by s.store_id;


#7. List the customers who have rented films more than 5 times. Include their name and total rental count
select c.first_name,c.last_name,
    count(r.rental_id) as total_rentals
from customer c
join rental r
on c.customer_id = r.customer_id
group by c.customer_id,c.first_name,c.last_name
having count(r.rental_id) > 5
order by total_rentals desc;