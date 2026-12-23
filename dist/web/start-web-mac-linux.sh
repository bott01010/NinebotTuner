#!/usr/bin/env bash
cd "$(dirname "$0")"
echo "打开 http://127.0.0.1:8791/ （请使用 Chrome / Edge）"
(sleep 1; (command -v open >/dev/null && open http://127.0.0.1:8791/) || (command -v xdg-open >/dev/null && xdg-open http://127.0.0.1:8791/)) >/dev/null 2>&1 &
if command -v node >/dev/null; then node serve.js 8791; else python3 -m http.server 8791; fi
