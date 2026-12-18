select g.genre_name, avg(f.bytes) as taille_moyenne_octets
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on g.genre_id = f.genre_id
group by g.genre_name
