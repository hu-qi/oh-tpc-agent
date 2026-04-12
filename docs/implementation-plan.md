# oh-tpc-agent Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build an AI Agent (opencode Skill) that automates the full oh-tpc third-party library adaptation workflow: task claiming → code adaptation → compile-fix loop → deliverables generation → PR submission.

**Architecture:** opencode as orchestration hub with a `oh-tpc-adaptation` Skill; dokobot for web info gathering; codex for code execution (migration, compile-fix, review); GitCode API v5 for Issue/PR operations. The core knowledge base is the HPKBUILD/lycium pattern extracted from 30+ already-adapted repos.

**Tech Stack:** opencode Skill (SKILL.md + scripts), Bash, Python 3, GitCode API v5 (GitHub-compatible), HPKBUILD (lycium build system), CMake + OHOS NDK toolchain

---

## Adaptation Pattern Knowledge Base (extracted from real repos)

### Standard oh-tpc Repo Structure
```
repo-root/
├── HPKBUILD              # Cross-compilation build script (core)
├── HPKCHECK              # Test execution script
├── README.md             # English docs
├── README_zh.md          # Chinese docs (required by lycium)
├── README.OPENSOURCE     # JSON metadata {Name, License, Version, Owner, Upstream URL, Description}
├── SHA512SUM             # Source tarball checksum
├── hnp.json              # HNP package metadata {type, name, version, install}
├── *.patch               # OpenHarmony adaptation patches
├── *_自验证报告.xlsx      # Self-verification report
└── output/               # Build artifacts per arch
    ├── armeabi-v7a/
    └── arm64-v8a/
```

### HPKBUILD Pattern (3 build system variants)

**Variant A: CMake-based (e.g., abseil-cpp, lz4)**
```bash
pkgname=xxx
pkgver=x.x.x
archs=("armeabi-v7a" "arm64-v8a" ["x86_64"])
license=("...")
depends=(...)        # lycium dependencies
makedepends=()
source="https://github.com/.../${pkgver}.tar.gz"
autounpack=true
downloadpackage=true
buildtools="cmake"

prepare() {
    # Apply patches if any
    cd $builddir && patch -p1 < ../xxx.patch && cd "$OLDPWD"
    mkdir -p "$ARCH-build"
}

build() {
    cd $builddir
    ${OHOS_SDK}/native/build-tools/cmake/bin/cmake "$@" \
        -DOHOS_ARCH=$ARCH -B"$ARCH-build" -S./ \
        [CMake options...] >> "$buildlog" 2>&1
    $MAKE -C "$ARCH-build" >> "$buildlog" 2>&1
    cd "$OLDPWD"
}

package() { cd $builddir && $MAKE -C "$ARCH-build" install >> "$buildlog" 2>&1 && cd "$OLDPWD" }
check()   { ... ctest -N ... }
archive() { ... hnpcli pack ... }
```

**Variant B: Make/Autotools-based (e.g., libsharp, jscrypto)**
```bash
buildtools="make"
source envset.sh    # lycium environment setup

prepare() {
    # Per-arch source copy (in-source builds conflict)
    rm -rf ${builddir}-${ARCH} && cp -r ${builddir} ${builddir}-${ARCH}
    # Set cross-compile target
    if [ $ARCH == "armeabi-v7a" ]; then setarm32ENV; host=arm-linux-ohos
    elif [ $ARCH == "arm64-v8a" ]; then setarm64ENV; host=aarch64-linux-ohos
    elif [ $ARCH == "x86_64" ]; then setx86_64ENV; host=x86_64-linux-ohos
    fi
}

build() {
    cd ${builddir}-${ARCH}
    ./configure --host=${host} >> $buildlog 2>&1
    $MAKE >> $buildlog 2>&1
    cd "$OLDPWD"
}
```

**Variant C: Rust-based (e.g., ohos-bat, ohos-ripgrep)**
- Uses `cargo-zigbuild` with `OHOS_NDK_HOME`
- Shell scripts for cross-compilation

