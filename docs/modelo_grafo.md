# Modelo do Grafo - Sistema de Recomendação de Músicas

## Descrição Visual

```
(User) --LISTENED_TO--> (Song) --PERFORMED_BY--> (Artist)
   |                        |
   |--FOLLOWS--> (Artist)   |--IN_GENRE--> (Genre)
   |
   |--LIKES--> (Song)
```

## Labels e Propriedades

### User
- **Propriedades**: name (string), id (string, único)

### Song
- **Propriedades**: track_name (string, único), streams (integer), released_year/month/day (integers), bpm (integer), key (string), mode (string), artist_count (integer)

### Artist
- **Propriedades**: name (string, único)

### Genre
- **Propriedades**: name (string, único)

## Relacionamentos

### LISTENED_TO
- **De**: User → Song
- **Propriedades**: times (integer), date (date)

### LIKES
- **De**: User → Song
- **Propriedades**: rating (integer, 1-5)

### FOLLOWS
- **De**: User → Artist
- **Propriedades**: since (date)

### PERFORMED_BY
- **De**: Song → Artist
- **Propriedades**: (nenhuma)

### IN_GENRE
- **De**: Song → Genre
- **Propriedades**: (nenhuma)

## Como Criar no Arrows.app

1. Acesse https://arrows.app
2. Crie nós com labels: User, Song, Artist, Genre
3. Adicione relacionamentos conforme descrito acima
4. Exporte como PNG e salve em `images/modelo-grafo.png`

## Comando Neo4j para Visualização

Execute no Neo4j Browser:
```cypher
CALL db.schema.visualization()
```

Isso gera uma visualização automática do esquema.