import std;
import graph_topo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 512 { var g = graph_topo::Graph { 3, .. }; for j in 9 { if (i & (1 << j)) != 0 { graph_topo::add_edge(g, j / 3, j % 3); } }
        var wanted: i64[3] = [9; 3]; var exists = false;
        for a in 3 { for b in 3 { if a == b || exists { continue; } let c = 3 - a - b;
            if !g.edges[a][a] && !g.edges[b][b] && !g.edges[c][c] && !g.edges[b][a] && !g.edges[c][a] && !g.edges[c][b] { exists = true; wanted = [a, b, c]; } } }
        var out: i64[3] = [9; 3]; let ok = graph_topo::order_nodes(g, out); law(i, exists, ok, out[..] == wanted[..]); }
}
