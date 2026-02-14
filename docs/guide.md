# Architecture Skills 使用指南

## 概述

Architecture Skills 是一个独立的架构建模工具集，不依赖任何 AI 系统。

## 快速开始

### 1. 安装

```bash
# 克隆项目
git clone https://github.com/starlink-awaken/pai-architecture-skills.git
cd pai-architecture-skills

# 安装
./scripts/init.sh

# 或手动添加到PATH
export PATH=$PATH:$(pwd)/bin
```

### 2. 创建新项目

```bash
# 新建架构设计项目
arch-new "AI数字生命系统"

# 这会创建:
# .
# ├── README.md
# ├── c4/
# │   ├── context.md
# │   ├── container.md
# │   └── component.md
# ├── adr/
# └── tla/
```

### 3. 生成架构图

```bash
# 交互式生成
c4-generate

# 指定标题
c4-generate -t "我的系统"

# 输出到指定目录
c4-generate -o ./docs/architecture/c4
```

### 4. 记录架构决策

```bash
# 交互式创建
adr-new

# 指定标题
adr-new "采用文件系统存储"

# 指定ADR ID
adr-new "采用微服务" -i 005
```

### 5. TLA+ 验证

```bash
# 验证spec
tla-verify protocol.tla

# 检查特定不变式
tla-verify protocol.tla -c TypeOK

# 指定工作区
tla-verify spec.tla -w /tmp/tla-workspace
```

## 详细命令

### arch-new

```
用法: arch-new [OPTIONS] [PROJECT_NAME]

选项:
  -o, --output DIR    输出目录
  -t, --template NAME 使用模板
  -h, --help          显示帮助

示例:
  arch-new "AI系统"
  arch-new "新系统" -o ~/projects/myapp
```

### c4-generate

```
用法: c4-generate [OPTIONS] [CONFIG_FILE]

选项:
  -f, --format FORMAT  输出格式 (mermaid|plantuml|json)
  -o, --output DIR    输出目录
  -t, --title TITLE   图表标题
  -h, --help          显示帮助

示例:
  c4-generate
  c4-generate system.yaml
  c4-generate -t "我的系统" --format mermaid
```

### adr-new

```
用法: adr-new [OPTIONS] [TITLE]

选项:
  -o, --output DIR    输出目录
  -t, --template TEMPLATE 模板 (madr|nfg)
  -i, --id ID        ADR编号
  -h, --help        显示帮助

示例:
  adr-new
  adr-new "采用PostgreSQL"
  adr-new "决策" -i 010
```

### tla-verify

```
用法: tla-verify [OPTIONS] SPEC_FILE

选项:
  -c, --check INVARIANT  检查不变式
  -w, --workspace DIR    工作区目录
  -m, --model MODEL      模型名称
  -d, --depth DEPTH     检查深度
  -h, --help           显示帮助

示例:
  tla-verify protocol.tla
  tla-verify spec.tla -c TypeOK
  tla-verify spec.tla -w /tmp/tla
```

## 工作流示例

### 完整架构设计流程

```bash
# 1. 创建项目
arch-new "AI数字生命系统"
cd architecture-ai-digital-life

# 2. 生成C4架构图
c4-generate -t "AI数字生命系统"

# 3. 记录架构决策
adr-new "采用文件系统存储"
adr-new "使用Protocol状态机"
adr-new "采用四角色系统"

# 4. (可选) 形式化验证
tla-verify protocols.tla
```

### 渐进式改进流程

```bash
# 每次迭代
adr-new "改进存储方案"  # 记录决策
c4-generate -t "新架构" # 更新架构图

# 验证关键逻辑
tla-verify new-protocol.tla
```

## 配置

### 环境变量

```bash
# 输出目录
export ARCH_SKILLS_OUTPUT="./docs/architecture"

# 模板目录
export ARCH_SKILLS_TEMPLATE="./templates"

# 禁用通知
export ARCH_SKILLS_NOTIFY=false

# TLA+ 工作区
export ARCH_SKILLS_TLA_WORKSPACE="/tmp/tla"
```

### 配置文件

创建 `.arch-skills.yaml`:

```yaml
project:
  name: "我的项目"
  output: "./architecture"

adr:
  directory: "./docs/adr"
  template: "madr"
  auto_number: true

c4:
  format: "mermaid"
  theme: "default"
  output: "./diagrams"

tla:
  workspace: "/tmp/tla-verification"
  depth: 10
  auto_check: true
```

## 模板

### C4 模板

位置: `templates/c4/`

- `context-template.md` - Level 1
- `container-template.md` - Level 2
- `component-template.md` - Level 3

### ADR 模板

位置: `templates/adr/`

- `madr.md` - Markdown ADR (推荐)
- `nygard.md` - Nygard 格式
- `simple.md` - 简化版

### TLA+ 模板

位置: `templates/tla/`

- `protocol.tla` - 状态机
- `concurrency.tla` - 并发
- `basic.tla` - 基础

## 故障排除

### 命令未找到

```bash
# 检查PATH
echo $PATH

# 手动添加到PATH
export PATH=$PATH:~/path/to/bin
```

### TLA+ 验证失败

```bash
# 安装 TLA+ Toolbox
# https://lamport.azurewebsites.net/tla/tla.html

# 或使用 Docker
docker run -v $(pwd):/workspace lamport/tla-toolbox
```

### 模板未找到

```bash
# 检查环境变量
echo $ARCH_SKILLS_TEMPLATE

# 使用绝对路径
c4-generate -o /absolute/path
```

## 进阶

### 集成到现有项目

```bash
# 作为子模块
git submodule add https://github.com/starlink-awaken/pai-architecture-skills.git tools/arch-skills

# 使用相对路径
export PATH=$PATH:$(pwd)/tools/arch-skills/bin
```

### CI/CD 集成

```yaml
# .github/workflows/architecture.yml
name: Architecture Check

on: [push, pull_request]

jobs:
  adr:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - run: |
          export PATH=$PATH:${{ github.workspace }}/bin
          adr-new "Auto Decision" || true

  c4:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - run: |
          export PATH=$PATH:${{ github.workspace }}/bin
          c4-generate
```

## 相关链接

- [C4 Model](https://c4model.com/)
- [TLA+](https://lamport.azurewebsites.net/tla/tla.html)
- [Alloy](https://alloytools.org/)
- [ADR](https://adr.github.io/)
