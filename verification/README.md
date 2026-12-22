# 有限域契约验证

- 实现提交 `3dd839fe44fbf3da27266fc936697cf6c39c5147`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为前端 TypeScript 接口确定性生成器 (export interface Name { field?: type; })，校验标识符与源类型映射，同一输入重复生成字节完全一致。
- [独立判据及枚举](model.k) 生成 33 个观察值，期望为真的有 7 个，为假的有 26 个。
- 输入边界为覆盖合法/非法接口名、可选字段 ? 修饰与支持/不支持字段类型共 32 组样本。
- 契约文件 SHA-256 为 `369236f85a65e9e11fca9eef67d55b0f77b531265747cfa7dd2b9f68a2054f9f`。

## 结果

```text
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
states: 67 generated, 34 distinct, 0 left on queue, depth 2
actions (times enabled): Done=33 Evaluate=33
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !schema_typescript_core::is_ident(iface_name) {` 改为 `if !schema_typescript_core::is_ident(iface_name) && false {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
