# 🏗️ Architecture Skills (独立版)

> 复杂系统架构建模与方法论工具集 - **无需PAI/Claude Code即可使用**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![CLI Tools](https://img.shields.io/badge/CLI-Tools-blue.svg)](#-快速开始)

## 📦 包含的工具

| 工具 | 描述 | 独立使用 |
|------|------|----------|
| **architecture-design** | 架构建模方法论 | ✅ |
| **c4-modeling** | C4模型可视化 | ✅ |
| **formal-methods** | TLA+/Alloy验证 | ✅ |
| **adr-management** | 架构决策记录 | ✅ |

## ✨ 特性

- **零依赖**: 不需要 PAI/Claude Code
- **CLI优先**: 完整的命令行工具
- **模板化**: 开箱即用的模板
- **可扩展**: 易于集成到其他系统

## 🚀 快速开始

### 方式1: CLI工具

```bash
# 克隆项目
git clone https://github.com/starlink-awaken/pai-architecture-skills.git
cd pai-architecture-skills

# 添加到 PATH
export PATH=$PATH:$(pwd)/bin

# 使用命令
arch-new "我的系统设计"
c4-generate system
adr-new "采用微服务"
tla-verify protocol
```

### 方式2: 模板直接使用

```bash
# 直接使用模板
cp -r templates/c4-system ~/my-project/architecture/
cp templates/adr/template.md ~/my-project/docs/adr/
```

### 方式3: 集成到现有项目

```bash
# 作为子模块
git submodule add https://github.com/starlink-awaken/pai-architecture-skills.git tools/architecture
```

## 📁 项目结构

```
pai-architecture-skills/
├── README.md              # 本文件
├── LICENSE                # MIT 许可证
├── bin/                  # CLI 工具
│   ├── arch-new          # 新建架构设计
│   ├── c4-generate      # C4图生成
│   ├── adr-new          # 新建ADR
│   └── tla-verify       # TLA+验证
├── templates/            # 模板
│   ├── c4/
│   ├── adr/
│   └── tla/
├── docs/                 # 文档
│   ├── guide.md
│   └── reference.md
└── scripts/              # 辅助脚本
    └── init.sh
```

## 🛠️ CLI 命令

### arch-new - 新建架构设计

```bash
# 交互式创建
arch-new

# 指定名称
arch-new "AI Agent系统"

# 指定输出目录
arch-new "系统设计" -o ~/projects/myapp/architecture/
```

### c4-generate - 生成C4图

```bash
# 交互式
c4-generate

# 从配置生成
c4-generate config.yaml

# 输出Mermaid
c4-generate system --format mermaid > diagram.mmd
```

### adr-new - 新建ADR

```bash
# 交互式创建
adr-new

# 指定标题
adr-new "采用PostgreSQL"

# 指定模板
adr-new "决策" -t madr
```

### tla-verify - TLA+验证

```bash
# 验证spec
tla-verify spec.tla

# 检查不变式
tla-verify spec.tla -i Invariance

# 指定工作区
tla-verify spec.tla -w /tmp/tla-workspace/
```

## 📋 工作流示例

### 完整架构设计流程

```bash
# 1. 新建架构设计
arch-new "AI数字生命系统"

# 2. 生成C4图
c4-generate system

# 3. 记录架构决策
adr-new "采用文件系统存储"
adr-new "使用Protocol状态机"

# 4. (可选) 形式化验证
tla-verify protocols.tla
```

### 输出示例

```bash
$ c4-generate system
🎯 Generating C4 Model for: AI数字生命系统

✓ Created: architecture/c4/context.md
✓ Created: architecture/c4/container.md
✓ Created: architecture/c4/component.md
✓ Created: architecture/diagrams/

$ adr-new "采用文件系统存储"
📝 Creating ADR: ADR-001-采用文件系统存储.md

Title: 采用文件系统存储
Status: Proposed
Context: [自动填充]

✓ Saved to: docs/adr/ADR-001-采用文件系统存储.md
```

## 🔧 配置

### 配置文件

创建 `.arch-skills.yaml`:

```yaml
project:
  name: "我的项目"
  output: "./architecture"

adr:
  directory: "./docs/adr"
  template: "madr"

c4:
  format: "mermaid"
  theme: "default"
```

### 环境变量

```bash
export ARCH_SKILLS_OUTPUT="./docs/architecture"
export ARCH_SKILLS_TEMPLATE="./templates"
export ARCH_SKILLS_NOTIFY=false  # 禁用通知
```

## 📚 文档

- [使用指南](docs/guide.md)
- [命令行参考](docs/reference.md)
- [模板说明](templates/README.md)

## 🤝 贡献

欢迎贡献！请阅读 [贡献指南](CONTRIBUTING.md)。

## 📄 许可证

MIT License - 查看 [LICENSE](LICENSE)。

---

**独立版本** | 不依赖 PAI/Claude Code
