# 页面批注接口草案

建议导入名为 `publish_pdfannot`。以下为讨论用伪签名，未承诺 K ABI。

```text
add_annotation(input, options) -> Result
pdfannot_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 出版文档和目标格式，首个夹具使用「为页面批注构造最小有效出版文档和目标格式，调用 add_annotation。对照组覆盖跨页内容、链接和混排文字」 |
| 成功 | 返回页面或出版资源，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少字体或外部资源时保留诊断 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
