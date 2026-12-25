#!/bin/bash
# ============================================================
# report.sh —— 模拟题第 25 题
# 功能：分析 /var/sales.txt
#   (1) 找出所有包含单词 apple 的行（不区分大小写）
#   (2) 把文件中所有 green（不区分大小写）替换为 GOLD
#   (3) 统计第一列是 banana 的行数
# 用法：bash report.sh [文件路径]      默认 /var/sales.txt
# ============================================================

file=${1:-/var/sales.txt}

if [ ! -e "$file" ]; then
    echo "错误：$file 不存在" >&2
    exit 1
fi
if [ ! -f "$file" ]; then
    echo "错误：$file 不是普通文件" >&2
    exit 2
fi

echo "===== 源文件内容 ====="
cat "$file"

echo
echo "===== (1) 包含 apple 的行（忽略大小写）====="
grep -i 'apple' "$file"
echo "共 $(grep -ci 'apple' "$file") 行"

echo
echo "===== (2) 把 green 替换为 GOLD（忽略大小写，不改原文件）====="
# g = 行内全部替换；I = 忽略大小写（GNU sed）
# 若 sed 不支持 I，改用：sed 's/[gG][rR][eE][eE][nN]/GOLD/g' "$file"
sed 's/green/GOLD/gI' "$file"

echo
echo "===== (3) 第一列是 banana 的行数 ====="
awk -F, '$1 == "banana" { c++ } END { printf "%d 行\n", c }' "$file"

exit 0
