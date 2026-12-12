# 有限域契约验证

- 实现提交 `8a2c91e0665a2dbef6f21644ce825a581df26aa4`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为64 节点内使用 Kahn 算法，多个零入度节点优先最小编号，遇环不发布部分排序。
- [独立判据及枚举](model.k) 生成 512 个观察值，期望为真的有 25 个，为假的有 487 个。
- 输入边界为三个节点含自环全部 512 个图，与六个排列构成的参考模型比较。
- 契约文件 SHA-256 为 `4175774da82209330c403051ea6833fcac3d032e683fee2595ea239c1f558bfc`。

## 结果

```text
states: 1023 generated, 512 distinct, 0 left on queue, depth 2
actions (times enabled): Done=511 Evaluate=511
VERDICT: PASS
states: 1025 generated, 513 distinct, 0 left on queue, depth 2
actions (times enabled): Done=512 Evaluate=512
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for j in g.n { var next = -1; for i in g.n { if degree[i] == 0 { next = i; break; } }` 改为 `    for j in g.n { var next = -1; for i in g.n { if degree[i] != 0 { next = i; break; } }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
