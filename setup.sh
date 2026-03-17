#!/bin/bash
# Swipe Lab — Setup for Kevin
# Run once: bash setup.sh

set -e

echo ""
echo "  SWIPE LAB — Setup"
echo ""

# Check Python 3
if ! command -v python3 &> /dev/null; then
    echo "  Python 3 not found. Install: brew install python3"
    exit 1
fi
echo "  Python 3: $(python3 --version)"

# Install Playwright
echo "  Installing Playwright..."
pip3 install playwright --quiet 2>/dev/null || pip install playwright --quiet
python3 -m playwright install chromium
echo "  Playwright installed"

# Copy EVERYTHING into Claude Code skills directory
SKILL_DIR="$HOME/.claude/skills/swipe-lab"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$SKILL_DIR/references"
mkdir -p "$SKILL_DIR/scripts"
mkdir -p "$SKILL_DIR/templates"
mkdir -p "$SKILL_DIR/carousels"

# Skill + brand
cp "$SCRIPT_DIR/skill/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$SCRIPT_DIR/brand/kevin_brand.json" "$SKILL_DIR/references/kevin_brand.json"

# Scripts
cp "$SCRIPT_DIR/scripts/scrape_carousels.py" "$SKILL_DIR/scripts/"
cp "$SCRIPT_DIR/scripts/render_carousel.py" "$SKILL_DIR/scripts/"

# Templates
cp "$SCRIPT_DIR/templates/"* "$SKILL_DIR/templates/"

# Carousels
cp -R "$SCRIPT_DIR/carousels/"* "$SKILL_DIR/carousels/"

echo "  Everything installed to ~/.claude/skills/swipe-lab/"

# Chrome profile for IG scraping
PROFILE_DIR="$HOME/Library/Caches/ms-playwright/mcp-chrome-profile"
mkdir -p "$PROFILE_DIR"

echo ""
echo "  DONE."
echo ""
echo "  Opening Instagram now — log in, then close the browser."
echo "  (This saves your login so Claude can scrape creators later.)"
echo ""

# Actually open the browser for them
npx playwright open --user-data-dir "$PROFILE_DIR" https://instagram.com 2>/dev/null &

echo "  After you log in and close the browser:"
echo "  Open Claude Code and say: Swipe Lab"
echo ""
