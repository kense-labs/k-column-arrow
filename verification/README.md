# 有限域契约验证

- 实现提交 `9c8b6334f3fb06bceaf077fa2d828582c0d94579`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为复制 Arrow Int32 小端值缓冲和低位优先有效位图，最多 256 行。没有 IPC、FFI 或零拷贝。
- [独立判据及枚举](model.k) 生成 512 个观察值，期望为真的有 256 个，为假的有 256 个。
- 输入边界为8 个值、全部 256 种空值位图和不足 32 字节的数据。
- 契约文件 SHA-256 为 `518fe3d1aa8803f20d041d243ad0c14ab6d6887b3dabcecca4d6ad80db7375e0`。

## 结果

```text
states: 1023 generated, 512 distinct, 0 left on queue, depth 2
actions (times enabled): Done=511 Evaluate=511
VERDICT: PASS
states: 1025 generated, 513 distinct, 0 left on queue, depth 2
actions (times enabled): Done=512 Evaluate=512
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if n < 0 || n > 256 || bytes.len < n * 4 || (mask.len > 0 && mask.len < (n + 7) / 8) { return false; }` 改为 `    if n < 0 || n > 256 || bytes.len <= n * 4 || (mask.len > 0 && mask.len < (n + 7) / 8) { return false; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