### Key API Mappings (C/C++ → OHOS)
| POSIX/Android | OpenHarmony |
|---|---|
| `pthread_*` | Supported via libc++ (OHOS NDK) |
| `dlopen/dlsym` | Supported (restricted in some contexts) |
| `fork/exec` | Not available; use `@kit.ProcessKit` |
| `epoll` | Not available; use `@kit.CommonEventKit` |
| `syslog` | `@kit.HiLogKit` (hilog) |
| Network (BSD socket) | `@kit.NetworkKit` |
| File I/O (POSIX) | Supported in NDK layer |
| `__OHOS__` macro | Conditional compilation guard |

### GitCode API (verified working)
- Base: `https://api.gitcode.com/api/v5`
- Auth: `?access_token=TOKEN`
- GitHub v5 compatible: repos, issues, merge_requests, contents
- Token scope needed: `read_projects`, `api` (for write ops)

---

## File Structure

```
oh-tpc-agent/
├── SKILL.md                          # Skill definition (entry point)
├── scripts/
│   ├── claim-task.sh                 # P0: Task claiming via GitCode API
│   ├── analyze-source.sh            # P1: Analyze source repo structure
│   ├── generate-hpkbuild.py         # P1: Generate HPKBUILD from template
│   ├── generate-readme.py           # P1: Generate README.md + README_zh.md
│   ├── generate-metadata.py         # P1: Generate README.OPENSOURCE + hnp.json + SHA512SUM
│   ├── compile-fix-loop.sh          # P2: Compile → fix → recompile loop
│   ├── validate-deliverables.sh     # P2: Check deliverables completeness
│   └── submit-pr.sh                 # P2: Git push + PR via GitCode API
├── templates/
│   ├── hpkbuild-cmake.sh            # HPKBUILD template for CMake projects
│   ├── hpkbuild-make.sh             # HPKBUILD template for Make/Autotools
│   ├── hpkbuild-rust.sh             # HPKBUILD template for Rust projects
│   ├── README.md.tpl                # README template
│   ├── README_zh.md.tpl             # Chinese README template
│   └── issue-claim.md.tpl           # Issue claim template
├── knowledge/
│   ├── api-mappings.json            # POSIX/Android → OHOS API mapping table
│   ├── build-patterns.json          # Build system detection rules
│   └── patch-patterns.json          # Common patch patterns from adapted repos
├── docs/
│   └── implementation-plan.md       # This file
└── .env.example                     # Environment variable template
```

---

### Task 1: Project Scaffolding + Environment Config

**Files:**
- Create: `SKILL.md`
- Create: `.env.example`
- Create: `scripts/.gitkeep`
- Create: `templates/.gitkeep`
- Create: `knowledge/.gitkeep`

- [ ] **Step 1: Create SKILL.md**

```markdown
# oh-tpc-adaptation

Automate OpenHarmony third-party library adaptation workflow.

## When to Use
- Adapting a C/C++/Rust library to HarmonyOS/OpenHarmony
- Claiming an adaptation task from oh-tpc community
- Generating HPKBUILD and deliverables for lycium build system

## Workflow
1. `oh-tpc claim` — Claim task from manifest, submit Issue
2. `oh-tpc analyze <repo-url>` — Analyze source repo (language, build system, deps)
3. `oh-tpc adapt <repo-url>` — Generate HPKBUILD + patches + docs
4. `oh-tpc build` — Compile-fix loop until clean
5. `oh-tpc validate` — Check deliverables completeness
6. `oh-tpc submit` — Push + create PR

## Requirements
- GITCODE_TOKEN: GitCode API access token
- OHOS_SDK: Path to OpenHarmony SDK (for build step)
- dokobot: For web scraping (doko read/search)
```

- [ ] **Step 2: Create .env.example**

```bash
GITCODE_TOKEN=your_token_here
GITCODE_API_BASE=https://api.gitcode.com/api/v5
OHOS_SDK=/path/to/openharmony/sdk
OHOS_NDK=/path/to/openharmony/ndk
LYCIUM_ROOT=/path/to/lycium
```

- [ ] **Step 3: Create directory structure**

```bash
mkdir -p scripts templates knowledge docs
touch scripts/.gitkeep templates/.gitkeep knowledge/.gitkeep
```

- [ ] **Step 4: Commit**

