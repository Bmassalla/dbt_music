select g.genre_name, count(*) as nb_morceaux
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on g.genre_id = f.genre_id
where f.production_year between 2000 and 2009
group by g.genre_name
order by nb_morceaux desc
limit 1
