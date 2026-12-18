select
    albumid as album_id,
    title as album_title,
    artistid as artist_id,
    productionyear as production_year,
    cd_number
from {{ source('music', 'album') }}