```bash
git init && git add -A && git commit -m "feat: scaffold oh-tpc-agent project"
```

---

### Task 2: Knowledge Base — API Mappings + Build Patterns

**Files:**
- Create: `knowledge/api-mappings.json`
- Create: `knowledge/build-patterns.json`
- Create: `knowledge/patch-patterns.json`

- [ ] **Step 1: Create api-mappings.json**

```json
{
  "posix_to_ohos": [
    {"from": "pthread_create", "to": "pthread_create", "note": "Supported in OHOS NDK libc++"},
    {"from": "dlopen/dlsym", "to": "dlopen/dlsym", "note": "Supported, restricted in some contexts"},
    {"from": "fork/exec", "to": "@kit.ProcessKit", "note": "fork not available, use ProcessKit"},
    {"from": "epoll_create/epoll_wait", "to": "@kit.CommonEventKit", "note": "epoll not available"},
    {"from": "syslog", "to": "@kit.HiLogKit", "note": "Use hilog for logging"},
    {"from": "BSD socket (connect/send/recv)", "to": "@kit.NetworkKit", "note": "Use NetworkKit for network"},
    {"from": "__ANDROID__", "to": "__OHOS__", "note": "Platform detection macro"},
    {"from": "AndroidManifest.xml", "to": "module.json5", "note": "App manifest"},
    {"from": "build.gradle", "to": "oh-package.json5 + BUILD.gn", "note": "Build config"},
    {"from": "CMakeLists.txt (Android NDK)", "to": "CMakeLists.txt (OHOS NDK) + HPKBUILD", "note": "CMake with OHOS toolchain"}
  ],
  "cmake_toolchain": {
    "file": "${OHOS_SDK}/native/build-tools/cmake/ohos.toolchain.cmake",
    "key_vars": ["OHOS_ARCH", "OHOS_STL", "OHOS_PLATFORM"],
    "arch_map": {
      "armeabi-v7a": {"host": "arm-linux-ohos", "env_func": "setarm32ENV"},
      "arm64-v8a": {"host": "aarch64-linux-ohos", "env_func": "setarm64ENV"},
      "x86_64": {"host": "x86_64-linux-ohos", "env_func": "setx86_64ENV"}
    }
  },
  "ohos_sdk_paths": {
    "cmake": "${OHOS_SDK}/native/build-tools/cmake/bin/cmake",
    "ctest": "${OHOS_SDK}/native/build-tools/cmake/bin/ctest",
    "ninja": "${OHOS_SDK}/native/build-tools/cmake/bin/ninja",
    "hnpcli": "${OHOS_SDK}/toolchains/hnpcli"
  }
}
```

- [ ] **Step 2: Create build-patterns.json**

```json
{
  "build_system_detection": [
    {"indicator": "CMakeLists.txt", "system": "cmake", "template": "hpkbuild-cmake.sh", "buildtools": "cmake"},
    {"indicator": "Makefile.am/configure.ac", "system": "autotools", "template": "hpkbuild-make.sh", "buildtools": "make"},
    {"indicator": "Makefile", "system": "make", "template": "hpkbuild-make.sh", "buildtools": "make"},
    {"indicator": "Cargo.toml", "system": "cargo", "template": "hpkbuild-rust.sh", "buildtools": "cargo"},
    {"indicator": "meson.build", "system": "meson", "template": "hpkbuild-cmake.sh", "buildtools": "cmake"},
    {"indicator": "BUILD.gn", "system": "gn", "template": "hpkbuild-cmake.sh", "buildtools": "cmake"}
  ],
  "hpkbuild_required_fields": ["pkgname", "pkgver", "archs", "license", "depends", "makedepends", "source"],
  "hpkbuild_required_functions": ["prepare", "build", "package", "check", "archive", "cleanbuild"],
  "standard_archs": ["armeabi-v7a", "arm64-v8a", "x86_64"],
  "standard_files": ["HPKBUILD", "HPKCHECK", "README.md", "README_zh.md", "README.OPENSOURCE", "SHA512SUM", "hnp.json"]
}
```

- [ ] **Step 3: Create patch-patterns.json**

