# AGENTS.md

## Project

AI agent that automates OpenHarmony third-party library adaptation for the [oh-tpc](https://gitcode.com/oh-tpc) community. Pipeline: claim → analyze → adapt → build → validate → submit.

No standard build, test, or lint commands — this is a script collection, not a package.

## Environment

Required env vars (copy `.env.example` to `.env`):

- `GITCODE_TOKEN` — GitCode API v5 token (scope: `read_projects`, `api`). Needed for claim/submit steps.
- `OHOS_SDK` — OpenHarmony SDK path. Needed for build step.
- `OHOS_NDK` — OpenHarmony NDK path.
- `LYCIUM_ROOT` — lycium build system root. Needed for build step.
- `GITHUB_TOKEN` — optional, for reading GitHub source repos during analysis.

## Pipeline Commands

```bash
# 1. Claim
GITCODE_TOKEN=$T bash scripts/claim-task.sh list
GITCODE_TOKEN=$T bash scripts/claim-task.sh claim 42 libwebsockets https://github.com/warmcat/libwebsockets C

# 2. Analyze (writes .analyze-result.json)
GITCODE_TOKEN=$T bash scripts/analyze-source.sh <repo-url> [branch]

# 3. Generate (each script is independent)
python3 scripts/generate-hpkbuild.py --pkgname X --pkgver V --source URL --upstream-url URL --license MIT --build-system cmake [--depends openssl] [--cmake-options K=V ...] [--output FILE]
python3 scripts/generate-readme.py --pkgname X --pkgver V --upstream-url URL --license MIT --output-dir .
python3 scripts/generate-metadata.py --pkgname X --pkgver V --upstream-url URL --license MIT [--skip-sha512] --output-dir .

# 4. Build + auto-fix loop (requires LYCIUM_ROOT or HPKBUILD in cwd)
bash scripts/compile-fix-loop.sh [max_retries] [pkg_name]

# 5. Validate deliverables
bash scripts/validate-deliverables.sh [check_dir]

# 6. Submit PR
GITCODE_TOKEN=$T bash scripts/submit-pr.sh <pkg_name> [issue_number]
```

## Architecture

- `scripts/` — executable pipeline steps (bash + python3)
- `templates/` — `{{placeholder}}` string-replacement templates (NOT Jinja — simple `str.replace()`)
- `knowledge/` — JSON knowledge bases consumed by scripts at runtime
- `SKILL.md` — opencode Skill definition (entry point for agent orchestration)

## Key Conventions

- **Template syntax**: `{{var_name}}` placeholders, replaced by Python `str.replace()`. No templating engine.
- **Build system choices**: `cmake`, `make`, `autotools` (Rust template referenced but not yet in `templates/`).
- **Standard archs**: `armeabi-v7a`, `arm64-v8a`, `x86_64`.
- **GitCode API**: base `https://api.gitcode.com/api/v5`, auth via `?access_token=TOKEN` query param (GitHub v5 compatible).
- **Intermediate state**: `analyze-source.sh` writes `.analyze-result.json` for downstream scripts.
- **compile-fix-loop.sh** invokes `codex exec` if available; otherwise prompts for manual fix.

## Validation

`validate-deliverables.sh` checks required files: HPKBUILD, README.md, README_zh.md, README.OPENSOURCE, SHA512SUM. Optional: HPKCHECK, hnp.json, patches. Validates HPKBUILD required fields/functions and JSON format.

## Knowledge Base

- `knowledge/api-mappings.json` — POSIX/Android → OHOS API mappings with `auto_migrate` flags and CMake toolchain paths.
- `knowledge/build-patterns.json` — build system detection rules, HPKBUILD required fields/functions, SPDX license map.
- `knowledge/patch-patterns.json` — 7 common patch patterns with `fix_cmd` / `fix_cmd_mac` variants (macOS `sed -i ''` syntax).

## Gotchas

- macOS `sed -i` requires `sed -i ''`; patch-patterns.json provides separate `fix_cmd_mac` fields.
- `claim-task.sh` date arithmetic uses `date -v+7d` (macOS) with fallback to `date -d+7days` (GNU).
- No `requirements.txt` or `package.json` — Python scripts use only stdlib.
- `project/` directory exists but is empty — not currently used.
