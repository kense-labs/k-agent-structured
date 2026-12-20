# k-agent-structured

K1772 · 结构化输出校验 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

结构化 JSON 对象输出校验器，检查花括号闭合平衡、键值对计数与必选字段存在性。

## 架构与安装

根门面 [`agent_structured.k`](agent_structured.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_structured;`：

```sh
k add kense-labs/k-agent-structured --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_structured.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法/截断 JSON 对象、必选字段匹配与非对象文本共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
