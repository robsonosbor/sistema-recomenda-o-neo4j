// Queries de recomendação para o sistema de músicas

// 1. Recomendação baseada em gêneros similares
// Para um usuário, recomenda músicas de gêneros que ele já ouviu
MATCH (u:User {name: "João"})-[:LISTENED_TO]->(s:Songs)-[:IN_GENRE]->(g:Genre)<-[:IN_GENRE]-(rec:Songs)
WHERE NOT (u)-[:LISTENED_TO]->(rec)
RETURN rec.track_name as Musica, g.name as Genero, count(*) as Relevancia
ORDER BY Relevancia DESC
LIMIT 10;

// 2. Recomendação baseada em artistas seguidos
// Músicas de artistas que o usuário segue
MATCH (u:User {name: "João"})-[:FOLLOWS]->(a:Artist)<-[:PERFORMED_BY]-(rec:Songs)
WHERE NOT (u)-[:LISTENED_TO]->(rec)
RETURN rec.track_name as Musica, a.name as Artista
LIMIT 10;

// 3. Recomendação colaborativa
// Músicas curtidas por usuários que curtiram músicas similares
MATCH (u:User {name: "João"})-[:LIKES]->(s:Songs)<-[:LIKES]-(other:User)-[:LIKES]->(rec:Songs)
WHERE NOT (u)-[:LIKES]->(rec) AND u <> other
RETURN rec.track_name as Musica, count(*) as Usuarios_Comuns
ORDER BY Usuarios_Comuns DESC
LIMIT 10;

// 4. Descobrir novos artistas
// Artistas seguidos por pessoas que seguem artistas similares
MATCH (u:User {name: "João"})-[:FOLLOWS]->(a:Artist)<-[:FOLLOWS]-(other:User)-[:FOLLOWS]->(rec:Artist)
WHERE NOT (u)-[:FOLLOWS]->(rec) AND u <> other
RETURN rec.name as Artista, count(*) as Seguidores_Comuns
ORDER BY Seguidores_Comuns DESC
LIMIT 5;

// 5. Músicas populares no mesmo gênero
// Recomenda músicas populares do gênero preferido
MATCH (u:User {name: "João"})-[:LISTENED_TO]->(s:Songs)-[:IN_GENRE]->(g:Genre)
WITH g, count(*) as listens
ORDER BY listens DESC
LIMIT 1
MATCH (rec:Songs)-[:IN_GENRE]->(g)
WHERE NOT (u)-[:LISTENED_TO]->(rec)
RETURN rec.track_name as Musica, rec.streams as Streams
ORDER BY rec.streams DESC
LIMIT 10;

// 6. Análise de popularidade
// Top músicas por gênero
MATCH (s:Songs)-[:IN_GENRE]->(g:Genre)
RETURN g.name as Genero, s.track_name as Musica, s.streams as Streams
ORDER BY g.name, s.streams DESC;

// 7. Perfil do usuário
// Gêneros preferidos de um usuário
MATCH (u:User {name: "João"})-[:LISTENED_TO]->(s:Songs)-[:IN_GENRE]->(g:Genre)
RETURN g.name as Genero, count(*) as Musicas_Ouvidas
ORDER BY Musicas_Ouvidas DESC;