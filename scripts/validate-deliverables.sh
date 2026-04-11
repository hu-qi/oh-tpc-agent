#!/usr/bin/env bash
set -uo pipefail

CHECK_DIR="${1:-.}"
ERRORS=0
WARNINGS=0

echo "=== Deliverables Validation ==="
echo "Checking: $CHECK_DIR"
echo ""

check_file() {
    local file="$1"
    local required="$2"
    local desc="$3"
    
    if [ -f "$file" ]; then
        echo "  [OK] $desc ($file)"
    else
        if [ "$required" = "required" ]; then
            echo "  [FAIL] $desc ($file) — REQUIRED"
            ERRORS=$((ERRORS+1))
        else
            echo "  [WARN] $desc ($file) — optional"
            WARNINGS=$((WARNINGS+1))
        fi
    fi
}

check_content() {
    local file="$1"
    local pattern="$2"
    local desc="$3"
    
    if [ ! -f "$file" ]; then
        return
    fi
    
    if grep -q "$pattern" "$file" 2>/dev/null; then
        echo "  [OK] $desc"
    else
        echo "  [FAIL] $desc"
        ERRORS=$((ERRORS+1))
    fi
}

cd "$CHECK_DIR"

echo "1. Required files:"
check_file "HPKBUILD" "required" "Build script"
check_file "README.md" "required" "English README"
check_file "README_zh.md" "required" "Chinese README"
check_file "README.OPENSOURCE" "required" "Open source metadata"
check_file "SHA512SUM" "required" "Source checksum"
echo ""

echo "2. Optional files:"
check_file "HPKCHECK" "optional" "Test execution script"
check_file "hnp.json" "optional" "HNP package metadata"
check_file "README.OpenSource" "optional" "Alt metadata filename"
echo ""

echo "3. Patch files:"
PATCH_COUNT=$(ls -1 *.patch 2>/dev/null | wc -l | tr -d ' ')
if [ "$PATCH_COUNT" -gt 0 ]; then
    echo "  [OK] $PATCH_COUNT patch file(s) found"
    for p in *.patch; do
        echo "       - $p"
    done
else
    echo "  [INFO] No patch files (may not be needed)"
fi
echo ""

echo "4. Build artifacts:"
if [ -d "output" ]; then
    ARCH_DIRS=$(ls -d output/*/ 2>/dev/null | wc -l | tr -d ' ')
    if [ "$ARCH_DIRS" -gt 0 ]; then
        echo "  [OK] output/ has $ARCH_DIRS architecture directories"
    else
        echo "  [WARN] output/ exists but has no architecture subdirs"
        WARNINGS=$((WARNINGS+1))
    fi
else
    echo "  [WARN] output/ directory not found (run build first)"
    WARNINGS=$((WARNINGS+1))
fi
echo ""

echo "5. HPKBUILD content checks:"
if [ -f "HPKBUILD" ]; then
    check_content "HPKBUILD" "pkgname=" "pkgname defined"
    check_content "HPKBUILD" "pkgver=" "pkgver defined"
    check_content "HPKBUILD" "archs=" "archs defined"
    check_content "HPKBUILD" "license=" "license defined"
    check_content "HPKBUILD" "build()" "build() function exists"
    check_content "HPKBUILD" "package()" "package() function exists"
    check_content "HPKBUILD" "check()" "check() function exists"
    check_content "HPKBUILD" "archive()" "archive() function exists"
fi
echo ""

echo "6. README.OPENSOURCE JSON validity:"
if [ -f "README.OPENSOURCE" ]; then
    if python3 -c "import json; json.load(open('README.OPENSOURCE'))" 2>/dev/null; then
        echo "  [OK] Valid JSON"
    else
        echo "  [FAIL] Invalid JSON"
        ERRORS=$((ERRORS+1))
    fi
fi
echo ""

echo "7. hnp.json validity:"
if [ -f "hnp.json" ]; then
    if python3 -c "import json; d=json.load(open('hnp.json')); assert d.get('type')=='hnp-config'" 2>/dev/null; then
        echo "  [OK] Valid hnp-config JSON"
    else
        echo "  [FAIL] Invalid hnp.json"
        ERRORS=$((ERRORS+1))
    fi
fi
echo ""

echo "=== Summary ==="
echo "  Errors:   $ERRORS"
echo "  Warnings: $WARNINGS"
echo ""

if [ $ERRORS -eq 0 ]; then
    echo "  PASS — All required deliverables present and valid"
    exit 0
else
    echo "  FAIL — $ERRORS required deliverable(s) missing or invalid"
    exit 1
fi
