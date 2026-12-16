#!/bin/sh
# 把当前工程同步到 GitHub（仓库 kimzhoua/macau-calendar-publish）
# 用法：publish/git_sync.sh "vX.Y.Z: 说明"
set -e
cd "$(dirname "$0")/.."
TOK=$(cat ../secrets/github_token.txt)
MSG="${1:-同步工作副本}"
git add -A
git -c user.name="apkbuild-sync" -c user.email="apkbuild@local" commit -m "$MSG" || echo "（无改动，仅推送）"
git push "https://x-access-token:$TOK@github.com/kimzhoua/macau-calendar-publish.git" HEAD:main
