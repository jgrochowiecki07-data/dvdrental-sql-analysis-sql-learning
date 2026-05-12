with fully_raport as (
	select
		f.title,
		c.name,
		sum(p.amount) as sum_amount,
		case
			when sum(p.amount) > avg(sum(p.amount)) over (partition by c.name) then 'Top'
			else 'Normal'
		end as segment
	from film f 
	join film_category fc on f.film_id = fc.film_id
	join category c on fc.category_id = c.category_id
	join inventory i on f.film_id = i.film_id
	join rental r on i.inventory_id = r.inventory_id
	join payment p on r.rental_id = p.rental_id
	group by f.title, c.name
)
select 
	title, 
	name,
	sum_amount,
	segment
from fully_raport 
group by title, name, sum_amount, segment
having sum_amount > 100
order by sum_amount DESC
