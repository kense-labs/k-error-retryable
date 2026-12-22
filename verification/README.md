# 有限域契约验证

- 实现提交 `7ccb57df3e0c024cfaa89930be471d22f0cb0e06`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为基于调用方指定的暂时性根因码、可安全重放标记和剩余次数作分类，输出根因索引、原始码、暂时性及是否重试。错误链缺少位置仍可查阅，非法链和预算不修改决策。不执行请求、退避或自动推断重放安全性。
- [独立判据及枚举](model.k) 生成 161 个观察值，期望为真的有 97 个，为假的有 64 个。
- 输入边界为1–4 层链、4 个根因码、两个重放标记与剩余次数 -1 至 3，独立按样本序号判断暂时性，检查预算边界和原始码。端到端另测位置保留、自环、未知索引及失败重放。
- 契约文件 SHA-256 为 `fd9eade24f74454cbec5cda6209f2b43a89594448d3d86fa75b73c792776e626`。

## 结果

```text
states: 321 generated, 161 distinct, 0 left on queue, depth 2
actions (times enabled): Done=160 Evaluate=160
VERDICT: PASS
states: 323 generated, 162 distinct, 0 left on queue, depth 2
actions (times enabled): Done=161 Evaluate=161
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `remaining > 0` 改为 `remaining >= 0` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
