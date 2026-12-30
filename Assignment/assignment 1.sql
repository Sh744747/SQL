-- Assignment 1--
-- Name: Shiva Pokhrel--


use sakila;

show tables;

-- Q1: Get all customers whose first name starts with 'J' and who are active.--

select first_name, last_name, active
from sakila.customer
where first_name like 'J%'
and active = 1;



-- Q2: Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.--


select title, description
from sakila.film
where title like '%ACTION%'
or description like '%WAR%';



-- Q3: List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.--

select first_name, Last_name
from sakila.customer
where first_name like '%a'
and last_name not like 'SMITH';



-- Q4: Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.--

select title
from sakila.film
where rental_rate > 3
and replacement_cost is not null;



-- Q5: Count how many customers exist in each store who have active status = 1--

select store_id, count(*) as active_customers
from sakila.customer
where active = 1
group by store_id;



-- Q6: Show distinct film ratings available in the film table.--

select distinct rating
from sakila.film;



-- Q7: Find the number of films for each rental duration where the average length is more than 100 minutes.--


select rental_duration, count(*) as num_films
from sakila.film
group by rental_duration
having avg(length) > 100;



-- Q8: List payment dates and total amount paid per date, but only include days where more than 100 payments were made.--

select date(payment_date) as pay_date, count(*) as num_payments, sum(amount) as total_amount
from sakila.payment
group by date(payment_date)
having count(*) > 100
order by pay_date;



-- Q9: Find customers whose email address is null or ends with '.org'.--4

select first_name, last_name, email
from sakila.customer
where email is null
or email like '%.org';



-- Q 10: List all films with rating 'PG' or 'G', and order them by rental rate in descending order.--

select title, rating, rental_rate
from sakila.film
where rating in ('PG', 'G')
order by rental_rate desc;



-- Q 11: Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.--

select  length, count(*) as num_films
from sakila.film
where title like 'T%'
group by length
having count(*) > 5;



-- Q 12: List all actors who have appeared in more than 10 films.--

select a.actor_id, a.first_name, a.last_name, count(fa.film_id) as total_films
from sakila.actor as a
inner join film_actor as fa
ON a.actor_id = fa.actor_id
group by a.actor_id
having total_films > 10
order by total_films desc;

-- Q 13: Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.--
select title, rental_rate, length
from sakila.film
order by rental_rate desc, length desc
limit 5;



-- Q 14: Show all customers along with the total number of rentals they have made, ordered from most to least rentals.--
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as total_rentals
from customer as c
left join rental as r
on c.customer_id = r.customer_id
group by c.customer_id
order by total_rentals desc;



-- Q 15: List the film titles tat have never been rented.--

select f.film_id, f.title
from film as f
left join inventory as i
on f.film_id = i.film_id
left join rental as r
on i.inventory_id = r.inventory_id
group by f.film_id
having count(r.rental_id) = 0;