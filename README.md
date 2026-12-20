# k-business-money

K1881 · 金额与币种精度 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

精确整数货币金额与银行家舍入 (Half-to-Even)，支持币种精度校验 (0/2/3 位小数) 并拒绝非法分母或精度。

## 架构与安装

根门面 [`business_money.k`](business_money.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_money;`：

```sh
k add kense-labs/k-business-money --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_money.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正负半数边界、奇偶商银行家舍入与非法分母/精度共 16 组金额舍入验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
