with raport_films as(
	select
		f.title,
		c.name,
		sum(amount) as suma_zarobku,
		case
			when sum(amount) > 130 then 'Super-Hit'
			when sum(amount) > 70 and sum(amount) < 130 then 'Średniak'
			when sum(amount) < 70 then 'Słaby'
		end as segment_dochodowy,
		rank() over(partition by c.name order by sum(amount) DESC) as Ranking,
		avg(sum(amount)) over(partition by c."name") as srednia_zarobkow_kategorii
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
	suma_zarobku,
	segment_dochodowy,
	Ranking,
	srednia_zarobkow_kategorii
from raport_films 
order by suma_zarobku DESC