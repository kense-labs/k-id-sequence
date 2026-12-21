# 持久化序列接口草案

建议导入名为 `id_sequence`。以下为讨论用伪签名，未承诺 K ABI。

```text
reserve_range(seq: Sequence&, count: i64, out: IdRange&) -> i64
next_one(seq: Sequence&, id_out: i64&) -> i64
available_ids(seq: Sequence) -> i64
is_exhausted(seq: Sequence) -> bool
peek_next(seq: Sequence) -> i64
reset_sequence(seq: Sequence&, start_id: i64, max_id: i64) -> i64
range_contains(r: IdRange, id: i64) -> bool
sequence_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为持久化序列构造最小有效标识参数与数据源，调用 reserve_range。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
