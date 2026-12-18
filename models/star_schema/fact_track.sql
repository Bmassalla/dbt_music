select
    t.trackid as track_id,
    t.name as track_name,
    t.composer,
    t.albumid as album_id,
    a.artistid as artist_id,
    t.genreid as genre_id,
    a.productionyear as production_year,
    t.milliseconds,
    t.bytes
from {{ source('music', 'track') }} t
join {{ source('music', 'album') }} a on a.albumid = t.albumid
