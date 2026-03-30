---
name: daily-weekly-report
description: 日报/周报自动生成助手 — 支持自学习风格、最终版归档、昨日计划追踪。通过 Telegram 对话收集素材，定时或手动生成日报/周报，越用越贴合个人文风。
---

# 日报/周报自动生成 Skill

## 功能概览

- 📝 **素材收集**：通过 `#日报`、`记一下`、`#补录` 等触发词随时记录工作内容
- 📊 **自动生成**：按固定格式（今日工作 → 明日计划 → 其他事项）生成日报；按（本周完成 → 下周计划 → 项目进展）生成周报
- 🔁 **自学习风格**：提交 `#日报最终版` / `#周报最终版` 后自动归档并提炼风格，下次生成时"像素级模仿"
- 🔍 **昨日计划追踪**：自动对比今日工作与昨天的明日计划，未完成项主动追问
- ⏰ **定时推送**：可配置 cron 定时生成日报/周报并通过 Telegram 推送

## 首次安装

### 方式一：手动安装

```bash
# 1. 将此目录复制到你的 OpenClaw skills 目录
cp -r daily-weekly-report-skill/ ~/.openclaw/skills/daily-weekly-report/

# 2. 运行初始化脚本
bash ~/.openclaw/skills/daily-weekly-report/scripts/init.sh
```

### 方式二：直接初始化 workspace

```bash
# 如果你只想用模板初始化一个新的 workspace-subbot
bash /path/to/daily-weekly-report-skill/scripts/init.sh /path/to/your/workspace-subbot
```

初始化脚本会：
1. 创建所需目录结构（`daily-reports/`、`weekly-reports/`、`final-reports/`、`memory/`）
2. 复制模板文件到 workspace
3. 引导你填写个人信息（名字、角色、项目等）
4. 可选：注册 cron 定时任务

## 文件说明

| 文件 | 用途 |
|------|------|
| `templates/AGENTS.md` | 会话路由规则，定义触发词和归档逻辑 |
| `templates/SOUL.md` | 核心生成流程和文风模仿指令 |
| `templates/MEMORY.md` | 长期记忆：格式规范、排序规则、周报整合规则 |
| `templates/IDENTITY.md.example` | 身份模板（名字、角色、emoji） |
| `templates/USER.md.example` | 用户画像模板（称呼、职业、项目） |
| `templates/HEARTBEAT.md` | 健康检查配置 |
| `scripts/init.sh` | 一键初始化脚本 |
| `examples/` | 示例日报、周报，供参考 |

## 使用流程

### 日常素材录入

随时通过 Telegram 发消息给 bot：

```
#日报 完成了 AI 助手 V3.0 的测试用例评审
记一下 跟产品对齐了排班规则的边界逻辑
#补录 上午处理了 3 个售后工单
```

### 生成日报

```
帮我生成日报
```

Bot 会自动执行 7 步流程：读规则 → 读风格 → 读今天素材 → 读昨天素材 → 读辅助素材 → 格式输出 → 风格模仿

### 提交最终版（触发风格学习）

```
#日报最终版
[把你修改后的最终版贴在这里]
```

Bot 会归档到 `final-reports/daily/` 并自动更新风格摘要。**越提交越准**。

### 周报同理

```
帮我生成周报
#周报最终版 [最终版内容]
```

## 自定义

### 添加固定日报内容

编辑 workspace 中的 `MEMORY.md`，在「固定日报内容」段落添加你每天都要写的重复条目。

### 修改日报/周报格式

编辑 `MEMORY.md` 中的「日报固定格式」和「周报固定格式」段落。

### 调整定时任务

```bash
# 查看当前 cron 任务
openclaw cron list

# 修改时间（如改为 18:00 推送日报）
openclaw cron update <job-id> --schedule "0 18 * * 1-4"
```
