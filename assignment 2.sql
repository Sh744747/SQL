-- Assignment 2
-- Shiva Kumar Pokhrel

use sakila;

-- Q1: Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates.
select first_name, last_name, email, count(*) as duplicates
from sakila.customer
group by first_name, last_name, email
having count(*) > 1;

-- Q2: Number of times letter 'a' is repeated in film descriptions.
select sum(
			char_length(description)
            - char_length(replace(lower(description), 'a', ''))
            ) as total_count_of_a
from sakila.film;


-- Q3: Number of times each vowel is repeated in film descriptions.
select
	sum(char_length(d) - char_length(replace(d, 'a', ''))) as a_count,
    sum(char_length(d) - char_length(replace(d, 'e', ''))) as e_count,
    sum(char_length(d) - char_length(replace(d, 'i', ''))) as i_count,
    sum(char_length(d) - char_length(replace(d, 'o', ''))) as o_count,
    sum(char_length(d) - char_length(replace(d, 'u', ''))) as u_count
from (select lower(description) as d from sakila.film) as t;

-- Q4(a): Display the payments made by each customer month wise.
        
select c.customer_id, c.first_name, c.last_name,
		year(p.payment_date) as payment_year,
        month(p.payment_date) as payment_month,
        sum(p.amount) as total_payment
from customer as c
inner join payment as p
on c.customer_id = p.customer_id
group by c.customer_id, payment_year, payment_month
order by c.customer_id, payment_year, payment_month;

-- Q4(b) Display the payments made by each customer year wise.
select c.customer_id, c.first_name, c.last_name,
		year(p.payment_date) as payment_year,
        sum(p.amount) as total_payment
from customer as c
inner join payment as p
on c.customer_id = p.customer_id
group by c.customer_id, payment_year
order by c.customer_id, payment_year;

-- Q4(c) Display the payments made by each customer week wise.
select c.customer_id, c.first_name, c.last_name,
		yearweek(p.payment_date, 3) as payment_week,
        sum(p.amount) as total_payment
from customer as c
inner join payment as p
on c.customer_id = p.customer_id
group by c.customer_id, payment_week
order by c.customer_id, payment_week;

-- Q5 Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date
select year('2001-07-10') as given_year,
		case
			when year('2001-07-10') % 400 = 0 then 'leap year'
            when year('2001-07-10') % 100 = 0 then 'Not a leap year'
            when year('2001-07-10') % 4 = 0 then 'Leap year'
            else 'Not a leap year'
		end as result;

-- Q6 Display number of days remaining in the current year from today.
select datediff(
	concat(year(curdate()), '-12-31'),
    curdate()
    ) as remaining_days;
    
-- Q7 Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.
select payment_id,
	payment_date,
	concat('Q', quarter(payment_date)) as querter_number
from sakila.payment;