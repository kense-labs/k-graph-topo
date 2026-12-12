import std;
import graph_topo from "..";

fn main() {
    var g = graph_topo::Graph { 4, .. }; graph_topo::add_edge(g, 2, 1); graph_topo::add_edge(g, 1, 0); var out: i64[4] = [0; 4];
    assert(graph_topo::order_nodes(g, out) && out[0] == 2 && out[2] == 0); graph_topo::add_edge(g, 0, 2); assert(!graph_topo::order_nodes(g, out) && out[0] == 2);
    print("E2E OK");
}
