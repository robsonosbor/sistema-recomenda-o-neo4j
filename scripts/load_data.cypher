// Script para carregar dados iniciais
// Este script carrega músicas, artistas, gêneros e usuários de exemplo

// Criar gêneros musicais
UNWIND ["Rock", "Pop", "Jazz", "HipHop", "Samba", "Classical", "Reggae", "Electronic", "Country", "Blues"] AS genre
MERGE (:Genre {name: genre});

// Criar artistas a partir das músicas
LOAD CSV WITH HEADERS FROM 'file:///data/datas-table-neo4j.csv' AS row
WITH row.`artist(s)_name` AS artistNames
UNWIND split(artistNames, ', ') AS artistName
MERGE (:Artist {name: trim(artistName)});

// Criar músicas
LOAD CSV WITH HEADERS FROM 'file:///data/datas-table-neo4j.csv' AS row
CREATE (s:Songs {
  track_name: row.track_name,
  streams: toInteger(row.streams),
  released_year: toInteger(row.released_year),
  released_month: toInteger(row.released_month),
  released_day: toInteger(row.released_day),
  bpm: toInteger(row.bpm),
  key: row.key,
  mode: row.mode,
  artist_count: toInteger(row.artist_count)
});

// Relacionar músicas com artistas
LOAD CSV WITH HEADERS FROM 'file:///data/datas-table-neo4j.csv' AS row
MATCH (s:Songs {track_name: row.track_name})
UNWIND split(row.`artist(s)_name`, ', ') AS artistName
MATCH (a:Artist {name: trim(artistName)})
MERGE (s)-[:PERFORMED_BY]->(a);

// Relacionar músicas com gêneros aleatoriamente (para demonstração)
MATCH (s:Songs)
WITH s, ["Rock", "Pop", "Jazz", "HipHop", "Samba", "Classical", "Reggae", "Electronic", "Country", "Blues"] AS genres
WITH s, genres[toInteger(rand() * size(genres))] AS chosenGenre
MATCH (g:Genre {name: chosenGenre})
MERGE (s)-[:IN_GENRE]->(g);

// Criar usuários de exemplo
UNWIND [
  {name: "João", id: "user1"},
  {name: "Maria", id: "user2"},
  {name: "Pedro", id: "user3"},
  {name: "Ana", id: "user4"}
] AS userData
CREATE (u:User {name: userData.name, id: userData.id});

// Criar interações aleatórias (para demonstração)
MATCH (u:User), (s:Songs)
WITH u, s, rand() as r
WHERE r < 0.1  // 10% de chance de interação
CREATE (u)-[:LISTENED_TO {times: toInteger(rand() * 10) + 1, date: date() - duration({days: toInteger(rand() * 365)})}]->(s);

// Criar follows para artistas
MATCH (u:User), (a:Artist)
WITH u, a, rand() as r
WHERE r < 0.05  // 5% de chance
CREATE (u)-[:FOLLOWS {since: date() - duration({days: toInteger(rand() * 365)})}]->(a);

// Criar likes
MATCH (u:User), (s:Songs)
WITH u, s, rand() as r
WHERE r < 0.03  // 3% de chance
CREATE (u)-[:LIKES {rating: toInteger(rand() * 5) + 1}]->(s);