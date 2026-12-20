# 有限域契约验证

- 实现提交 `7d55ff01e76a97fd254b57e2987487f6a0d0610e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 椭圆弧参数化求值器，校验正半轴(rx,ry>0)与扫描角范围(-360..360)，估算弧长与起终点象限坐标。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 3 个，为假的有 7 个。
- 输入边界为半轴 rx/ry(0..100)与扫描角(-400..400)共 24 组椭圆弧验证。
- 契约文件 SHA-256 为 `98e90df3a0df5f0fb96be86c517589d93435657ee8026930141955807efb76f5`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.rx <= 0 || req.ry <= 0 || req.rx > 10000 || req.ry > 10000 {` 改为 `    if req.rx < 0 || req.ry <= 0 || req.rx > 10000 || req.ry > 10000 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
