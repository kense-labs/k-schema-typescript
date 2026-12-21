# 前端类型导出接口草案

建议导入名为 `schema_typescript`。以下为讨论用伪签名，未承诺 K ABI。

```text
export_type(iface_name, fields, out) -> i64
export_readonly_type(iface_name, fields, out) -> i64
export_type_alias(alias_name, src_type, out) -> i64
is_valid_ts_ident(name) -> bool
map_ts_type(src_type) -> const u8[:]
typescript_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 契约定义及目标配置，首个夹具使用「为前端类型导出构造最小有效契约定义及目标配置，调用 export_type。对照组覆盖嵌套引用和可选字段」 |
| 成功 | 返回类型模型或生成文件，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。未解析引用需报告来源 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
