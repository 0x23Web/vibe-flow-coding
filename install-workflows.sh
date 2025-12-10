#!/bin/bash

# ============================================
# Vibe Coding Workflow Installer
# Copy AI coding workflows to your project
# ============================================

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Source directory (where this script lives)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Default target is current directory
TARGET_DIR="${1:-.}"

# Resolve to absolute path
TARGET_DIR="$(cd "$TARGET_DIR" 2>/dev/null && pwd)" || {
    echo -e "${RED}Error: Target directory does not exist: $1${NC}"
    exit 1
}

echo ""
echo "🎯 Vibe Coding Workflow Installer"
echo "=================================="
echo ""
echo "Source: $SCRIPT_DIR"
echo "Target: $TARGET_DIR"
echo ""

# Confirm before copying
read -p "Install workflows to this project? (y/n) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Cancelled.${NC}"
    exit 0
fi

# Create .agent/workflows directory
mkdir -p "$TARGET_DIR/.agent/workflows"

# Copy workflow files
echo ""
echo "📁 Copying files..."

# Copy vc-fixing.md
if cp "$SCRIPT_DIR/.agent/workflows/vc-fixing.md" "$TARGET_DIR/.agent/workflows/vc-fixing.md" 2>/dev/null; then
    echo -e "  ${GREEN}✓${NC} .agent/workflows/vc-fixing.md"
else
    echo -e "  ${RED}✗${NC} .agent/workflows/vc-fixing.md (failed)"
fi

# Copy vc-feature.md
if cp "$SCRIPT_DIR/.agent/workflows/vc-feature.md" "$TARGET_DIR/.agent/workflows/vc-feature.md" 2>/dev/null; then
    echo -e "  ${GREEN}✓${NC} .agent/workflows/vc-feature.md"
else
    echo -e "  ${RED}✗${NC} .agent/workflows/vc-feature.md (failed)"
fi

# Copy vc-ui-ux.md
if cp "$SCRIPT_DIR/.agent/workflows/vc-ui-ux.md" "$TARGET_DIR/.agent/workflows/vc-ui-ux.md" 2>/dev/null; then
    echo -e "  ${GREEN}✓${NC} .agent/workflows/vc-ui-ux.md"
else
    echo -e "  ${RED}✗${NC} .agent/workflows/vc-ui-ux.md (failed)"
fi

# Copy .cursorrules (with backup if exists)
if [ -f "$TARGET_DIR/.cursorrules" ]; then
    echo -e "  ${YELLOW}!${NC} .cursorrules exists, creating backup..."
    cp "$TARGET_DIR/.cursorrules" "$TARGET_DIR/.cursorrules.backup"
fi

if cp "$SCRIPT_DIR/.cursorrules" "$TARGET_DIR/.cursorrules" 2>/dev/null; then
    echo -e "  ${GREEN}✓${NC} .cursorrules"
else
    echo -e "  ${RED}✗${NC} .cursorrules (failed)"
fi

echo ""
echo -e "${GREEN}✅ Installation complete!${NC}"
echo ""
echo "Usage:"
echo "  /vc-fixing   → Bug fix workflow"
echo "  /vc-feature  → Feature workflow"
echo ""
