# oh-tpc-adaptation

Automate OpenHarmony third-party library adaptation workflow for the oh-tpc community.

## When to Use
- Adapting a C/C++/Rust library to HarmonyOS/OpenHarmony
- Claiming an adaptation task from oh-tpc community
- Generating HPKBUILD and deliverables for lycium build system
- Need to automate the full adaptation pipeline: claim → analyze → adapt → build → validate → submit

## Workflow
1. `oh-tpc claim` — Claim task from manifest, submit Issue on GitCode
2. `oh-tpc analyze <repo-url>` — Analyze source repo (language, build system, deps)
3. `oh-tpc adapt <repo-url>` — Generate HPKBUILD + patches + docs from templates
4. `oh-tpc build` — Compile-fix loop until clean build
5. `oh-tpc validate` — Check deliverables completeness against oh-tpc template
6. `oh-tpc submit` — Git push + create PR via GitCode API

## Requirements
- GITCODE_TOKEN: GitCode API access token (scope: read_projects, api)
- OHOS_SDK: Path to OpenHarmony SDK (for build step)
- dokobot: For web scraping (doko read/search)
- codex: For code execution and compile-fix loop (optional but recommended)

## Architecture
opencode orchestrates the workflow via this Skill. Each step invokes scripts/ under the hood.
dokobot handles info gathering (reading manifests, source repos).
codex handles code execution (migration, compile-fix, review).
GitCode API v5 handles Issue/PR operations.
