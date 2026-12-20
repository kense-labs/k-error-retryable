# k-error-retryable

K0067 · 错误分类 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于调用方指定的暂时性根因码、可安全重放标记和剩余次数作分类，输出根因索引、原始码、暂时性及是否重试。错误链缺少位置仍可查阅，非法链和预算不修改决策。不执行请求、退避或自动推断重放安全性。

## 架构与安装

公开接口与实现位于 [`error_retryable.k`](error_retryable.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_retryable;`：

```sh
k add kense-labs/k-error-retryable --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_retryable.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：1–4 层链、4 个根因码、两个重放标记与剩余次数 -1 至 3，独立按样本序号判断暂时性，检查预算边界和原始码。端到端另测位置保留、自环、未知索引及失败重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
