import networkx as nx
import matplotlib.pyplot as plt
import matplotlib.patches as patches

# Criar grafo direcionado
G = nx.DiGraph()

# Adicionar nós
nodes = {
    'User': {'pos': (0, 2), 'color': 'lightblue', 'label': 'User\n(name, id)'},
    'Song': {'pos': (2, 2), 'color': 'lightpink', 'label': 'Song\n(track_name,\nstreams, bpm)'},
    'Artist': {'pos': (2, 0), 'color': 'lightgreen', 'label': 'Artist\n(name)'},
    'Genre': {'pos': (4, 2), 'color': 'lightyellow', 'label': 'Genre\n(name)'}
}

for node, attrs in nodes.items():
    G.add_node(node, **attrs)

# Adicionar arestas
edges = [
    ('User', 'Song', 'LISTENED_TO\n(times, date)'),
    ('User', 'Song', 'LIKES\n(rating)'),
    ('User', 'Artist', 'FOLLOWS\n(since)'),
    ('Song', 'Artist', 'PERFORMED_BY'),
    ('Song', 'Genre', 'IN_GENRE')
]

for u, v, label in edges:
    G.add_edge(u, v, label=label)

# Desenhar o grafo
plt.figure(figsize=(10, 6))

# Posições dos nós
pos = {node: attrs['pos'] for node, attrs in nodes.items()}

# Desenhar nós
for node, attrs in nodes.items():
    plt.scatter(*attrs['pos'], s=3000, c=attrs['color'], edgecolors='black', linewidth=2, zorder=2)
    plt.text(attrs['pos'][0], attrs['pos'][1], attrs['label'], ha='center', va='center',
             fontsize=10, fontweight='bold', zorder=3)

# Desenhar arestas
nx.draw_networkx_edges(G, pos, arrowstyle='->', arrowsize=20, edge_color='gray',
                      width=2, connectionstyle='arc3,rad=0.1')

# Adicionar labels das arestas
edge_labels = {(u, v): label for u, v, label in edges}
nx.draw_networkx_edge_labels(G, pos, edge_labels, font_size=8, font_color='red',
                            bbox=dict(boxstyle='round,pad=0.3', facecolor='white', alpha=0.8))

plt.title('Modelo do Grafo - Sistema de Recomendação de Músicas', fontsize=14, fontweight='bold')
plt.axis('off')
plt.tight_layout()
plt.savefig('images/modelo-grafo.png', dpi=150, bbox_inches='tight')
plt.close()

print("Diagrama gerado com sucesso: images/modelo-grafo.png")