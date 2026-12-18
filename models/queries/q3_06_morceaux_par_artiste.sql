select ar.artist_name, count(f.track_id) as nb_morceaux
from {{ ref('dim_artist') }} ar
left join {{ ref('fact_track') }} f on f.artist_id = ar.artist_id
group by ar.artist_id, ar.artist_name
