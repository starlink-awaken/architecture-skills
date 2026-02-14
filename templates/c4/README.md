# C4 模板

本目录包含 C4 模型的标准模板。

## 文件说明

| 文件 | 描述 |
|------|------|
| `context-template.md` | Level 1 系统上下文模板 |
| `container-template.md` | Level 2 容器模板 |
| `component-template.md` | Level 3 组件模板 |

## 使用方法

```bash
# 复制模板
cp context-template.md my-system-context.md

# 或使用CLI
c4-generate system
```

## Mermaid C4 扩展

需要在支持 C4 的 Markdown 预览器中使用，或使用：

- [Mermaid Live Editor](https://mermaid.live/)
- [Kroki](https://kroki.io/)
- [PlantUML](http://plantuml.com/)

## 示例

### Context

```mermaid
C4Context
    title System Context

    Person(user, "User")
    System(system, "System")

    Rel(user, system, "Uses")
```
