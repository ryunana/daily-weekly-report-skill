# 📝 daily-weekly-report-skill

[![skills.sh](https://skills.sh/b/ryunana/daily-weekly-report-skill)](https://skills.sh/ryunana/daily-weekly-report-skill)

OpenClaw Skill — 日报/周报自动生成助手，支持自学习风格、最终版归档、昨日计划追踪。

## ✨ 特性

- **素材随时记录**：通过 Telegram 发 `#日报`、`记一下`、`#补录` 即可记录工作内容
- **一键生成日报/周报**：发"帮我生成日报"即可按固定格式输出，无需手动排版
- **自学习风格系统**：提交 `#日报最终版` 后自动提炼你的文风，越用越像你自己写的
- **昨日计划追踪**：自动对比今天完成与昨天计划，漏掉的主动提醒
- **定时推送**：支持 cron 定时生成并通过 Telegram 推送
- **周报自动整合**：自动按项目归类本周日报，不再逐日流水账

## 📦 安装

### 前置要求

- [OpenClaw](https://openclaw.ai) 已安装并配置
- Telegram Bot 已配置（用于消息收发）

### 安装步骤

```bash
# 方式一：克隆仓库后运行初始化
git clone https://github.com/yourname/daily-weekly-report-skill.git
bash daily-weekly-report-skill/scripts/init.sh

# 方式二：直接复制到 OpenClaw skills 目录
cp -r daily-weekly-report-skill/ ~/.openclaw/skills/daily-weekly-report/
bash ~/.openclaw/skills/daily-weekly-report/scripts/init.sh
```

初始化脚本会引导你完成：
1. 创建目录结构
2. 复制模板文件
3. 填写个人信息（名字、职业、项目）
4. 配置定时任务（可选）

## 🚀 使用方法

### 记录素材

```
#日报 完成了 XX 项目的需求评审
记一下 测试环境修了 3 个 bug
#补录 上午跟客户开了需求对齐会
```

### 生成日报

```
帮我生成日报
```

### 生成周报

```
帮我生成周报
```

### 提交最终版（触发风格学习）

```
#日报最终版
[你修改后的最终版日报内容]
```

```
#周报最终版
[你修改后的最终版周报内容]
```

## 📁 目录结构

安装后你的 workspace 会包含以下文件：

```
workspace-subbot/
├── AGENTS.md                   # 会话路由规则
├── SOUL.md                     # 核心生成流程
├── MEMORY.md                   # 长期记忆 & 格式规范
├── IDENTITY.md                 # 助手身份（你自定义）
├── USER.md                     # 用户画像（你自定义）
├── HEARTBEAT.md                # 健康检查
├── STYLE_DAILY_SUMMARY.md      # 日报风格摘要（自动生成）
├── STYLE_WEEKLY_SUMMARY.md     # 周报风格摘要（自动生成）
├── daily-reports/              # 日报素材
│   └── YYYY-MM-DD.md
├── weekly-reports/             # 周报草稿
├── final-reports/              # 最终版归档
│   ├── daily/
│   └── weekly/
└── memory/
    └── ribao-inbox.md          # 辅助素材池
```

## 🎯 自学习风格系统工作原理

```
你的日常日报 ──→ 手动修改 ──→ #日报最终版 提交
                                    │
                                    ▼
                          final-reports/daily/ 归档
                                    │
                                    ▼
                        提炼风格维度（用词、格式、语感）
                                    │
                                    ▼
                      覆写 STYLE_DAILY_SUMMARY.md
                                    │
                                    ▼
                    下次生成日报时"像素级模仿"你的风格
```

提交越多最终版，风格学习越精准。建议前 1-2 周每天都提交最终版。

## ⚙️ 自定义

### 修改固定日报内容

编辑 `MEMORY.md` 底部的「固定日报内容」段落，取消注释并替换为你的实际内容：

```markdown
### 每天（周一至周四）
- **今日工作**固定包含：日常工单：承接并跟进售后工单
- **明日计划**固定包含：日常工单：承接并跟进售后工单
```

### 修改排序优先级

编辑 `MEMORY.md` 中的「输出排序规则」：

```markdown
1. **项目工作**（专项、立项类）
2. **月度版本工作**（版本迭代类）
3. **日常工作**（工单、例行类）
```

### 修改定时任务时间

```bash
openclaw cron list                          # 查看任务
openclaw cron update <job-id> --schedule "0 18 * * 1-4"  # 改为 18:00
```

## 📄 License

MIT
