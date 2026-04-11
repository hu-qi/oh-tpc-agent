#!/usr/bin/env bash
set -euo pipefail

TOKEN="${GITCODE_TOKEN:?Set GITCODE_TOKEN}"
API="https://api.gitcode.com/api/v5"

PKG_NAME="${1:?Usage: $0 <pkg_name> [issue_number]}"
ISSUE_NUM="${2:-}"
ORIGIN_REPO="oh-tpc/$PKG_NAME"
DOCS_REPO="oh-tpc/docs"

echo "=== Submit PR for $PKG_NAME ==="
echo ""

# Check git status
if [ -n "$(git status --porcelain)" ]; then
    echo "Uncommitted changes detected. Committing first..."
    git add -A
    git commit -m "feat: complete ${PKG_NAME} adaptation for OpenHarmony"
fi

# Check if remote exists
if ! git remote | grep -q "origin"; then
    echo "Adding remote: origin -> https://gitcode.com/$ORIGIN_REPO"
    git remote add origin "https://gitcode.com/$ORIGIN_REPO"
fi

# Push
BRANCH=$(git branch --show-current)
echo "Pushing branch: $BRANCH"
git push -u origin "$BRANCH" 2>&1 || {
    echo "Push failed. You may need to set up credentials."
    echo "Try: git remote set-url origin https://oauth2:$TOKEN@gitcode.com/$ORIGIN_REPO"
    exit 1
}
echo ""

# Generate PR body
PR_TITLE="【适配提交】${PKG_NAME}-V$(grep 'pkgver=' HPKBUILD 2>/dev/null | head -1 | sed 's/.*=//' | tr -d '"' || echo '1.0')"

PR_BODY=$(cat <<PR_EOF
# ${PR_TITLE}

## 一、适配范围
1. 完成【${PKG_NAME}】核心功能适配到 OpenHarmony 平台
2. 生成 HPKBUILD 构建脚本（lycium 交叉编译）
3. 生成适配文档（README.md / README_zh.md / README.OPENSOURCE）

## 二、提交材料链接
- 自验证报告：见 *_自验证报告.xlsx
- 适配指导手册：见 README_zh.md
- 使用说明：见 README.md

## 三、关键修改说明
1. 基于 OHOS NDK 工具链配置交叉编译
2. 适配 POSIX API 差异（详见 patch 文件）
3. 按 lycium 规范生成 HPKBUILD

## 四、关联Issue
${([ -n "$ISSUE_NUM" ] && echo "https://gitcode.com/$DOCS_REPO/issues/$ISSUE_NUM" || echo "(待补充)")}
PR_EOF
)

echo "Creating Pull Request..."
echo "  Title: $PR_TITLE"
echo ""

RESPONSE=$(curl -s -X POST \
    "$API/repos/$ORIGIN_REPO/merge_requests?access_token=$TOKEN" \
    -H "Content-Type: application/json" \
    -d "$(python3 -c "
import json
title = '''$PR_TITLE'''
body = '''$PR_BODY'''
print(json.dumps({
    'title': title,
    'description': body,
    'source_branch': '$BRANCH',
    'target_branch': 'main'
}))
")")

PR_NUM=$(echo "$RESPONSE" | python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    print(d.get('number', d.get('iid', '?')))
except:
    print('?')
" 2>/dev/null)

echo ""
echo "PR created: #$PR_NUM"
echo "URL: https://gitcode.com/$ORIGIN_REPO/pulls/$PR_NUM"
