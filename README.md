# k-sim-step

K1501 · 固定时间步 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 固定时间步物理累加器，按固定步长切分帧耗时并受最大子步数保护，确保零时间步不推进状态与能量。

## 架构与安装

根门面 [`sim_step.k`](sim_step.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sim_step;`：

```sh
k add kense-labs/k-sim-step --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](sim_step.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：帧耗时(-1..50)、固定步长(0/10)与最大子步数共 24 组时间步验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
