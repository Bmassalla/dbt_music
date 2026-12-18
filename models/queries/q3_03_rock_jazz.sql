select f.track_name, f.composer, g.genre_name
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on g.genre_id = f.genre_id
where g.genre_name in ('Rock', 'Jazz')