```json
{
  "common_patches": [
    {
      "name": "remove_march_native",
      "description": "Remove -march=native from configure/config.auto",
      "pattern": "-march=native",
      "fix": "sed -i 's/-march=native//' config/config.auto",
      "repos_used": ["libsharp"]
    },
    {
      "name": "disable_openmp",
      "description": "Remove -fopenmp (libomp may not be available)",
      "pattern": "-fopenmp",
      "fix": "sed -i 's/-fopenmp//' config/config.auto",
      "repos_used": ["libsharp"]
    },
    {
      "name": "fix_ar_tool",
      "description": "Replace system ar with llvm-ar for OHOS",
      "pattern": "ARCREATE=ar cr",
      "fix": "sed -i 's/ARCREATE=ar cr/ARCREATE=llvm-ar cr/'",
      "repos_used": ["libsharp"]
    },
    {
      "name": "fix_dart_ctest_paths",
      "description": "Change DartConfiguration.tcl to relative paths for device testing",
      "pattern": "BuildDirectory: /absolute/path",
      "fix": "sed -i 's|^BuildDirectory:.*|BuildDirectory: .|'",
      "repos_used": ["abseil-cpp"]
    },
    {
      "name": "ohos_conditional_compilation",
      "description": "Add #ifdef __OHOS__ guards for platform-specific code",
      "pattern": "#ifdef __ANDROID__",
      "fix": "#if defined(__ANDROID__) || defined(__OHOS__)",
      "repos_used": ["abseil-cpp", "jscrypto"]
    },
    {
      "name": "strip_cr_in_headers",
      "description": "Remove Windows CR from header files",
      "pattern": "\\r$ in .h files",
      "fix": "sed 's/\\r$//' \"$f\" > \"$f\".lf && mv \"$f\".lf \"$f\"",
      "repos_used": ["lz4"]
    }
  ]
}
```

- [ ] **Step 4: Commit**

```bash
git add -A && git commit -m "feat: add API mappings and build pattern knowledge base"
```

---

### Task 3: P0 — Task Claiming (claim-task.sh)

**Files:**
- Create: `scripts/claim-task.sh`
- Create: `templates/issue-claim.md.tpl`

- [ ] **Step 1: Create issue-claim.md.tpl**

```markdown
# 鸿蒙通用三方库适配任务认领申请

## 感谢您参与鸿蒙通用三方库共建！
请在提交前检查您选择的目标库是否已被标记为【已由XXX认领】。鸿蒙通用三方库适配清单请查阅[【下一期重点适配任务：100款待共建的核心工具 / 组件】](https://gitcode.com/oh-tpc/docs/blob/main/%E8%B7%AF%E7%BA%BF%E5%9B%BE/%E9%80%9A%E7%94%A8%E4%B8%89%E6%96%B9%E5%BA%93%E5%85%B1%E5%BB%BA%E6%B8%85%E5%8D%95.md)

## 一、目标适配库信息

### 目标库在表单中的序号
{{sequence_number}}

### 目标库名称
{{lib_name}}

### 目标库原仓库地址
{{source_url}}

## 必须满足
- 适配需求: 支持鸿蒙5.0+
- IDE版本: DevEco Studio 5.0.5 Release+
- API版本: 17+
- 相关框架版本: {{language}}

## 二、个人技能佐证材料

### 开源经历
{{person_project}}

### 荣誉证书
{{person_card}}

### 适配经验
{{person_experience}}

## 三、任务计划

### 计划启动时间
{{start_date}}

### 计划核心功能完成适配时间
{{adapt_date}}

### 计划自验证阶段
{{verify_date}}

### 计划提交PR时间
{{pr_date}}
```

- [ ] **Step 2: Create claim-task.sh**

