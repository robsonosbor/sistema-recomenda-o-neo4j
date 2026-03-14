# Script Python para conectar ao Neo4j e executar recomendações
# Requer: pip install neo4j

from neo4j import GraphDatabase

class MusicRecommender:
    def __init__(self, uri, user, password):
        self.driver = GraphDatabase.driver(uri, auth=(user, password))

    def close(self):
        self.driver.close()

    def get_user_recommendations(self, user_name):
        """Recomenda músicas para um usuário baseado em gêneros similares"""
        with self.driver.session() as session:
            result = session.run("""
                MATCH (u:User {name: $user_name})-[:LISTENED_TO]->(s:Songs)-[:IN_GENRE]->(g:Genre)<-[:IN_GENRE]-(rec:Songs)
                WHERE NOT (u)-[:LISTENED_TO]->(rec)
                RETURN rec.track_name as musica, g.name as genero, count(*) as relevancia
                ORDER BY relevancia DESC
                LIMIT 5
            """, user_name=user_name)

            return [{"musica": record["musica"], "genero": record["genero"], "relevancia": record["relevancia"]}
                   for record in result]

    def get_popular_songs_by_genre(self, genre):
        """Retorna músicas populares de um gênero"""
        with self.driver.session() as session:
            result = session.run("""
                MATCH (s:Songs)-[:IN_GENRE]->(g:Genre {name: $genre})
                RETURN s.track_name as musica, s.streams as streams
                ORDER BY s.streams DESC
                LIMIT 10
            """, genre=genre)

            return [{"musica": record["musica"], "streams": record["streams"]} for record in result]

# Exemplo de uso
if __name__ == "__main__":
    # Configurar conexão (ajuste conforme seu Neo4j)
    recommender = MusicRecommender("bolt://localhost:7687", "neo4j", "password")

    try:
        # Recomendações para João
        recs = recommender.get_user_recommendations("João")
        print("Recomendações para João:")
        for rec in recs:
            print(f"- {rec['musica']} (Gênero: {rec['genero']}, Relevância: {rec['relevancia']})")

        # Músicas populares de Rock
        popular = recommender.get_popular_songs_by_genre("Rock")
        print("\nMúsicas populares de Rock:")
        for song in popular:
            print(f"- {song['musica']} ({song['streams']} streams)")

    finally:
        recommender.close()