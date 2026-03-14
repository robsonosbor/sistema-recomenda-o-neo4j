// Script para criar schema do grafo
// Constraints de unicidade

CREATE CONSTRAINT track_name_Songs_uniq IF NOT EXISTS FOR (node:Songs) REQUIRE (node.track_name) IS UNIQUE;
CREATE CONSTRAINT unique_user_id IF NOT EXISTS FOR (node:User) REQUIRE (node.id) IS UNIQUE;
CREATE CONSTRAINT unique_artist_name IF NOT EXISTS FOR (node:Artist) REQUIRE (node.name) IS UNIQUE;
CREATE CONSTRAINT unique_genre_name IF NOT EXISTS FOR (node:Genre) REQUIRE (node.name) IS UNIQUE;

// Índices para performance
CREATE INDEX song_name_index IF NOT EXISTS FOR (s:Songs) ON (s.track_name);
CREATE INDEX user_name_index IF NOT EXISTS FOR (u:User) ON (u.name);
CREATE INDEX artist_name_index IF NOT EXISTS FOR (a:Artist) ON (a.name);