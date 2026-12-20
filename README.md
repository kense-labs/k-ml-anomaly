# k-ml-anomaly

K1696 · 异常评分 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

仅在正常训练前缀拟合稳健尺度的一维异常评分器，输出标准化异常分与异常告警标志。

## 架构与安装

根门面 [`ml_anomaly.k`](ml_anomaly.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_anomaly;`：

```sh
k add kense-labs/k-ml-anomaly --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_anomaly.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正常训练样本数、阈值与查询偏移量共 24 组状态，确保查询点不污染训练统计。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
