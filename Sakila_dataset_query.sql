use sakila;
show tables;
 #Find the total number of customers in the customer table.
 select count(*) as total_no_cm from customer;
 
 #Display the first 10 films from the film table.
 select * from film
 limit 10;

#Show the names of all cities from the city table.
select city from city;

#Find all categories from the category table.
select `name` from category;

#Get the details of actor with actor_id = 10.
select * from actor_id
where actor_id = 10;


#List all languages available in the language table.
select name from language;

#Show all films with rental_duration greater than 5.
select film_id,title from film
where rental_duration>5;

#Display the film title and its category name.

select title,`name` from film
join film_category on film.film_id = film_category.film_id
join category on category.category_id = film_category.category_id;

#Display film title and the actors acting in it.

select * from actor_id;
select * from film_actor;
select * from film;
select title Title,concat(first_name," ",last_name) as Full_name from actor_id 
join film_actor on film_actor.actor_id = actor_id.actor_id
join film on film.film_id = film_actor.film_id;


#Show the customer name and the city they live in.

select * from customer;
select * from  city;
select * from address;
select concat(first_name," ",last_name) as Full_name ,city from customer
join address on address.address_id = customer.address_id
join city on city.city_id = address.city_id;

#Get all payments made by customer with customer_id = 5.

select * from 	payment
where customer_id =5;

#Display the film title and the number of copies (inventory items) available.

select title,count(inventory_id) as total_copies from inventory
join film on inventory.film_id = film.film_id
group by title
order by total_copies asc;

#Display the rental details with film title, customer name, and rental date.

select * from rental;
select * from customer;
select * from inventory;
select * from film;

select rental_date , title , concat(first_name," ",last_name) as full_name from rental 
join customer on customer.customer_id = rental.customer_id
join inventory on  inventory.store_id = customer.store_id
join film on film.film_id = inventory.film_id;

select rental_date , title , concat(first_name," ",last_name) as full_name from rental 
join customer on customer.customer_id = rental.customer_id
join inventory on  inventory.inventory_id = rental.inventory_id
join film on film.film_id = inventory.film_id;


#Find the top 5 customers who spent the most money.

select * from customer;
select * from payment;
select concat(first_name," ",last_name) as Full_name, sum(amount) as Total_amt from customer
join payment on payment.customer_id = customer.customer_id
group by customer.customer_id,customer.first_name,customer.last_name
order by Total_amt desc
limit 5;

#Find the most rented film (the film with the highest number of rentals).

select * from film;
select * from inventory;
select * from rental;

select title, count(rental_id) as total_rental from rental
join inventory on inventory.inventory_id = rental.inventory_id
join film on film.film_id = inventory.film_id
group by film.film_id,film.title
order by total_rental desc;

#Find the actor who has acted in the highest number of films.

select * from film;
select * from actor_id;
select * from film_actor;

select count(film.film_id) as total_no_film ,concat(actor_id.first_name," ", actor_id.last_name) as Full_name from actor_id
join film_actor on film.actor_id = film_actor.actor_id
group by actor_id.first_name
order by total_no_film desc;
