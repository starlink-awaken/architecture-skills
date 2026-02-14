# TLA+ 模板

本目录包含 TLA+ 形式化验证的模板。

## 模板文件

| 文件 | 描述 |
|------|------|
| `protocol.tla` | Protocol 状态机模板 |
| `concurrency.tla` | 并发系统模板 |
| `basic.tla` | 基础模板 |

## 使用方法

```bash
# 验证模板
tla-verify protocol.tla

# 检查特定不变式
tla-verify protocol.tla -c TypeOK
```

## Protocol 状态机模板

```tla
----------------------------- MODULE protocol ----------------------------
\* Protocol State Machine Template
\* 用途: 验证协议状态转换

EXTENDS Naturals, Sequences

VARIABLE
    \* @type: Str;
    state,
    \* @type: Seq(Str);
    history

\* 状态集合 - 根据实际协议修改
States == {"idle", "R", "A", "B", "C", "D", "H"}

\* 初始化
Init ==
    /\ state = "idle"
    /\ history = <<>>

\* 协议转换规则 - 根据实际协议修改
Next ==
    \/ /\ state = "idle"
       /\ state' = "R"
    \/ /\ state = "R"
       /\ state' \in {"A", "B", "idle"}
    \/ /\ state = "A"
       /\ state' \in {"C", "idle"}
    \/ /\ state = "B"
       /\ state' \in {"C", "idle"}
    \/ /\ state = "C"
       /\ state' \in {"D", "idle"}
    \/ /\ state = "D"
       /\ state' = "idle"
    \/ /\ state = "H"
       /\ state' = "idle"

\* 完整规格
Spec == Init /\ [][Next]_<<state, history>>

\* 类型不变量
TypeOK ==
    /\ state \in States
    /\ history \in Seq(States)

\* 关键不变量 - 根据实际需求修改
NoStuck ==
    [] (state # "idle" => <> (state = "idle"))

\* 活性: 每个状态最终都能到达idle
Liveness ==
    [] (state \in States \ {"idle"} => <> state = "idle")

===================================================================
```

## 验证命令

```bash
# 安装 TLA+ Toolbox
# https://lamport.azurewebsites.net/tla/tla.html

# 或使用 Docker
docker run -v $(pwd):/workspace lamport/tla-toolbox

# 运行 TLC
cd /workspace
tlc -modelchecking -depth 100 Protocol.tla
```