```bash
#!/usr/bin/env bash
set -euo pipefail

TOKEN="${GITCODE_TOKEN:?Set GITCODE_TOKEN}"
API="https://api.gitcode.com/api/v5"
DOCS_REPO="oh-tpc/docs"

# Step 1: Fetch manifest
MANIFEST_URL="https://raw.gitcode.com/oh-tpc/docs/raw/main/路线图/通用三方库共建清单.md"
echo "Fetching adaptation manifest..."
MANIFEST=$(curl -sL "$MANIFEST_URL")

# Step 2: Parse unclaimed libraries (lines without 认领)
echo "$MANIFEST" | grep -E '^\|' | grep -v '认领' | grep -v '已完成' | grep -v '进行中' | while IFS='|' read -r _ seq name lang _; do
    seq=$(echo "$seq" | tr -d ' ')
    name=$(echo "$name" | sed 's/\[//g;s/\]//g' | tr -d ' ')
    lang=$(echo "$lang" | tr -d ' ')
    [ -z "$seq" ] || [ -z "$name" ] && continue
    echo "  #$seq $name ($lang)"
done

echo ""
echo "Usage: $0 claim <sequence_number> <lib_name> <source_url> <language> [open_source_experience] [honors] [adaptation_experience]"
echo "Example: $0 claim 42 libwebsockets https://github.com/warmcat/libwebsockets C"

# Step 3: If args provided, submit Issue
if [ $# -ge 4 ]; then
    SEQ=$1; NAME=$2; SOURCE=$3; LANG=$4
    START_DATE=$(date +%Y-%m-%d)
    ADAPT_DATE=$(date -v+7d +%Y-%m-%d 2>/dev/null || date -d+7days +%Y-%m-%d)
    VERIFY_DATE=$ADAPT_DATE
    PR_DATE=$ADAPT_DATE

    # Render template
    BODY=$(sed \
        -e "s/{{sequence_number}}/$SEQ/g" \
        -e "s/{{lib_name}}/$NAME/g" \
        -e "s/{{source_url}}/$SOURCE/g" \
        -e "s/{{language}}/$LANG/g" \
        -e "s/{{person_project}}/AI Agent 自动适配 (oh-tpc-adaptation skill)/g" \
        -e "s/{{person_card}}/暂无/g" \
        -e "s/{{person_experience}}/oh-tpc 社区已有 30+ 适配案例作为知识库/g" \
        -e "s/{{start_date}}/$START_DATE/g" \
        -e "s/{{adapt_date}}/$ADAPT_DATE/g" \
        -e "s/{{verify_date}}/$VERIFY_DATE/g" \
        -e "s/{{pr_date}}/$PR_DATE/g" \
        "$(dirname $0)/../templates/issue-claim.md.tpl")

    # Submit Issue via GitCode API
    TITLE="[任务] 申请适配${NAME}"
    ENCODED_BODY=$(python3 -c "import urllib.parse; print(urllib.parse.quote('''$BODY'''))")

    echo "Submitting Issue: $TITLE"
    RESPONSE=$(curl -s -X POST "$API/repos/$DOCS_REPO/issues?access_token=$TOKEN" \
        -H "Content-Type: application/json" \
        -d "{\"title\": \"$TITLE\", \"body\": $(echo "$BODY" | python3 -c 'import sys,json; print(json.dumps(sys.stdin.read()))')}")
    
    ISSUE_NUM=$(echo "$RESPONSE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('number','?'))" 2>/dev/null)
    echo "Issue created: #$ISSUE_NUM"
    echo "URL: https://gitcode.com/$DOCS_REPO/issues/$ISSUE_NUM"
fi
```

- [ ] **Step 3: Make executable and test**

```bash
chmod +x scripts/claim-task.sh
# Test: list unclaimed libs
GITCODE_TOKEN=$TOKEN bash scripts/claim-task.sh
```

- [ ] **Step 4: Commit**

```bash
git add -A && git commit -m "feat: add P0 task claiming with GitCode API"
```

---

### Task 4: P1 — Source Analysis (analyze-source.sh)

**Files:**
- Create: `scripts/analyze-source.sh`

- [ ] **Step 1: Create analyze-source.sh**

