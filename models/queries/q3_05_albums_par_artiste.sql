select ar.artist_name, count(al.album_id) as nb_albums
from {{ ref('dim_artist') }} ar
left join {{ ref('dim_album') }} al on al.artist_id = ar.artist_id
group by ar.artist_id, ar.artist_name
