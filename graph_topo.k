namespace graph_topo;

import std;

struct Graph { n: i64, edges: bool[64][64] = [[false; 64]; 64] }
inline fn add_edge(g: Graph&, a: i64, b: i64) -> bool {
    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b >= g.n || g.edges[a][b] { return false; }
    g.edges[a][b] = true; return true;
}

inline fn order_nodes(g: Graph&, out: i64[:]) -> bool {
    let gn = g.n;
    if gn < 0 || gn > 64 || out.len < gn { return false; }
    var degree: i64[64] = [0; 64]; var order: i64[64] = [0; 64];
    for a in gn {
        let row = g.edges[a][..gn];
        for b in gn { degree[b] += if row[b] { 1 } else { 0 }; }
    }
    for j in g.n { var next = -1; for i in g.n { if degree[i] == 0 { next = i; break; } }
        if next < 0 { return false; }
        let u = next & 63; order[j & 63] = u; degree[u] = -1;
        let row = g.edges[u][..gn];
        for k in gn { degree[k] -= if row[k] { 1 } else { 0 }; }
    }
    let dst = out[..gn]; for j in gn { dst[j] = order[j]; } return true;
}
