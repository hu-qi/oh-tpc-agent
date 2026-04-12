# oh-tpc-agent

AI Agent for automating OpenHarmony third-party library adaptation workflow — [oh-tpc](https://gitcode.com/oh-tpc) community.

## Overview

oh-tpc-agent automates the full adaptation pipeline for porting C/C++/Rust libraries to HarmonyOS/OpenHarmony, following the [oh-tpc community workflow](https://gitcode.com/oh-tpc/docs/blob/main/指南/阶段二：适配开发与%20PR%20合入.md):

```
claim → analyze → adapt → build → validate → submit
```

It generates all required deliverables per the [oh-tpc deliverables template](https://gitcode.com/oh-tpc/docs/blob/main/模板/交付件.md), including HPKBUILD (lycium build script), README, metadata, and patches.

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

## Quick Start

### Prerequisites

- Python 3.8+
- GitCode API token (scope: `read_projects`, `api`)
- [Optional] OHOS SDK + lycium (for build step)
- [Optional] codex (for compile-fix loop)

### Setup

```bash
git clone https://gitcode.com/huqi/oh-tpc-agent.git
cd oh-tpc-agent
cp .env.example .env
# Edit .env with your GITCODE_TOKEN and OHOS_SDK paths
```

### Step 1: Claim a Task

```bash
# List unclaimed libraries from the manifest
GITCODE_TOKEN=$TOKEN bash scripts/claim-task.sh list

# Claim a specific library
GITCODE_TOKEN=$TOKEN bash scripts/claim-task.sh claim 42 libwebsockets https://github.com/warmcat/libwebsockets C
```

The generated issue body is aligned with the current `oh-tpc/docs` issue form:
`.gitcode/ISSUE_TEMPLATE/领取任务.yml`.

### Step 2: Analyze Source Repo

```bash
GITCODE_TOKEN=$TOKEN bash scripts/analyze-source.sh https://github.com/warmcat/libwebsockets
```

Output includes: language, build system, dependencies, and structured JSON saved to `.analyze-result.json`.

### Step 3: Generate Adaptation Files

```bash
# Generate HPKBUILD (CMake project)
python3 scripts/generate-hpkbuild.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --source "https://github.com/warmcat/libwebsockets/archive/refs/tags/v4.3.3.tar.gz" \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --build-system cmake \
    --depends openssl \
    --cmake-options "BUILD_SHARED_LIBS=OFF" "LWS_WITH_SSL=ON" \
    --output HPKBUILD

# Generate README.md + README_zh.md
python3 scripts/generate-readme.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --depends openssl --output-dir .

# Generate README.OPENSOURCE + hnp.json + SHA512SUM
python3 scripts/generate-metadata.py \
    --pkgname libwebsockets --pkgver 4.3.3 \
    --upstream-url "https://github.com/warmcat/libwebsockets" \
    --license MIT --skip-sha512 --output-dir .
```

### Step 4: Build + Auto-Fix Loop

```bash
# Requires LYCIUM_ROOT and OHOS_SDK to be set
bash scripts/compile-fix-loop.sh 5 libwebsockets
```

On build failure, extracts error patterns and invokes `codex exec` for automated fix attempts (up to 5 retries).

### Step 5: Validate Deliverables

```bash
bash scripts/validate-deliverables.sh .
```

Checks 9 required files + 4 optional files, validates JSON format and HPKBUILD structure.

### Step 6: Submit PR

```bash
GITCODE_TOKEN=$TOKEN bash scripts/submit-pr.sh libwebsockets 67
```

## Knowledge Base

### API Mappings (`knowledge/api-mappings.json`)

17 POSIX/Android → OpenHarmony API mappings with `auto_migrate` flags:

| From | To | Auto? |
|------|----|-------|
| `__ANDROID__` | `__OHOS__` | Yes |
| `fork/exec` | `@kit.ProcessKit` | Yes |
| `syslog` | `@kit.HiLogKit` | Yes |
| BSD sockets | `@kit.NetworkKit` | Yes |
| `pthread_*` | `pthread_*` (NDK) | No |
| `dlopen/dlsym` | `dlopen/dlsym` (NDK) | No |

### Build Patterns (`knowledge/build-patterns.json`)

6 build system detection rules → 3 HPKBUILD template variants:

| Build System | Template | Example |
|---|---|---|
| CMake | `hpkbuild-cmake.sh` | abseil-cpp, lz4 |
| Make/Autotools | `hpkbuild-make.sh` | libsharp, jscrypto |
| Rust | `hpkbuild-rust.sh` | ohos-bat, ohos-ripgrep |

### Patch Patterns (`knowledge/patch-patterns.json`)

6 common patch patterns extracted from 30+ adapted repos:

| Pattern | Description | Source |
|---|---|---|
| `remove_march_native` | Remove `-march=native` for cross-compilation | libsharp |
| `disable_openmp` | Remove `-fopenmp` (libomp unavailable) | libsharp |
| `fix_ar_to_llvm_ar` | Replace `ar` with `llvm-ar` | libsharp |
| `fix_dart_ctest_paths` | Relative paths for device-side ctest | abseil-cpp |
| `ohos_platform_guard` | Add `__OHOS__` alongside `__ANDROID__` | abseil-cpp, jscrypto |
| `strip_cr_in_headers` | Remove Windows CR from headers | lz4 |

## Output Structure

The generated adaptation follows the standard oh-tpc repo layout:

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

## Project Structure

```
oh-tpc-agent/
├── SKILL.md                          # opencode Skill definition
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
│   ├── README.md.tpl                # README template
│   ├── README_zh.md.tpl             # Chinese README template
│   └── issue-claim.md.tpl           # Issue claim template
├── knowledge/
│   ├── api-mappings.json            # POSIX/Android → OHOS API mapping table
│   ├── build-patterns.json          # Build system detection rules
│   └── patch-patterns.json          # Common patch patterns from adapted repos
└── docs/
    └── implementation-plan.md       # Implementation plan
```

## License

Apache-2.0
