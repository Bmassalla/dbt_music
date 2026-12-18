select track_id, track_name, production_year
from {{ ref('fact_track') }}
where production_year in (2000, 2002)
