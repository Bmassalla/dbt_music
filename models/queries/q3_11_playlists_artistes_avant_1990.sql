select distinct p.playlist_name
from {{ ref('dim_playlist') }} p
join {{ ref('fact_playlist_track') }} pt on pt.playlist_id = p.playlist_id
join {{ ref('fact_track') }} f on f.track_id = pt.track_id
join {{ ref('dim_artist') }} ar on ar.artist_id = f.artist_id
where ar.birth_year < 1990
