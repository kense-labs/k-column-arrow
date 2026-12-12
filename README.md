# k-column-arrow

K 语言的列式内存接口库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

复制 Arrow Int32 小端值缓冲和低位优先有效位图，最多 256 行。没有 IPC、FFI 或零拷贝。

## 使用

```k
import column_arrow from "kense-labs/k-column-arrow@main";
```

[实际接口](column_arrow.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个值、全部 256 种空值位图和不足 32 字节的数据。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
