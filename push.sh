#!/usr/bin/env bash
# ============================================================================
#  Matrik MLM — one-command GitHub push script
#  Run this on YOUR machine. It does NOT contain any token or password.
#  Git will prompt you for username + password when pushing —
#  username = your GitHub username, password = a fresh Personal Access Token
#  (classic PAT with "repo" scope). Never paste the token into chat.
# ============================================================================
set -e

echo "============================================"
echo "  Matrik MLM — GitHub push (one command)"
echo "============================================"
echo

# --- collect repo info (nothing secret) ---
read -rp "Your GitHub username: " GH_USER
read -rp "New repo name [matrik-mlm]: " GH_REPO
GH_REPO="${GH_REPO:-matrik-mlm}"
REMOTE="https://github.com/${GH_USER}/${GH_REPO}.git"

echo
echo ">> Repository URL: $REMOTE"
echo ">> (Create this empty repo first at https://github.com/new — do NOT add README/license there,"
echo "    otherwise the first push will be rejected. If it already has commits, run: git push -f origin main)"
echo
read -rp "Ready to init, commit and push? [y/N]: " OK
[ "$OK" = "y" ] || { echo "Aborted."; exit 0; }

# --- make sure git is configured ---
git config user.name  >/dev/null 2>&1 || git config --global user.name  "$GH_USER"
git config user.email >/dev/null 2>&1 || git config --global user.email "${GH_USER}@users.noreply.github.com"

# --- init, commit, remote ---
git init -b main >/dev/null 2>&1 || git init
git add -A
git commit -m "Matrik MLM — member portal + admin back office (binary + 20-level plan, mobile-first)" >/dev/null
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE"

echo
echo ">> Pushing to GitHub. When prompted:"
echo "   Username for 'github.com': <your GitHub username>"
echo "   Password for 'github.com': <paste your fresh PAT — it will not show as you type>"
echo
git push -u origin main

echo
echo "============================================"
echo "  DONE!  Repo: $REMOTE"
echo "============================================"
echo
echo "Optional — make it live with GitHub Pages:"
echo "  Repo → Settings → Pages → Source: Deploy from a branch → main / (root) → Save"
echo "  Live URL: https://${GH_USER}.github.io/${GH_REPO}/"
echo
echo "  Demo logins:"
echo "    Member: ID M100001  /  PIN 1234"
echo "    Admin:  user admin  /  pass admin"
