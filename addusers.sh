#!/bin/bash
# ============================================================
# addusers.sh —— 逐行读文件批量建用户（课本综合案例）
# 功能：从 users.txt 逐行读用户名，已存在则跳过，否则创建
# 用法：sudo bash addusers.sh [清单文件]      默认 ./users.txt
# 注意：需要 root 权限；密码统一设为 Pass@123
# ============================================================

file=${1:-./users.txt}

if [ ! -f "$file" ]; then
    echo "错误：清单文件 $file 不存在" >&2
    exit 1
fi

while IFS= read -r user; do
    # 跳过空行和以 # 开头的注释行
    [ -z "$user" ] && continue
    case "$user" in \#*) continue ;; esac

    if id "$user" &> /dev/null; then
        echo "$user 已存在，跳过"
    else
        useradd -m "$user" || { echo "创建 $user 失败" >&2; continue; }
        echo "$user:Pass@123" | chpasswd
        echo "$user 创建完成（初始密码 Pass@123）"
    fi
done < "$file"

exit 0
