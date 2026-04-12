# oh-tpc-adaptation

Automate OpenHarmony third-party library adaptation workflow for the oh-tpc community.

## When to Use
- Adapting a C/C++/Rust library to HarmonyOS/OpenHarmony
- Claiming an adaptation task from oh-tpc community
- Generating HPKBUILD and deliverables for lycium build system
- Need to automate the full adaptation pipeline: claim → analyze → adapt → build → validate → submit

## Workflow

### Step 1: Claim Task (P0)
```bash
# List unclaimed libraries from the manifest
GITCODE_TOKEN=$TOKEN bash scripts/claim-task.sh list

# Claim a specific library
GITCODE_TOKEN=$TOKEN bash scripts/claim-task.sh claim 42 libwebsockets https://github.com/warmcat/libwebsockets C
```
- Fetches manifest from `oh-tpc/docs` via raw GitCode URL
- Parses table to find unclaimed libraries (no 认领/已完成/进行中 status)
- Renders `templates/issue-claim.md.tpl` with library info, aligned to `oh-tpc/docs/.gitcode/ISSUE_TEMPLATE/领取任务.yml`
- Submits Issue via GitCode API v5

### Step 2: Analyze Source (P1)
```bash
GITCODE_TOKEN=$TOKEN bash scripts/analyze-source.sh https://github.com/warmcat/libwebsockets
```
- Detects platform (GitHub/GitCode) and fetches repo metadata
- Lists root files and detects build system using `knowledge/build-patterns.json`
- Scans CMakeLists.txt for `find_package` dependencies
- Outputs structured JSON to `.analyze-result.json`

### Step 3: Generate Adaptation Files (P1)
```bash
# Generate HPKBUILD
python3 scripts/generate-hpkbuild.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --source "https://github.com/warmcat/libwebsockets/archive/refs/tags/v4.3.3.tar.gz" \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --build-system cmake \
    --depends openssl \
    --cmake-options "BUILD_SHARED_LIBS=OFF" "LWS_WITH_SSL=ON" \
    --output HPKBUILD

# Generate README + metadata
python3 scripts/generate-readme.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --depends openssl --output-dir .

python3 scripts/generate-metadata.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --skip-sha512 --output-dir .
```
- Uses `templates/hpkbuild-cmake.sh` or `templates/hpkbuild-make.sh` based on build system
- Generates all required deliverables per `oh-tpc/docs/模板/交付件.md`

### Step 4: Build + Fix Loop (P2)
```bash
bash scripts/compile-fix-loop.sh 5 libwebsockets
```
- Runs lycium build (`./build.sh <pkgname>`) or hvigorw
- On failure: extracts error patterns, invokes `codex exec` for auto-fix
- Retries up to N times (default 5)

### Step 5: Validate Deliverables (P2)
```bash
bash scripts/validate-deliverables.sh .
```
- Checks: HPKBUILD, README.md, README_zh.md, README.OPENSOURCE, SHA512SUM
- Validates: JSON format, HPKBUILD required fields/functions
- Reports: errors (required missing) + warnings (optional missing)

### Step 6: Submit PR (P2)
```bash
GITCODE_TOKEN=$TOKEN bash scripts/submit-pr.sh libwebsockets 67
```
- Commits any uncommitted changes
- Pushes to GitCode remote
- Creates Merge Request via GitCode API v5 with PR template

## Knowledge Base

### API Mappings (`knowledge/api-mappings.json`)
POSIX/Android → OpenHarmony API mapping table with auto_migrate flags.
Key mappings: `__ANDROID__` → `__OHOS__`, `fork/exec` → `@kit.ProcessKit`, `syslog` → `@kit.HiLogKit`, BSD sockets → `@kit.NetworkKit`.

### Build Patterns (`knowledge/build-patterns.json`)
Build system detection rules and HPKBUILD required fields/functions.
3 variants: CMake (hpkbuild-cmake.sh), Make/Autotools (hpkbuild-make.sh), Rust (hpkbuild-rust.sh).

### Patch Patterns (`knowledge/patch-patterns.json`)
6 common patch patterns extracted from 30+ adapted repos:
- remove_march_native, disable_openmp, fix_ar_to_llvm_ar
- fix_dart_ctest_paths, ohos_platform_guard, strip_cr_in_headers

## Requirements
- **GITCODE_TOKEN**: GitCode API access token (scope: read_projects, api)
- **OHOS_SDK**: Path to OpenHarmony SDK (for build step)
- **LYCIUM_ROOT**: Path to lycium build system root
- **dokobot**: For web scraping (doko read/search) — info gathering layer
- **codex**: For code execution and compile-fix loop — code execution layer (optional but recommended)

## Architecture
```
┌─────────────────────────────────────────────────────┐
│              opencode (orchestration hub)              │
│                                                       │
│  1. claim-task.sh    → GitCode API: Issue             │
│  2. analyze-source.sh → GitHub/GitCode API: metadata  │
│  3. generate-*.py    → templates/ + knowledge/        │
│  4. compile-fix-loop → codex exec: build + fix       │
│  5. validate-*.sh    → deliverables checklist         │
│  6. submit-pr.sh     → GitCode API: MergeRequest      │
│                                                       │
│  Info layer:  dokobot (doko read/search)              │
│  Code layer:  codex (exec / review)                   │
│  API layer:   GitCode v5 (GitHub-compatible)          │
└─────────────────────────────────────────────────────┘
```

## Standard oh-tpc Repo Structure (output of Step 3)
```
repo-root/
├── HPKBUILD              # Cross-compilation build script (core)
├── HPKCHECK              # Test execution script
├── README.md             # English docs
├── README_zh.md          # Chinese docs (required by lycium)
├── README.OPENSOURCE     # JSON: {Name, License, Version, Owner, Upstream URL, Description}
├── SHA512SUM             # Source tarball checksum
├── hnp.json              # HNP: {type: "hnp-config", name, version, install: {}}
├── *.patch               # OpenHarmony adaptation patches
├── *_自验证报告.xlsx      # Self-verification report
└── output/               # Build artifacts per arch
    ├── armeabi-v7a/
    └── arm64-v8a/
```
