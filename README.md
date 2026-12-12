# k-graph-topo

K 语言的拓扑排序库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

64 节点内使用 Kahn 算法，多个零入度节点优先最小编号，遇环不发布部分排序。

## 使用

```k
import graph_topo from "kense-labs/k-graph-topo@main";
```

[实际接口](graph_topo.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为三个节点含自环全部 512 个图，与六个排列构成的参考模型比较。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
