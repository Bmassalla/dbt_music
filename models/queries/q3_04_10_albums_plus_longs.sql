select a.album_title, sum(f.milliseconds) as duree_ms
from {{ ref('fact_track') }} f
join {{ ref('dim_album') }} a on a.album_id = f.album_id
group by a.album_id, a.album_title
order by duree_ms desc
limit 10
