#!/bin/bash
# daily-weekly-report-skill 初始化脚本
# 用法: bash init.sh [workspace-path]

set -e

# 颜色
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"

# 确定 workspace 路径
if [ -n "$1" ]; then
    WORKSPACE="$1"
else
    WORKSPACE="$HOME/.openclaw/workspace-subbot"
fi

echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${CYAN}  📝 日报/周报助手 — 初始化向导${NC}"
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "目标 workspace: ${GREEN}$WORKSPACE${NC}"
echo ""

# 创建目录结构
echo -e "${YELLOW}[1/5] 创建目录结构...${NC}"
mkdir -p "$WORKSPACE/daily-reports"
mkdir -p "$WORKSPACE/weekly-reports"
mkdir -p "$WORKSPACE/final-reports/daily"
mkdir -p "$WORKSPACE/final-reports/weekly"
mkdir -p "$WORKSPACE/memory"
mkdir -p "$WORKSPACE/.openclaw"
echo "  ✅ daily-reports/"
echo "  ✅ weekly-reports/"
echo "  ✅ final-reports/daily/"
echo "  ✅ final-reports/weekly/"
echo "  ✅ memory/"

# 复制模板文件
echo ""
echo -e "${YELLOW}[2/5] 复制模板文件...${NC}"

copy_if_not_exists() {
    local src="$1"
    local dst="$2"
    local name="$(basename "$dst")"
    if [ -f "$dst" ]; then
        echo "  ⏭️  $name 已存在，跳过"
    else
        cp "$src" "$dst"
        echo "  ✅ $name"
    fi
}

copy_if_not_exists "$TEMPLATE_DIR/AGENTS.md" "$WORKSPACE/AGENTS.md"
copy_if_not_exists "$TEMPLATE_DIR/SOUL.md" "$WORKSPACE/SOUL.md"
copy_if_not_exists "$TEMPLATE_DIR/MEMORY.md" "$WORKSPACE/MEMORY.md"
copy_if_not_exists "$TEMPLATE_DIR/HEARTBEAT.md" "$WORKSPACE/HEARTBEAT.md"

# IDENTITY 和 USER 从 .example 复制
if [ ! -f "$WORKSPACE/IDENTITY.md" ]; then
    cp "$TEMPLATE_DIR/IDENTITY.md.example" "$WORKSPACE/IDENTITY.md"
    echo "  ✅ IDENTITY.md (从模板创建)"
else
    echo "  ⏭️  IDENTITY.md 已存在，跳过"
fi

if [ ! -f "$WORKSPACE/USER.md" ]; then
    cp "$TEMPLATE_DIR/USER.md.example" "$WORKSPACE/USER.md"
    echo "  ✅ USER.md (从模板创建)"
else
    echo "  ⏭️  USER.md 已存在，跳过"
fi

# 创建辅助素材池
if [ ! -f "$WORKSPACE/memory/ribao-inbox.md" ]; then
    cat > "$WORKSPACE/memory/ribao-inbox.md" << 'EOF'
# 日报素材池

> 用途：沉淀当天可用于日报的素材，供 bot 统一读取。
> 规则：只追加，不覆盖；按日期分组；尽量写成"项目 + 结果/状态 + 下一步"。
EOF
    echo "  ✅ memory/ribao-inbox.md"
else
    echo "  ⏭️  memory/ribao-inbox.md 已存在，跳过"
fi

# 创建初始风格文件（空）
if [ ! -f "$WORKSPACE/STYLE_DAILY_SUMMARY.md" ]; then
    cat > "$WORKSPACE/STYLE_DAILY_SUMMARY.md" << 'EOF'
# 日报风格摘要 (STYLE_DAILY_SUMMARY.md)

> 此文件由 bot 根据 `final-reports/daily/` 中的历史最终版自动提炼生成。
> 每次用户发送 `#日报最终版` 时自动更新。请勿手动编辑。

（尚未提交过最终版，风格摘要为空。请在使用一段时间后通过 `#日报最终版` 提交你的第一份最终版日报，bot 将自动开始学习你的风格。）
EOF
    echo "  ✅ STYLE_DAILY_SUMMARY.md (初始空版)"
fi

if [ ! -f "$WORKSPACE/STYLE_WEEKLY_SUMMARY.md" ]; then
    cat > "$WORKSPACE/STYLE_WEEKLY_SUMMARY.md" << 'EOF'
# 周报风格摘要 (STYLE_WEEKLY_SUMMARY.md)

> 此文件由 bot 根据 `final-reports/weekly/` 中的历史最终版自动提炼生成。
> 每次用户发送 `#周报最终版` 时自动更新。请勿手动编辑。

（尚未提交过最终版，风格摘要为空。请在使用一段时间后通过 `#周报最终版` 提交你的第一份最终版周报，bot 将自动开始学习你的风格。）
EOF
    echo "  ✅ STYLE_WEEKLY_SUMMARY.md (初始空版)"
fi

# 收集个人信息
echo ""
echo -e "${YELLOW}[3/5] 个性化配置...${NC}"
echo ""

read -p "  你的名字/称呼 (如: keven): " USER_NAME
read -p "  助手名字 (如: 阿牛，直接回车用默认 '小助手'): " BOT_NAME
read -p "  助手 emoji (如: 🐂，直接回车用默认 📝): " BOT_EMOJI
read -p "  你的职业 (如: B 端产品经理): " USER_JOB
read -p "  近期项目 (逗号分隔，如: XX系统V2.0, YY看板): " USER_PROJECTS

