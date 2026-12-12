# k-error-retryable

K0067 · 错误分类 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于调用方指定的暂时性根因码、可安全重放标记和剩余次数作分类，输出根因索引、原始码、暂时性及是否重试。错误链缺少位置仍可查阅，非法链和预算不修改决策。不执行请求、退避或自动推断重放安全性。

## 使用与验证

在消费项目运行 `k add kense-labs/k-error-retryable` 和 `k lock`，然后在源码中使用 `import error_retryable;`。

[实现](error_retryable.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

1–4 层链、4 个根因码、两个重放标记与剩余次数 -1 至 3，独立按样本序号判断暂时性，检查预算边界和原始码。端到端另测位置保留、自环、未知索引及失败重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
