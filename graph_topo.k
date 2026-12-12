namespace graph_topo;

import std;

struct Graph { n: i64, edges: bool[64][64] = [[false; 64]; 64] }
fn add_edge(g: Graph&, a: i64, b: i64) -> bool {
    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b >= g.n || g.edges[a][b] { return false; }
    g.edges[a][b] = true; return true;
}

fn order_nodes(g: Graph&, out: i64[:]) -> bool {
    if g.n < 0 || g.n > 64 || out.len < g.n { return false; }
    var degree: i64[64] = [0; 64]; var order: i64[64] = [0; 64];
    for a in g.n { for b in g.n { if g.edges[a][b] { degree[b] += 1; } } }
    for j in g.n { var next = -1; for i in g.n { if degree[i] == 0 { next = i; break; } }
        if next < 0 { return false; } order[j] = next; degree[next] = -1;
        for k in g.n { if g.edges[next][k] { degree[k] -= 1; } } }
    for j in g.n { out[j] = order[j]; } return true;
}
