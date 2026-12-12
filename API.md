# 框选过滤接口草案

建议导入名为 `visual_brush`。以下为讨论用伪签名，未承诺 K ABI。

```text
select_points(input, options) -> Result
brush_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 数据系列与视口参数，首个夹具使用「为框选过滤构造最小有效数据系列与视口参数，调用 select_points。对照组覆盖常数列、负值和空系列」 |
| 成功 | 返回图元及交互映射，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺失值不得产生非法绘图坐标 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
