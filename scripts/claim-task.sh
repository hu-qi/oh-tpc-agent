#!/usr/bin/env bash
set -euo pipefail

TOKEN="${GITCODE_TOKEN:?Set GITCODE_TOKEN environment variable}"
API="https://api.gitcode.com/api/v5"
DOCS_REPO="oh-tpc/docs"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/../templates"

fetch_manifest() {
    local url="https://raw.gitcode.com/oh-tpc/docs/raw/main/路线图/通用三方库共建清单.md"
    curl -sL "$url"
}

list_unclaimed() {
    echo "=== Unclaimed libraries in oh-tpc manifest ==="
    echo ""
    local manifest
    manifest=$(fetch_manifest)
    
    echo "$manifest" | python3 -c "
import sys, re

content = sys.stdin.read()
lines = content.split('\n')

for line in lines:
    if not line.startswith('|'):
        continue
    if '序号' in line or '---' in line:
        continue
    
    parts = [p.strip() for p in line.split('|')]
    parts = [p for p in parts if p]
    
    if len(parts) < 3:
        continue
    
    seq = parts[0].strip()
    name_part = parts[1].strip()
    lang = parts[2].strip() if len(parts) > 2 else '?'
    
    if not seq.isdigit():
        continue
    
    has_claim = '认领' in line or '已完成' in line or '进行中' in line
    
    name_clean = re.sub(r'\[([^\]]+)\]\([^)]+\)', r'\1', name_part)
    name_clean = name_clean.strip()
    
    if not has_claim:
        print(f'  #{seq:>3s}  {name_clean:30s}  ({lang})')
" 2>/dev/null
    
    echo ""
    echo "To claim a task:"
    echo "  $0 claim <sequence_number> <lib_name> <source_url> <language> [open_source_experience] [honors] [adaptation_experience]"
    echo ""
    echo "Example:"
    echo "  $0 claim 42 libwebsockets https://github.com/warmcat/libwebsockets C"
}

claim_task() {
    local seq="$1"
    local name="$2"
    local source="$3"
    local lang="${4:-C}"
    local person_project="${5:-AI Agent 自动适配 (oh-tpc-adaptation skill)}"
    local person_card="${6:-暂无}"
    local person_experience="${7:-oh-tpc 社区已有 30+ 适配案例作为知识库}"
    
    local start_date
    start_date=$(date +%Y-%m-%d)
    
    local adapt_date verify_date pr_date
    if date -v+7d +%Y-%m-%d >/dev/null 2>&1; then
        adapt_date=$(date -v+7d +%Y-%m-%d)
    else
        adapt_date=$(date -d+7days +%Y-%m-%d 2>/dev/null || echo "$start_date")
    fi
    verify_date="$adapt_date"
    pr_date="$adapt_date"
    
    local template
    template=$(cat "$TEMPLATE_DIR/issue-claim.md.tpl")
    
    local body
    body="${template//\{\{sequence_number\}\}/$seq}"
    body="${body//\{\{lib_name\}\}/$name}"
    body="${body//\{\{source_url\}\}/$source}"
    body="${body//\{\{language\}\}/$lang}"
    body="${body//\{\{person_project\}\}/$person_project}"
    body="${body//\{\{person_card\}\}/$person_card}"
    body="${body//\{\{person_experience\}\}/$person_experience}"
    body="${body//\{\{start_date\}\}/$start_date}"
    body="${body//\{\{adapt_date\}\}/$adapt_date}"
    body="${body//\{\{verify_date\}\}/$verify_date}"
    body="${body//\{\{pr_date\}\}/$pr_date}"
    
    local title="[任务] 申请适配${name}"
    
    local json_body
    json_body=$(python3 -c "import json,sys; print(json.dumps(sys.stdin.read()))" <<< "$body")
    
    echo "Submitting Issue: $title"
    echo "To repo: $DOCS_REPO"
    echo ""
    
    local response
    response=$(curl -s -X POST \
        "$API/repos/$DOCS_REPO/issues?access_token=$TOKEN" \
        -H "Content-Type: application/json" \
        -d "{\"title\": $(python3 -c "import json; print(json.dumps('$title'))"), \"body\": $json_body}")
    
    local issue_num
    issue_num=$(echo "$response" | python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    print(d.get('number', d.get('iid', '?')))
except:
    print('?')
" 2>/dev/null)
    
    echo "Issue created: #$issue_num"
    echo "URL: https://gitcode.com/$DOCS_REPO/issues/$issue_num"
    echo ""
    echo "Next steps:"
    echo "  1. Wait for organization confirmation"
    echo "  2. Run: bash scripts/analyze-source.sh $source"
    echo "  3. Run: python3 scripts/generate-hpkbuild.py --pkgname $name ..."
}

case "${1:-list}" in
    list|"")
        list_unclaimed
        ;;
    claim)
        if [ $# -lt 5 ]; then
            echo "Usage: $0 claim <sequence_number> <lib_name> <source_url> <language> [open_source_experience] [honors] [adaptation_experience]"
            exit 1
        fi
        claim_task "$2" "$3" "$4" "$5" "${6:-}" "${7:-}" "${8:-}"
        ;;
    *)
        echo "Unknown command: $1"
        echo "Usage: $0 [list|claim]"
        exit 1
        ;;
esac
