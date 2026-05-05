#!/usr/bin/env bash
# ============================================================
# Marty Wilson · GitHub setup
# Connects this martysite/ folder to github.com/bdaniels013/martywilson
#
# Usage (run once from Terminal, on your Mac):
#   cd "/Volumes/OWC Envoy Ultra/Marty Wilson/martysite"
#   bash setup-github.sh
# ============================================================

set -e

REPO_URL="https://github.com/bdaniels013/martywilson.git"

# Always run inside this script's directory (martysite/)
cd "$(dirname "$0")"

echo "==> Working in:"
pwd
echo ""

# Clean any stuck lock files from a previous attempt
if [ -f ".git/index.lock" ]; then
  echo "==> Removing stale .git/index.lock..."
  rm -f .git/index.lock
fi
# Clean any stale temp objects (left over from a failed write)
if [ -d ".git/objects" ]; then
  find .git/objects -type f -name 'tmp_obj_*' -delete 2>/dev/null || true
fi

if [ -d ".git" ]; then
  echo "==> .git already exists — using existing repo."
else
  echo "==> Initializing fresh repo on main..."
  git init -b main
fi

echo "==> Configuring identity..."
git config user.name  "Blake Daniels"
git config user.email "bdaniels013@gmail.com"

echo ""
echo "==> Staging files..."
git add -A

echo ""
echo "==> Files staged:"
git diff --cached --name-only || true

# Create commit only if something is staged
if git diff --cached --quiet; then
  echo "==> Nothing new to commit."
else
  if git rev-parse --verify HEAD >/dev/null 2>&1; then
    echo ""
    echo "==> Adding new commit on top of existing history..."
    git commit -m "Update landing page"
  else
    echo ""
    echo "==> Creating initial commit..."
    git commit -m "Initial commit: Marty Wilson landing page

Single-file HTML/CSS/JS brand film for marine artist Marty Wilson.
Bold, dark, cinematic, raw aesthetic.
All conversion paths funnel to martywilson.com.

Sections: Hero (with portrait), Manifesto, The Work,
Story, In The Field, The Pillars, Enter the Store CTA,
Newsletter, Footer."
  fi
fi

echo ""
echo "==> Setting GitHub remote..."
if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi
git remote -v

echo ""
echo "==> Pushing to GitHub..."
echo "    (if it asks for a username, use your GitHub username;"
echo "     if it asks for a password, paste a Personal Access Token,"
echo "     not your GitHub password — see github.com/settings/tokens)"
echo ""

# Try push. If remote already has commits (e.g., GitHub auto-README),
# rebase ours on top and try again.
if ! git push -u origin main; then
  echo ""
  echo "==> Push rejected. Pulling and rebasing on top of remote..."
  git pull --rebase origin main || {
    echo "==> Rebase had conflicts. Forcing — only safe because this repo is brand-new:"
    read -p "    Force-push and overwrite remote? (y/N) " ans
    if [ "$ans" = "y" ] || [ "$ans" = "Y" ]; then
      git push -u origin main --force
    else
      echo "    Bailing. Resolve conflicts manually and run 'git push' again."
      exit 1
    fi
  }
  git push -u origin main
fi

echo ""
echo "============================================================"
echo "  Done. Repo connected:"
echo "  $REPO_URL"
echo "============================================================"
echo ""
echo "Next time you change anything in martysite/, just run:"
echo "  git add . && git commit -m \"Update\" && git push"
