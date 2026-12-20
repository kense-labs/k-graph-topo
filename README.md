# k-graph-topo

K0762 · 拓扑排序 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

64 节点内使用 Kahn 算法，多个零入度节点优先最小编号，遇环不发布部分排序。

## 架构与安装

公开接口与实现位于 [`graph_topo.k`](graph_topo.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_topo;`：

```sh
k add kense-labs/k-graph-topo --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_topo.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：三个节点含自环全部 512 个图，与六个排列构成的参考模型比较。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
