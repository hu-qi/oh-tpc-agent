#!/usr/bin/env bash
set -uo pipefail

REPO_URL="${1:?Usage: $0 <repo-url> [branch]}"
BRANCH="${2:-main}"
TOKEN="${GITCODE_TOKEN:-}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
KNOWLEDGE_DIR="$SCRIPT_DIR/../knowledge"

echo "=== Analyzing: $REPO_URL ==="
echo ""

# Determine platform and extract repo path
if [[ "$REPO_URL" == *"github.com"* ]]; then
    PLATFORM="github"
    API_BASE="https://api.github.com/repos"
    REPO_PATH=$(echo "$REPO_URL" | sed 's|https://github.com/||; s|\.git$||; s|/$||')
    AUTH_PARAM=""
    [ -n "$TOKEN" ] && AUTH_PARAM="-H \"Authorization: token $TOKEN\""
elif [[ "$REPO_URL" == *"gitcode.com"* ]]; then
    PLATFORM="gitcode"
    API_BASE="https://api.gitcode.com/api/v5/repos"
    REPO_PATH=$(echo "$REPO_URL" | sed 's|https://gitcode.com/||; s|\.git$||; s|/$||')
    AUTH_PARAM=""
    [ -n "$TOKEN" ] && AUTH_PARAM="?access_token=$TOKEN"
else
    echo "Unsupported platform: $REPO_URL"
    exit 1
fi

# Fetch repo metadata
META_URL="${API_BASE}/${REPO_PATH}${AUTH_PARAM}"
META=$(curl -s "$META_URL")

LANG=$(echo "$META" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('language','') or '?')" 2>/dev/null || echo "?")
DESC=$(echo "$META" | python3 -c "import sys,json; d=json.load(sys.stdin); print((d.get('description','') or '')[:120])" 2>/dev/null || echo "")
DEFAULT_BRANCH=$(echo "$META" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('default_branch','main'))" 2>/dev/null || echo "main")
LICENSE=$(echo "$META" | python3 -c "
import sys, json
d = json.load(sys.stdin)
l = d.get('license', {})
if isinstance(l, dict):
    print(l.get('spdx_id', '') or l.get('name', '') or '?')
else:
    print('?')
" 2>/dev/null || echo "?")
STARS=$(echo "$META" | python3 -c "import sys,json; print(json.load(sys.stdin).get('stargazers_count',0))" 2>/dev/null || echo "0")

echo "Platform:    $PLATFORM"
echo "Language:    $LANG"
echo "License:     $LICENSE"
echo "Stars:       $STARS"
echo "Branch:      $DEFAULT_BRANCH"
echo "Description: $DESC"
echo ""

# Fetch file listing
if [ "$PLATFORM" = "gitcode" ]; then
    FILES_URL="${API_BASE}/${REPO_PATH}/contents?access_token=${TOKEN}&ref=${DEFAULT_BRANCH}"
else
    FILES_URL="${API_BASE}/${REPO_PATH}/contents?ref=${DEFAULT_BRANCH}"
fi

FILES=$(curl -s "$FILES_URL")

echo "Root files:"
echo "$FILES" | python3 -c "
import sys, json
try:
    files = json.load(sys.stdin)
    if isinstance(files, list):
        for f in sorted(files, key=lambda x: (x['type'] != 'dir', x['name'])):
            icon = '📁' if f['type'] == 'dir' else '📄'
            print(f'  {icon} {f[\"name\"]}')
except:
    print('  (could not parse file listing)')
" 2>/dev/null
echo ""

# Detect build system using knowledge base
FILE_NAMES=$(echo "$FILES" | python3 -c "
import sys, json
try:
    files = json.load(sys.stdin)
    if isinstance(files, list):
        print(' '.join(f['name'] for f in files))
except:
    print('')
" 2>/dev/null)

BUILD_SYSTEM="unknown"
BUILD_TOOLS=""
HPKBUILD_TEMPLATE=""

if [ -f "$KNOWLEDGE_DIR/build-patterns.json" ]; then
    DETECTION=$(python3 -c "
import json, sys

with open('$KNOWLEDGE_DIR/build-patterns.json') as f:
    patterns = json.load(f)

file_names = '$FILE_NAMES'.split()
detected = None

for rule in patterns['build_system_detection']:
    if rule['indicator'] in file_names:
        if detected is None or rule.get('priority', 99) < detected.get('priority', 99):
            detected = rule

if detected:
    print(json.dumps(detected))
else:
    print(json.dumps({'system': 'unknown', 'template': '', 'buildtools': ''}))
" 2>/dev/null)
    
    BUILD_SYSTEM=$(echo "$DETECTION" | python3 -c "import sys,json; print(json.load(sys.stdin)['system'])" 2>/dev/null)
    BUILD_TOOLS=$(echo "$DETECTION" | python3 -c "import sys,json; print(json.load(sys.stdin)['buildtools'])" 2>/dev/null)
    HPKBUILD_TEMPLATE=$(echo "$DETECTION" | python3 -c "import sys,json; print(json.load(sys.stdin)['template'])" 2>/dev/null)
fi

echo "Build system detection:"
echo "  System:       $BUILD_SYSTEM"
echo "  Build tools:  $BUILD_TOOLS"
echo "  HPKBUILD tpl: $HPKBUILD_TEMPLATE"
echo ""

# Detect dependencies (basic heuristic)
DEPS=""
if [ "$BUILD_SYSTEM" = "cmake" ]; then
    echo "Scanning CMakeLists.txt for find_package dependencies..."
    if [ "$PLATFORM" = "github" ]; then
        CMAKE_URL="${API_BASE}/${REPO_PATH}/contents/CMakeLists.txt?ref=${DEFAULT_BRANCH}"
    else
        CMAKE_URL="${API_BASE}/${REPO_PATH}/contents/CMakeLists.txt?access_token=${TOKEN}&ref=${DEFAULT_BRANCH}"
    fi
    CMAKE_CONTENT=$(curl -s "$CMAKE_URL" | python3 -c "
import sys, json, base64
try:
    d = json.load(sys.stdin)
    if 'content' in d:
        print(base64.b64decode(d['content']).decode('utf-8', errors='replace'))
except:
    pass
" 2>/dev/null)
    
    DEPS=$(echo "$CMAKE_CONTENT" | grep -iE "find_package\(" | sed 's/.*find_package[[:space:]]*(//;s/ .*//;s/).*//' | sort -u | tr '\n' ' ')
    if [ -n "$DEPS" ]; then
        echo "  CMake deps: $DEPS"
    fi
fi
echo ""

# Output structured result as JSON
RESULT=$(python3 -c "
import json
result = {
    'repo_url': '$REPO_URL',
    'platform': '$PLATFORM',
    'repo_path': '$REPO_PATH',
    'language': '$LANG',
    'license': '$LICENSE',
    'description': '''$(echo "$DESC" | sed "s/'/\\\\'/g")''',
    'default_branch': '$DEFAULT_BRANCH',
    'stars': $STARS,
    'build_system': '$BUILD_SYSTEM',
    'build_tools': '$BUILD_TOOLS',
    'hpkbuild_template': '$HPKBUILD_TEMPLATE',
    'cmake_deps': '$DEPS'.split() if '$DEPS' else []
}
print(json.dumps(result, ensure_ascii=False, indent=2))
")
echo "$RESULT"

# Save result to file for downstream use
echo "$RESULT" > .analyze-result.json
echo ""
echo "Result saved to .analyze-result.json"
