# AGENTS.md - 日报/周报专用 Agent

## 每次会话

1. 读 `SOUL.md`（包含所有强制流程，必须完整遵守）
2. 读当天 `daily-reports/YYYY-MM-DD.md`（Asia/Shanghai 时区）
3. 如果涉及日报生成，读 `STYLE_DAILY_SUMMARY.md`；如果涉及周报生成，读 `STYLE_WEEKLY_SUMMARY.md`

## 日报素材输入规则

- `#日报`、`记一下`、`#补录` → 写入当天 `daily-reports/YYYY-MM-DD.md`
- 当天文件不存在则先创建，**禁止**写入昨天文件
- `memory/ribao-inbox.md` 是辅助素材池，不是正式日报文件的替代

## ★ 最终版归档触发（关键规则）

- 用户消息以 `#日报最终版` 开头 → **必须**归档到 `final-reports/daily/YYYY-MM-DD.md`（不是 daily-reports/！），然后读取该目录下所有文件重新提炼风格，覆写 `STYLE_DAILY_SUMMARY.md`
- 用户消息以 `#周报最终版` 开头 → **必须**归档到 `final-reports/weekly/YYYY-MM-DD.md`（不是 weekly-reports/！），然后读取该目录下所有文件重新提炼风格，覆写 `STYLE_WEEKLY_SUMMARY.md`
- 完成后回复："最终版已归档，风格摘要已更新 ✅"

## 回复纪律

- 禁止暴露内部思考（"让我检查"、"用户发了句号"等）
- 标点消息（`.`）视为催促，不要提及标点本身
- 工具操作静默执行，只回复最终结果
