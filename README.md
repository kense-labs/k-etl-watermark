# k-etl-watermark

K0749 · 事件时间水位 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

事件时间水位线推进器，按 max_seen - max_ooo 计算候选水位，严格保证水位单调不回退，非法乱序上限拒绝。

## 架构与安装

根门面 [`etl_watermark.k`](etl_watermark.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_watermark;`：

```sh
k add kense-labs/k-etl-watermark --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_watermark.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前水位 0..3、乱序容忍 0..2 与新事件时间 -1..5 共 42 组水位推进。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
