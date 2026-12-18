select f.track_name, ar.artist_name
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on g.genre_id = f.genre_id
join {{ ref('dim_artist') }} ar on ar.artist_id = f.artist_id
where g.genre_name = 'Rock'
  and ar.country = 'France'
