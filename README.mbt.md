# 标题透镜 TitleLens

中文自媒体标题分析工具，用 [MoonBit](https://www.moonbitlang.cn) 实现，纯本地运行，不依赖外部服务。

输入一个标题，输出三维评分与可执行的修改建议：

- **好奇感**：为什么 / 到底 / 居然 / 问号 / 数字等钩子
- **争议感**：别再 / 放弃 / 凭什么等明确站队表达
- **揭秘感**：原来 / 答案 / 关键在于等结论承诺
- **风险检查**：夸大词（震惊、保证、一夜暴富…）、长度、感叹号过载

评分规则完全透明：每个分数都能追溯到命中的关键词（见 `lexicon.mbt`），没有黑箱模型。

## 安装

先安装 MoonBit 工具链：<https://www.moonbitlang.cn/download>

```bash
git clone https://github.com/simonxu1026-hue/titlelens-moonbit
cd titlelens-moonbit
moon test
```

## 用法

分析单个标题：

```bash
moon run cmd/main -- "绍兴这座800年老桥，桥面为什么故意修成八字？"
```

输出：

```text
标题：绍兴这座800年老桥，桥面为什么故意修成八字？
总分 44（好奇 59 / 争议 15 / 揭秘 21）
长度 23 字，数字 3 个，问号 1 个
命中词 好奇[为什么] 争议[无] 揭秘[无]
→ 争议感偏弱：可以明确站队，如「别再…」「放弃吧」引出不同意见
→ 揭秘感偏弱：加「原来/答案是/关键在于」，承诺一个具体结论
```

多个候选标题批量对比排序：

```bash
moon run cmd/main -- "家里旺不旺，你就看这3点" "中年人体检注意事项" "震惊！这个神器保证一夜暴富"
```

## 作为库使用

```moonbit nocheck
let report = @titlelens.analyze("家里旺不旺，你就看这3点")
println(@titlelens.format_report(report))
let ranked = @titlelens.rank(["标题一", "标题二"])
```

## 项目结构

| 文件 | 内容 |
| --- | --- |
| `features.mbt` | 长度、数字、标点等特征提取 |
| `lexicon.mbt` | 三维关键词库与夸大词库 |
| `score.mbt` | 三维评分与总分 |
| `advice.mbt` | 风险警告与修改建议 |
| `report.mbt` | 报告结构、格式化、批量排序 |
| `cmd/main/` | 命令行入口 |

## 许可证

MIT
