# Examen dbt : migration de l'examen Snowflake

## Source
LIORA_DB.PUBLIC (ARTIST, ALBUM, GENRE, MEDIATYPE, TRACK, PLAYLIST, PLAYLISTTRACK),
declarees dans models/schema.yml.

## Schema en etoile (tag star_schema)
Dimensions : dim_artist, dim_album, dim_genre, dim_playlist.
Faits : fact_track, fact_playlist_track.

## Requetes (tag queries)
11 vues q3_01 a q3_11 dans models/queries.

## Commandes
    dbt run --select tag:star_schema     # une seule fois (cree les tables)
    dbt run --select tag:queries         # cree les vues
    dbt run --exclude tag:star_schema    # executions suivantes
    dbt test

## Hypotheses
- 3.2 : l'annee d'un morceau est l'annee de production de son album.
- 3.7 : pas de donnees d'ecoute, "le plus ecoute" = genre avec le plus de morceaux (albums 2000-2009).
- 3.3 et 3.9 : genre exact 'Rock' (sans 'Rock And Roll').
