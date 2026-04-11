#!/usr/bin/env bash
set -uo pipefail

MAX_RETRIES=${1:-5}
PKG_NAME="${2:-}"
RETRY=0

echo "=== Compile-Fix Loop (max $MAX_RETRIES retries) ==="
echo ""

while [ $RETRY -lt $MAX_RETRIES ]; do
    echo "--- Build attempt $((RETRY+1))/$MAX_RETRIES ---"
    
    if [ -n "${LYCIUM_ROOT:-}" ] && [ -n "$PKG_NAME" ]; then
        BUILD_CMD="cd ${LYCIUM_ROOT}/lycium && ./build.sh $PKG_NAME"
    elif [ -f "HPKBUILD" ]; then
        BUILD_CMD="source envset.sh && bash HPKBUILD 2>&1"
    elif command -v hvigorw &>/dev/null; then
        BUILD_CMD="hvigorw assembleHap --mode module -p product=default --no-daemon"
    else
        echo "No build system detected. Set LYCIUM_ROOT or run from HPKBUILD directory."
        exit 1
    fi
    
    BUILD_LOG="build-attempt-$((RETRY+1)).log"
    
    if eval "$BUILD_CMD" > "$BUILD_LOG" 2>&1; then
        echo "BUILD SUCCESS on attempt $((RETRY+1))"
        echo "Build log: $BUILD_LOG"
        exit 0
    fi
    
    RETRY=$((RETRY+1))
    echo "Build FAILED (attempt $RETRY/$MAX_RETRIES)"
    echo ""
    
    ERRORS=$(grep -iE "error:|Error:|FAILED|fatal error|undefined reference|cannot find" "$BUILD_LOG" | head -20)
    
    if [ -z "$ERRORS" ]; then
        echo "No clear error patterns found. Showing last 30 lines of build log:"
        tail -30 "$BUILD_LOG"
    else
        echo "Errors detected:"
        echo "$ERRORS"
    fi
    echo ""
    
    if command -v codex &>/dev/null; then
        echo "Invoking codex for auto-fix..."
        codex exec "Fix these build errors in the current project. Analyze the error log at $BUILD_LOG, identify root causes, and apply minimal fixes. Focus on: 1) Missing includes or libraries 2) API incompatibilities 3) Toolchain issues. Do NOT modify HPKBUILD itself." --cwd . --full-auto || true
    else
        echo "codex not available. Options:"
        echo "  1. Fix errors manually and re-run this script"
        echo "  2. Install codex for automated fix attempts"
        echo ""
        read -p "Press Enter after fixing (or Ctrl+C to abort)... " || exit 1
    fi
    echo ""
done

echo "BUILD FAILED after $MAX_RETRIES attempts"
echo "Last build log: build-attempt-$RETRY.log"
exit 1
