# 有限域契约验证

- 实现提交 `33780c3593b4885ee845959a46f6f1aefcf811a0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为图表框选过滤引擎，自动规范化反方向拖拽起止坐标并精确判定数据点是否落入框选矩形。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 16 个，为假的有 8 个。
- 输入边界为拖拽起止坐标、目标点坐标与视口范围共 48 组框选过滤验证。
- 契约文件 SHA-256 为 `e65af783fb62b0f8975e0eff92d1e906fac427bc8cd27487d79eeb791a81d3a7`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let inside = px >= x0 && px <= x1 && py >= y0 && py <= y1;` 改为 `    let inside = px >= x0 && py >= y0;` 后，第 11 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
