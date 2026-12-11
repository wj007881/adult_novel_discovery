#!/usr/bin/env bash
# 一键推送到 GitHub（macOS / Linux / Termux）
# 用法：
#   export GITHUB_TOKEN=ghp_xxx
#   ./push.sh 你的用户名/adult-tension-local
# 可选：PRIVATE=1 ./push.sh owner/repo 建私有仓库；BRANCH=dev 换分支。

set -euo pipefail

REPO="${1:?用法: ./push.sh owner/repo}"
BRANCH="${BRANCH:-main}"
PRIVATE="${PRIVATE:-0}"
TOKEN="${GITHUB_TOKEN:?先 export GITHUB_TOKEN=...（需 repo 权限）}"
OWNER="${REPO%%/*}"
NAME="${REPO##*/}"

api="https://api.github.com"

if ! curl -fsS -H "Authorization: token $TOKEN" -H "User-Agent: adult-tension-local" "$api/repos/$REPO" >/dev/null 2>&1; then
  curl -fsS -X POST "$api/user/repos" \
    -H "Authorization: token $TOKEN" \
    -H "User-Agent: adult-tension-local" \
    -H "Accept: application/vnd.github+json" \
    -d "{\"name\":\"$NAME\",\"private\":$([ "$PRIVATE" = "1" ] && echo true || echo false),\"description\":\"纯文件存档的成人中文互动小说技能（18+），无脚本依赖\"}" >/dev/null
  echo "已创建仓库 $REPO"
fi

[ -d .git ] || git init -b "$BRANCH" >/dev/null
git add -A
git -c user.name="adult-tension-local" \
    -c user.email="adult-tension-local@users.noreply.github.com" \
    commit -m "feat: 本地存档的成人互动小说技能" --quiet || echo "没有新改动，直接推送"

git push "https://x-access-token:$TOKEN@github.com/$REPO.git" "HEAD:$BRANCH"
echo "完成：https://github.com/$REPO"
