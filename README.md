# k-ipc-fd

K1105 · 描述符传递 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix SCM_RIGHTS 描述符传递协议模型，校验句柄有效、单次附属描述符上限与对端连接存活。

## 架构与安装

根门面 [`ipc_fd.k`](ipc_fd.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ipc_fd;`：

```sh
k add kense-labs/k-ipc-fd --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ipc_fd.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：对端连接状态、描述符数值与单批计数共 36 组描述符传递校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
