#!/usr/bin/env bash
set -euo pipefail

# ── Constants ──
TEMPLATES_DIR="$(cd "$(dirname "$0")" && pwd)"
VALID_TYPES=("nextjs-fullstack" "apify-actor" "openclaw-skill" "api-microservice")

# ── Colors ──
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

# ── Helpers ──
die() {
  echo -e "${RED}Error: $1${NC}" >&2
  exit 1
}

info() {
  echo -e "${GREEN}$1${NC}"
}

warn() {
  echo -e "${YELLOW}$1${NC}"
}

usage() {
  echo "Usage: bootstrap.sh <type> <project-name>"
  echo ""
  echo "Types:"
  for t in "${VALID_TYPES[@]}"; do
    echo "  - $t"
  done
  echo ""
  echo "Example: bootstrap.sh nextjs-fullstack my-saas-app"
  exit 1
}

# ── Validation ──
check_deps() {
  local missing=0

  if ! command -v git &>/dev/null; then
    echo -e "${RED}Missing: git${NC}" >&2
    missing=1
  fi

  if ! command -v gh &>/dev/null; then
    echo -e "${RED}Missing: gh CLI. Install: https://cli.github.com/${NC}" >&2
    missing=1
  fi

  if ! command -v npm &>/dev/null; then
    echo -e "${RED}Missing: npm. Install Node.js: https://nodejs.org/${NC}" >&2
    missing=1
  fi

  if [[ $missing -eq 1 ]]; then
    die "Install missing dependencies and try again."
  fi

  # Check gh authentication
  if ! gh auth status &>/dev/null; then
    die "gh CLI not authenticated. Run: gh auth login"
  fi
}

validate_type() {
  local type="$1"
  for t in "${VALID_TYPES[@]}"; do
    if [[ "$t" == "$type" ]]; then
      return 0
    fi
  done
  die "Invalid type '$type'. Valid types: ${VALID_TYPES[*]}"
}

validate_name() {
  local name="$1"
  if [[ ! "$name" =~ ^[a-z][a-z0-9-]*$ ]]; then
    die "Invalid project name '$name'. Use lowercase letters, numbers, and hyphens. Must start with a letter."
  fi
}

# ── Main ──
if [[ $# -ne 2 ]]; then
  usage
fi

PROJECT_TYPE="$1"
PROJECT_NAME="$2"

check_deps
validate_type "$PROJECT_TYPE"
validate_name "$PROJECT_NAME"

# Check template exists
if [[ ! -d "$TEMPLATES_DIR/$PROJECT_TYPE" ]]; then
  die "Template directory not found: $TEMPLATES_DIR/$PROJECT_TYPE"
fi

# Check target doesn't exist
if [[ -d "$PROJECT_NAME" ]]; then
  die "Directory '$PROJECT_NAME' already exists."
fi

# ── Copy Template ──
info "Creating project '$PROJECT_NAME' from '$PROJECT_TYPE' template..."
cp -r "$TEMPLATES_DIR/$PROJECT_TYPE" "$PROJECT_NAME"
cd "$PROJECT_NAME"

# ── Git + GitHub ──
info "Initializing git repo..."
git init -q

info "Creating private GitHub repo..."
if ! gh repo create "$PROJECT_NAME" --private --source=. --remote=origin; then
  die "GitHub repo creation failed. The repo name may already be taken."
fi

# ── Dependencies ──
if [[ -f package.json ]]; then
  info "Installing dependencies..."
  if ! npm install; then
    warn "npm install failed. You can re-run it manually."
  fi
fi

# ── Initial Commit ──
info "Making initial commit..."
git add -A
git commit -q -m "Initial commit from $PROJECT_TYPE template"

BRANCH="$(git branch --show-current)"
info "Pushing to origin/$BRANCH..."
if ! git push -u origin "$BRANCH"; then
  warn "Push failed. You can push manually: git push -u origin $BRANCH"
fi

# ── Done ──
echo ""
info "Project '$PROJECT_NAME' created successfully!"
echo "  Repo: https://github.com/$(gh api user --jq .login)/$PROJECT_NAME"
echo "  Path: $(pwd)"
echo ""

# ── Open Claude Code ──
if command -v claude &>/dev/null; then
  info "Opening Claude Code..."
  claude .
else
  warn "Claude Code CLI not found. Open the project manually: cd $PROJECT_NAME"
fi
