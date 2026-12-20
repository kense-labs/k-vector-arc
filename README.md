# k-vector-arc

K1450 · 椭圆弧求值 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 椭圆弧参数化求值器，校验正半轴(rx,ry>0)与扫描角范围(-360..360)，估算弧长与起终点象限坐标。

## 架构与安装

根门面 [`vector_arc.k`](vector_arc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_arc;`：

```sh
k add kense-labs/k-vector-arc --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_arc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：半轴 rx/ry(0..100)与扫描角(-400..400)共 24 组椭圆弧验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
