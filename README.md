# Sistema de Recomendação de Músicas com Neo4j

## Descrição do Projeto

Este projeto implementa um sistema de recomendação de músicas utilizando grafos com Neo4j. O objetivo é identificar padrões de escuta e sugerir novas faixas aos usuários com base em conexões no grafo.

### Funcionalidades Principais
- Representação de usuários, músicas, artistas e gêneros como nós no grafo
- Interações (escutar, curtir, seguir) como arestas com propriedades
- Recomendações personalizadas usando consultas Cypher

## Justificativa para Uso de Grafos

Grafos são ideais para sistemas de recomendação porque modelam naturalmente as relações entre entidades. No caso de músicas:
- Usuários conectam-se a artistas e músicas
- Músicas conectam-se a artistas e gêneros
- Permite descobrir conexões indiretas (ex: usuários com gostos similares)

## Estrutura do Grafo

### Nós (Labels)
- **User**: Representa usuários do sistema
- **Song**: Representa músicas
- **Artist**: Representa artistas
- **Genre**: Representa gêneros musicais

### Relacionamentos
- **LISTENED_TO**: Usuário ouviu uma música (propriedades: vezes, data)
- **LIKES**: Usuário curtiu uma música ou artista
- **FOLLOWS**: Usuário segue um artista
- **PERFORMED_BY**: Música foi performada por artista
- **IN_GENRE**: Música pertence a um gênero

## Instalação e Execução

### Pré-requisitos
- Neo4j Desktop ou Neo4j Server instalado
- Python 3.8+ (opcional, para scripts)
- neo4j-driver (pip install neo4j)

### Passos para Executar
1. Instale o Neo4j e crie um novo banco de dados
2. Execute os scripts de carga em `scripts/load_data.cypher`
3. (Opcional) Instale dependências Python: `pip install -r requirements.txt`
4. Use o Neo4j Browser para executar as queries de recomendação ou execute `python src/recommender.py`

### Scripts Disponíveis
- `scripts/create_schema.cypher`: Cria constraints e índices
- `scripts/load_data.cypher`: Carrega dados iniciais
- `scripts/recommendations.cypher`: Exemplos de queries de recomendação
- `src/recommender.py`: Script Python para recomendações automatizadas
- `src/generate_diagram.py`: Gera automaticamente a imagem do modelo do grafo

## Modelo do Grafo

Para visualizar o modelo do grafo:

1. **Usando Arrows.app**: Acesse https://arrows.app e crie o diagrama conforme descrito em `docs/modelo_grafo.md`
2. **Usando Neo4j**: Execute `CALL db.schema.visualization()` no Neo4j Browser após carregar os dados
3. **Usando Script Python**: Execute `python src/generate_diagram.py` para gerar automaticamente a imagem (requer matplotlib e networkx)

![Modelo do Grafo](images/modelo-grafo.png)

*Imagem gerada com Mermaid mostrando o esquema do grafo*

## Dataset

O dataset utilizado é baseado no "Spotify Most Streamed Songs" com aproximadamente 646 músicas. Inclui informações como:
- Nome da música
- Artista(s)
- Streams
- BPM, Key, Mode
- Data de lançamento

## Queries de Recomendação

### 1. Músicas similares por gênero
```cypher
MATCH (u:User {name: "João"})-[:LISTENED_TO]->(s:Song)-[:IN_GENRE]->(g:Genre)<-[:IN_GENRE]-(rec:Song)
WHERE NOT (u)-[:LISTENED_TO]->(rec)
RETURN rec.name, g.name, count(*) as relevance
ORDER BY relevance DESC
LIMIT 10
```

### 2. Artistas relacionados
```cypher
MATCH (u:User {name: "João"})-[:FOLLOWS]->(a:Artist)<-[:FOLLOWS]-(other:User)-[:FOLLOWS]->(rec:Artist)
WHERE NOT (u)-[:FOLLOWS]->(rec)
RETURN rec.name, count(*) as common_followers
ORDER BY common_followers DESC
LIMIT 5
```

## Evidências Visuais

### Visualização no Neo4j Browser
![Neo4j Screenshot](images/neo4j-screenshot.png)

### Algoritmo de Recomendação
![Recommendation Algorithm](images/recomendation-algorithm.png)

## Troubleshooting

### Problema: Erro de conexão com Neo4j
**Solução**: Verifique se o Neo4j está rodando na porta 7687 e as credenciais estão corretas.

### Problema: Queries lentas
**Solução**: Certifique-se de que os índices foram criados executando `scripts/create_schema.cypher`.

### Problema: Dados não carregam
**Solução**: Verifique o caminho do arquivo CSV e permissões de leitura.

## Melhorias Futuras
- Implementar algoritmo de recomendação mais sofisticado
- Adicionar interface web com Flask
- Integrar com API do Spotify para dados reais
- Usar machine learning para pesos das recomendações

## Referências
- [Neo4j Graph Examples](https://github.com/neo4j-graph-examples)
- Dataset: Spotify Most Streamed Songs (Kaggle)