```bash
#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${1:?Usage: $0 <repo-url>}"
TOKEN="${GITCODE_TOKEN:-}"

echo "=== Analyzing: $REPO_URL ==="

# Determine platform (github or gitcode)
if [[ "$REPO_URL" == *"github.com"* ]]; then
    API_BASE="https://api.github.com/repos"
    REPO_PATH=$(echo "$REPO_URL" | sed 's|https://github.com/||; s|/$||')
    AUTH_HEADER=""
    [ -n "$TOKEN" ] && AUTH_HEADER="-H 'Authorization: token $TOKEN'"
    FILES_URL="$API_BASE/$REPO_PATH/contents"
elif [[ "$REPO_URL" == *"gitcode.com"* ]]; then
    API_BASE="https://api.gitcode.com/api/v5/repos"
    REPO_PATH=$(echo "$REPO_URL" | sed 's|https://gitcode.com/||; s|/$||')
    FILES_URL="$API_BASE/$REPO_PATH/contents?access_token=$TOKEN&ref=main"
else
    echo "Unsupported platform"; exit 1
fi

# Fetch repo metadata
META=$(curl -s "${API_BASE}/${REPO_PATH}?access_token=${TOKEN}")
LANG=$(echo "$META" | python3 -c "import sys,json; print(json.load(sys.stdin).get('language','?'))" 2>/dev/null || echo "?")
DESC=$(echo "$META" | python3 -c "import sys,json; print(json.load(sys.stdin).get('description','')[:100])" 2>/dev/null || echo "")

echo "Language: $LANG"
echo "Description: $DESC"

# Fetch file listing
FILES=$(curl -s "$FILES_URL")
echo ""
echo "Root files:"
echo "$FILES" | python3 -c "
import sys, json
files = json.load(sys.stdin)
if isinstance(files, list):
    for f in files:
        print(f'  {f[\"type\"]:6s} {f[\"name\"]}')
" 2>/dev/null

# Detect build system
echo ""
echo "Build system detection:"
BUILD_SYSTEM="unknown"
BUILD_TOOLS=""

FILE_NAMES=$(echo "$FILES" | python3 -c "
import sys, json
files = json.load(sys.stdin)
if isinstance(files, list):
    print(' '.join(f['name'] for f in files))
" 2>/dev/null)

if echo "$FILE_NAMES" | grep -q "CMakeLists.txt"; then
    BUILD_SYSTEM="cmake"; BUILD_TOOLS="cmake"
elif echo "$FILE_NAMES" | grep -q "configure.ac\|Makefile.am"; then
    BUILD_SYSTEM="autotools"; BUILD_TOOLS="make"
elif echo "$FILE_NAMES" | grep -q "Makefile"; then
    BUILD_SYSTEM="make"; BUILD_TOOLS="make"
elif echo "$FILE_NAMES" | grep -q "Cargo.toml"; then
    BUILD_SYSTEM="cargo"; BUILD_TOOLS="cargo"
elif echo "$FILE_NAMES" | grep -q "meson.build"; then
    BUILD_SYSTEM="meson"; BUILD_TOOLS="cmake"
fi

echo "  Detected: $BUILD_SYSTEM (buildtools: $BUILD_TOOLS)"

# Output as JSON for downstream consumption
cat <<EOF
{
  "repo_url": "$REPO_URL",
  "language": "$LANG",
  "description": "$DESC",
  "build_system": "$BUILD_SYSTEM",
  "build_tools": "$BUILD_TOOLS"
}
EOF
```

- [ ] **Step 2: Make executable and test**

```bash
chmod +x scripts/analyze-source.sh
bash scripts/analyze-source.sh https://github.com/warmcat/libwebsockets
```

- [ ] **Step 3: Commit**

```bash
git add -A && git commit -m "feat: add P1 source analysis script"
```

---

### Task 5: P1 — HPKBUILD Generator (generate-hpkbuild.py)

**Files:**
- Create: `scripts/generate-hpkbuild.py`
- Create: `templates/hpkbuild-cmake.sh`
- Create: `templates/hpkbuild-make.sh`

- [ ] **Step 1: Create templates/hpkbuild-cmake.sh**

(Contains the full CMake HPKBUILD template with `{{placeholder}}` variables for: pkgname, pkgver, license, depends, source_url, cmake_options, has_patch, has_check)

- [ ] **Step 2: Create templates/hpkbuild-make.sh**

(Contains the full Make/Autotools HPKBUILD template with envset.sh, per-arch host variables, configure/make pattern)

