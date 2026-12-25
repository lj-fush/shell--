#!/bin/bash
# ============================================================
# logcheck.sh —— 模拟题第 20 题的加强版（日志巡检）
# 功能：检查日志文件是否存在；统计 error 行数（忽略大小写）
#       并写入报告文件；同时演示退出码的用法
# 用法：bash logcheck.sh [日志文件]      默认 /var/log/messages
# ============================================================

logfile=${1:-/var/log/messages}
outfile=/tmp/err.log

echo "===== 日志巡检：$logfile ====="

if [ -f "$logfile" ]; then
    grep -i "error" "$logfile" > "$outfile"
    n=$(wc -l < "$outfile")
    echo "共发现 $n 条错误"
    echo "错误明细已保存到：$outfile"
    if (( n > 0 )); then
        echo "---- 前 5 条 ----"
        head -n 5 "$outfile"
        exit 1          # 有错误 → 返回非 0，便于被别的脚本判断
    fi
else
    echo "日志文件不存在"
    exit 2
fi

exit 0
