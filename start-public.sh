#!/usr/bin/env bash
# 一键启动「本地静态服务 + 公网临时链接」
# 用法: bash start-public.sh
set -u

cd "$(dirname "$0")"
PORT="${PORT:-8000}"
DEFAULT_LOG="/tmp/personal-site-http.log"
TUNNEL_LOG="/tmp/personal-site-tunnel.log"

# 1) 本地静态服务（没在跑才启动）
if ! python3 - "$PORT" <<'PY' 2>/dev/null
import sys, urllib.request
urllib.request.urlopen(f"http://127.0.0.1:{sys.argv[1]}/", timeout=2)
PY
then
  nohup python3 -m http.server "$PORT" --bind 0.0.0.0 > "$DEFAULT_LOG" 2>&1 &
  sleep 1
  echo "已启动本地服务: http://127.0.0.1:$PORT"
fi

# 2) 通过 localhost.run 建 SSH 反向隧道（无需账号，链接会变、带宽有限）
if ! command -v ssh >/dev/null 2>&1; then
  echo "缺少 ssh，请先执行: apt-get update && apt-get install -y openssh-client"
  exit 1
fi

rm -f "$TUNNEL_LOG"
nohup ssh -T -o StrictHostKeyChecking=no -o UserKnownHostsFile=/tmp/known_hosts \
  -o ServerAliveInterval=30 -o ExitOnForwardFailure=yes -o ConnectTimeout=15 \
  -R 80:localhost:"$PORT" nokey@localhost.run > "$TUNNEL_LOG" 2>&1 &

for _ in $(seq 1 25); do
  sleep 1
  URL=$(grep -oE 'https://[a-z0-9]+\.app\.lhr\.life' "$TUNNEL_LOG" | head -n1)
  if [ -n "${URL:-}" ]; then
    echo "公网链接: $URL"
    exit 0
  fi
done

echo "隧道未就绪，稍后查看日志: $TUNNEL_LOG"
exit 1
