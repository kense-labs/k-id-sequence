# k-id-sequence

K0196 · 持久化序列 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单调持久化序列批分配器，按 [start, end] 闭区间批量预留互不重叠递增编号，精确耗尽至上限且超限零变更。

## 架构与安装

根门面 [`id_sequence.k`](id_sequence.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_sequence;`：

```sh
k add kense-labs/k-id-sequence --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_sequence.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：上限 10 下枚举当前游标 7..11 与批量大小 0..5，核对恰好分配最后一枚编号成功与超上限保持游标不变。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
