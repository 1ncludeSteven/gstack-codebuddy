#!/bin/bash
#
# GStack CodeBuddy Setup - Run from within GStack repository
# ==========================================================
# This script should be run from the GStack directory
# It sets up GStack to work with CodeBuddy IDE
#
# Usage:
#   ./setup-codebuddy.sh              # Auto-detect project/user
#   ./setup-codebuddy.sh --project    # Project-level
#   ./setup-codebuddy.sh --user       # User-level
#

set -euo pipefail

# Colors
if [[ -t 1 ]]; then
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    CYAN='\033[0;36m'
    NC='\033[0m'
else
    RED='' GREEN='' YELLOW='' BLUE='' CYAN='' NC=''
fi

log_info() { echo -e "${BLUE}[INFO]${NC} $*"; }
log_success() { echo -e "${GREEN}[OK]${NC} $*"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $*"; }
log_error() { echo -e "${RED}[ERROR]${NC} $*"; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Determine install type
INSTALL_TYPE=""
while [[ $# -gt 0 ]]; do
    case $1 in
        --project) INSTALL_TYPE="project" ;;
        --user) INSTALL_TYPE="user" ;;
        *) ;;
    esac
    shift
done

# Auto-detect
if [[ -z "$INSTALL_TYPE" ]]; then
    if [[ -d "$SCRIPT_DIR/../../.codebuddy" ]]; then
        INSTALL_TYPE="project"
    else
        INSTALL_TYPE="user"
    fi
fi

echo "GStack CodeBuddy Setup"
echo "======================"
echo ""
echo "Install type: $INSTALL_TYPE"
echo ""

# Ensure SKILL.md exists
if [[ ! -f "$SCRIPT_DIR/SKILL.md" ]]; then
    log_error "SKILL.md not found. Are you in the GStack directory?"
    exit 1
fi

# Create .codebuddy directory structure
case "$INSTALL_TYPE" in
    project)
        CODEBUDDY_DIR="$SCRIPT_DIR/../.."
        ;;
    user)
        mkdir -p "$HOME/.codebuddy"
        CODEBUDDY_DIR="$HOME/.codebuddy"
        ;;
esac

# Create skills symlink
mkdir -p "$CODEBUDDY_DIR/skills"

SKILL_LINK="$CODEBUDDY_DIR/skills/gstack"

if [[ -L "$SKILL_LINK" ]]; then
    rm "$SKILL_LINK"
fi

ln -sf "$SCRIPT_DIR" "$SKILL_LINK"

log_success "Created: $SKILL_LINK -> $SCRIPT_DIR"
log_success "GStack is now available in CodeBuddy!"
echo ""
echo "Restart CodeBuddy to use GStack skills."
