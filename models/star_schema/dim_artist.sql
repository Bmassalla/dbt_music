select
    artistid as artist_id,
    name as artist_name,
    country,
    birthyear as birth_year
from {{ source('music', 'artist') }}
