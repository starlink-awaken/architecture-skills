# ADR 模板

本目录包含 ADR (Architecture Decision Record) 的标准模板。

## 模板类型

| 模板 | 文件 | 描述 |
|------|------|------|
| MADR | `madr.md` | Markdown ADR (推荐) |
| Nygard | `nygard.md` | 原始 Nygard 格式 |
| 简化 | `simple.md` | 简化版 |

## MADR 模板 (推荐)

```markdown
# ADR-XXX: [决策标题]

## Status
[Proposed | Accepted | Deprecated | Superseded]

## Date
YYYY-MM-DD

## Context
[需要决策的问题背景]

## Decision
[决策内容]

## Consequences
### Positive
- [正面后果1]

### Negative
- [负面后果1]

### Neutral
- [中性后果]

## Alternatives Considered
### Alternative 1: [方案名称]
- Pros: [优点]
- Cons: [缺点]

### Alternative 2: [方案名称]
- Pros: [优点]
- Cons: [缺点]

## Notes
[补充说明]
```

## 使用方法

```bash
# 使用CLI创建
adr-new "采用微服务"

# 或复制模板
cp madr.md docs/adr/ADR-001-xxx.md
```

## ADR 索引模板

```markdown
# Architecture Decision Records

## 统计

| 状态 | 数量 |
|------|------|
| Proposed | X |
| Accepted | X |
| Deprecated | X |

## 记录列表

| ID | 标题 | 状态 | 日期 |
|----|------|------|------|
| ADR-001 | [标题] | Accepted | 2026-01-01 |
```
