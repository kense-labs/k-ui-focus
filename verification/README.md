# 有限域契约验证

- 实现提交 `943ce77bcf1e498e6fabedb3d208f3ae73f74a4d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为焦点导航环引擎，支持正反向 Tab 遍历、禁用项跳过与边界循环策略，禁止将焦点落入禁用节点。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 24 个，为假的有 24 个。
- 输入边界为节点总数、当前焦点、禁用位掩码与移动方向共 48 组焦点跳转验证。
- 契约文件 SHA-256 为 `6b026102e1c1a8e1ae7a67e9a1a9fa85c5fad07a4b49162b1ed6284e5f6d3bce`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ui_focus_core::is_enabled(enabled_mask, cand) {` 改为 `    if cand >= 0 {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
