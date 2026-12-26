#!/bin/bash
# ============================================================
# myserver.sh —— case 多分支标准写法（课本例30）
# 功能：用 start / stop / restart / status 参数控制服务
# 用法：chmod +x myserver.sh ; ./myserver.sh start
#       ./myserver.sh            （不给参数 → 打印用法）
# ============================================================

case "$1" in
    start)
        echo "启动 MyServer 服务..."
        ;;
    stop)
        echo "停止 MyServer 服务..."
        ;;
    restart)
        echo "停止 MyServer 服务..."
        echo "启动 MyServer 服务..."
        ;;
    status)
        echo "MyServer 服务正在运行"
        ;;
    "")
        echo "用法：$0 start|stop|restart|status" >&2
        exit 1
        ;;
    *)
        echo "无效参数：$1" >&2
        echo "用法是：$0 start|stop|restart|status" >&2
        exit 2
        ;;
esac

exit 0