BOT_NAME="${BOT_NAME:-小助手}"
BOT_EMOJI="${BOT_EMOJI:-📝}"

# 写入 IDENTITY.md
cat > "$WORKSPACE/IDENTITY.md" << EOF
# IDENTITY.md

- **Name:** $BOT_NAME
- **Role:** ${USER_NAME} 的日报/周报助手
- **Emoji:** $BOT_EMOJI
EOF
echo "  ✅ IDENTITY.md 已更新"

# 写入 USER.md
cat > "$WORKSPACE/USER.md" << EOF
# USER.md

- **称呼:** $USER_NAME
- **语言:** 简体中文
- **职业:** $USER_JOB
- **近期项目:** $USER_PROJECTS
- **日报格式偏好:** 按项目归类，相同项目合并；结构：今日完成 → 明日计划 → 风险备注
EOF
echo "  ✅ USER.md 已更新"

# Cron 定时任务
echo ""
echo -e "${YELLOW}[4/5] 定时任务配置...${NC}"
echo ""
read -p "  是否注册 cron 定时任务？(y/n，默认 y): " SETUP_CRON
SETUP_CRON="${SETUP_CRON:-y}"

if [ "$SETUP_CRON" = "y" ] || [ "$SETUP_CRON" = "Y" ]; then
    read -p "  日报推送时间 (HH:MM 格式，默认 17:30): " DAILY_TIME
    read -p "  周报推送时间 (HH:MM 格式，默认 14:00): " WEEKLY_TIME
    read -p "  你的 Telegram user ID (纯数字): " TG_USER_ID

    DAILY_TIME="${DAILY_TIME:-17:30}"
    WEEKLY_TIME="${WEEKLY_TIME:-14:00}"

    DAILY_HOUR="${DAILY_TIME%%:*}"
    DAILY_MIN="${DAILY_TIME##*:}"
    WEEKLY_HOUR="${WEEKLY_TIME%%:*}"
    WEEKLY_MIN="${WEEKLY_TIME##*:}"

    # 生成 cron 配置提示
    echo ""
    echo -e "  ${CYAN}请在 OpenClaw 中运行以下命令注册定时任务：${NC}"
    echo ""
    echo "  # 工作日日报 (周一至周四 $DAILY_TIME)"
    echo "  openclaw cron add \\"
    echo "    --name 'weekday-daily-report' \\"
    echo "    --schedule '$DAILY_MIN $DAILY_HOUR * * 1-4' \\"
    echo "    --tz 'Asia/Shanghai' \\"
    echo "    --workspace '$WORKSPACE' \\"
    echo "    --message '请帮我生成今天的日报' \\"
    echo "    --deliver-to 'telegram:$TG_USER_ID'"
    echo ""
    echo "  # 每周五周报 ($WEEKLY_TIME)"
    echo "  openclaw cron add \\"
    echo "    --name 'friday-weekly-report' \\"
    echo "    --schedule '$WEEKLY_MIN $WEEKLY_HOUR * * 5' \\"
    echo "    --tz 'Asia/Shanghai' \\"
    echo "    --workspace '$WORKSPACE' \\"
    echo "    --message '请帮我生成本周的周报' \\"
    echo "    --deliver-to 'telegram:$TG_USER_ID'"
    echo ""

    # 保存 cron 命令到文件方便后续执行
    cat > "$WORKSPACE/.openclaw/setup-cron.sh" << CRONEOF
#!/bin/bash
# 日报定时任务 (周一至周四 $DAILY_TIME)
openclaw cron add \\
  --name 'weekday-daily-report' \\
  --schedule '$DAILY_MIN $DAILY_HOUR * * 1-4' \\
  --tz 'Asia/Shanghai' \\
  --workspace '$WORKSPACE' \\
  --message '请帮我生成今天的日报' \\
  --deliver-to 'telegram:$TG_USER_ID'

# 周报定时任务 (每周五 $WEEKLY_TIME)
openclaw cron add \\
  --name 'friday-weekly-report' \\
  --schedule '$WEEKLY_MIN $WEEKLY_HOUR * * 5' \\
  --tz 'Asia/Shanghai' \\
  --workspace '$WORKSPACE' \\
  --message '请帮我生成本周的周报' \\
  --deliver-to 'telegram:$TG_USER_ID'
CRONEOF
    chmod +x "$WORKSPACE/.openclaw/setup-cron.sh"
    echo -e "  ✅ cron 命令已保存到 ${GREEN}.openclaw/setup-cron.sh${NC}"
    echo "  运行 bash $WORKSPACE/.openclaw/setup-cron.sh 即可注册"
else
    echo "  ⏭️  跳过 cron 配置"
fi

# 完成
echo ""
echo -e "${YELLOW}[5/5] 初始化完成！${NC}"
echo ""
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  ✅ 日报/周报助手已就绪！${NC}"
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "  接下来你可以："
echo "  1. 编辑 $WORKSPACE/MEMORY.md 添加你的固定日报内容"
echo "  2. 通过 Telegram 发送 '#日报 今天做了XXX' 开始记录"
echo "  3. 发送 '帮我生成日报' 让助手生成日报"
echo "  4. 修改后发送 '#日报最终版 [内容]' 触发风格学习"
echo ""
echo "  💡 提示：前几次生成的日报风格可能比较通用，"
echo "  多提交几次 #日报最终版 后，助手会越来越贴合你的个人风格！"
echo ""