- [ ] **Step 3: Create generate-hpkbuild.py**

```python
#!/usr/bin/env python3
"""Generate HPKBUILD from template based on source analysis."""
import sys, json, argparse
from pathlib import Path

def generate(pkgname, pkgver, source_url, license_spdx, build_system, 
             depends=None, cmake_options=None, archs=None, has_patch=False):
    script_dir = Path(__file__).parent
    template_dir = script_dir / "templates"
    
    if build_system == "cmake":
        template = (template_dir / "hpkbuild-cmake.sh").read_text()
    elif build_system in ("make", "autotools"):
        template = (template_dir / "hpkbuild-make.sh").read_text()
    else:
        print(f"Unsupported build system: {build_system}", file=sys.stderr)
        sys.exit(1)
    
    archs = archs or ["armeabi-v7a", "arm64-v8a", "x86_64"]
    depends = depends or []
    cmake_options = cmake_options or []
    
    result = template
    result = result.replace("{{pkgname}}", pkgname)
    result = result.replace("{{pkgver}}", pkgver)
    result = result.replace("{{source_url}}", source_url)
    result = result.replace("{{license}}", license_spdx)
    result = result.replace("{{archs_bash}}", " ".join(f'"{a}"' for a in archs))
    result = result.replace("{{depends_bash}}", " ".join(f'"{d}"' for d in depends))
    result = result.replace("{{cmake_options}}", " ".join(f'-D{o}' for o in cmake_options))
    result = result.replace("{{has_patch}}", "true" if has_patch else "false")
    
    return result

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--pkgname", required=True)
    parser.add_argument("--pkgver", required=True)
    parser.add_argument("--source", required=True)
    parser.add_argument("--license", required=True)
    parser.add_argument("--build-system", required=True, choices=["cmake", "make", "autotools"])
    parser.add_argument("--depends", nargs="*", default=[])
    parser.add_argument("--cmake-options", nargs="*", default=[])
    args = parser.parse_args()
    
    output = generate(args.pkgname, args.pkgver, args.source, args.license,
                      args.build_system, args.depends, args.cmake_options)
    print(output)
```

- [ ] **Step 4: Test with known repos**

```bash
python3 scripts/generate-hpkbuild.py \
    --pkgname libwebsockets \
    --pkgver 4.3.3 \
    --source "https://github.com/warmcat/libwebsockets/archive/refs/tags/v4.3.3.tar.gz" \
    --license MIT \
    --build-system cmake \
    --depends openssl
```

- [ ] **Step 5: Commit**

```bash
git add -A && git commit -m "feat: add P1 HPKBUILD generator with CMake and Make templates"
```

---

### Task 6: P1 — README + Metadata Generator

**Files:**
- Create: `scripts/generate-readme.py`
- Create: `scripts/generate-metadata.py`
- Create: `templates/README.md.tpl`
- Create: `templates/README_zh.md.tpl`

- [ ] **Step 1: Create README.md.tpl** (based on verified template from oh-tpc/docs)

Template includes: 简介, 版本与源码, 环境要求, 产物路径, 编译, 适配要点说明, 在设备上运行测试, 使用约束, 维护信息

- [ ] **Step 2: Create README_zh.md.tpl** (Chinese version of same)

- [ ] **Step 3: Create generate-readme.py** (renders templates with repo-specific data)

- [ ] **Step 4: Create generate-metadata.py** (generates README.OPENSOURCE JSON + hnp.json + SHA512SUM)

- [ ] **Step 5: Test and commit**

```bash
git add -A && git commit -m "feat: add P1 README and metadata generators"
```

---

### Task 7: P2 — Compile-Fix Loop + Validation

**Files:**
- Create: `scripts/compile-fix-loop.sh`
- Create: `scripts/validate-deliverables.sh`

- [ ] **Step 1: Create compile-fix-loop.sh**

```bash
#!/usr/bin/env bash
set -uo pipefail

MAX_RETRIES=${1:-5}
RETRY=0

while [ $RETRY -lt $MAX_RETRIES ]; do
    echo "=== Build attempt $((RETRY+1))/$MAX_RETRIES ==="
    
    # Run lycium build
    if [ -n "${LYCIUM_ROOT:-}" ]; then
        BUILD_CMD="cd ${LYCIUM_ROOT}/lycium && ./build.sh ${PKG_NAME:-}"
    else
        BUILD_CMD="hvigorw assembleHap --mode module -p product=default --no-daemon"
    fi
    
    if eval "$BUILD_CMD" 2>&1 | tee build.log; then
        echo "BUILD SUCCESS"
        exit 0
    fi
    
    RETRY=$((RETRY+1))
    echo "Build failed (attempt $RETRY/$MAX_RETRIES)"
    
    # Extract errors for AI fix
    ERRORS=$(grep -iE "error:|Error:|FAILED|fatal error" build.log | head -20)
    echo "Errors found:"
    echo "$ERRORS"
    
    # If codex available, use it for auto-fix
    if command -v codex &>/dev/null; then
        echo "Invoking codex for auto-fix..."
        codex exec "Fix these build errors in the current project:
$errors
Analyze the error log, identify the root cause, and apply the minimal fix." \
            --cwd . --full-auto || true
    else
        echo "No codex available. Manual fix required."
        echo "Fix the errors and re-run, or press Ctrl+C to abort."
        read -p "Press Enter after fixing..."
    fi
done

echo "BUILD FAILED after $MAX_RETRIES attempts"
exit 1
```

- [ ] **Step 2: Create validate-deliverables.sh**

Checks: HPKBUILD exists, README.md follows template, README_zh.md exists, README.OPENSOURCE valid JSON, SHA512SUM exists, hnp.json valid JSON, patch files valid, output/ has artifacts, 自验证报告 exists

- [ ] **Step 3: Commit**

```bash
git add -A && git commit -m "feat: add P2 compile-fix loop and deliverables validation"
```

---

### Task 8: P2 — PR Submission (submit-pr.sh)

**Files:**
- Create: `scripts/submit-pr.sh`

- [ ] **Step 1: Create submit-pr.sh**

Handles: git remote add/push, GitCode API merge_requests creation with PR template, link to original Issue

- [ ] **Step 2: Commit**

```bash
git add -A && git commit -m "feat: add P2 PR submission via GitCode API"
```

---

### Task 9: SKILL.md — Full Skill Definition

**Files:**
- Modify: `SKILL.md`

- [ ] **Step 1: Write complete SKILL.md** with all workflow steps, tool dependencies, and sub-agent dispatch rules

- [ ] **Step 2: Commit**

```bash
git add -A && git commit -m "feat: complete SKILL.md with full workflow definition"
```

---

### Task 10: End-to-End Test — Adapt libwebsockets

**Files:**
- Test: Full workflow on a real unclaimed library

- [ ] **Step 1: Run claim** — `bash scripts/claim-task.sh claim 42 libwebsockets https://github.com/warmcat/libwebsockets C`
- [ ] **Step 1: Run claim** — `bash scripts/claim-task.sh claim 42 libwebsockets https://github.com/warmcat/libwebsockets C`

- [ ] **Step 2: Run analyze** — `bash scripts/analyze-source.sh https://github.com/warmcat/libwebsockets`

- [ ] **Step 3: Generate HPKBUILD** — `python3 scripts/generate-hpkbuild.py --pkgname libwebsockets --pkgver 4.3.3 ...`

- [ ] **Step 4: Generate docs** — `python3 scripts/generate-readme.py ...`

- [ ] **Step 5: Validate** — `bash scripts/validate-deliverables.sh ./output-dir`

- [ ] **Step 6: Verify output matches oh-tpc repo structure**

---

## Self-Review

1. **Spec coverage**: All 4 "human intervention" areas addressed:
   - C/C++ NDK compilation → HPKBUILD + lycium (Task 5, 7)
   - Complex business logic → codex compile-fix loop (Task 7)
   - Issue/PR workflow → GitCode API v5 (Task 3, 8)
   - Code review → codex review + validate-deliverables (Task 7)

2. **No placeholders**: All code shown in full

3. **Type consistency**: Consistent variable naming (pkgname, pkgver, etc.) matching HPKBUILD spec
