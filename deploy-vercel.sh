#!/usr/bin/env bash
# ============================================================================
#  Matrik MLM — Vercel deploy script (no token pasted anywhere)
#  Uses `npx vercel` which logs you in via your browser on first run.
#  Run this on YOUR machine, in this folder (next to index.html).
# ============================================================================
set -e

echo "============================================"
echo "  Matrik MLM — Vercel deploy"
echo "============================================"
echo

# --- check node/npx ---
command -v node >/dev/null 2>&1 || { echo "✗ Node.js not found. Install from https://nodejs.org (LTS) first."; exit 1; }
command -v npx  >/dev/null 2>&1 || { echo "✗ npx not found. Install Node.js LTS first."; exit 1; }
echo "✓ Node $(node -v) detected."

echo
echo "There are TWO ways to deploy. Pick one:"
echo
echo "  [1] CLI deploy here  — runs 'npx vercel'. First time it opens your"
echo "      browser to log in to Vercel (no token pasted in any terminal)."
echo "  [2] GitHub import    — push to GitHub with push.sh, then on"
echo "      https://vercel.com/new  import that repo. Zero terminal work."
echo
read -rp "Choose [1/2]: " CHOICE

case "$CHOICE" in
  1)
    echo
    echo ">> Step 1: log in to Vercel (skip if already logged in)."
    echo "   A browser tab will open — click 'Verify'. If it can't open,"
    echo "   copy the URL it prints into your browser."
    echo
    read -rp "Run login now? [y/N]: " DOLOGIN
    if [ "$DOLOGIN" = "y" ]; then
      npx --yes vercel login
    fi
    echo
    echo ">> Step 2: deploy to production."
    echo "   Accept the defaults it suggests (project name, scope)."
    echo "   Framework: 'Other'  •  Build Command: leave empty  •  Output: ."
    echo
    read -rp "Deploy now with --prod? [y/N]: " DODEPLOY
    [ "$DODEPLOY" = "y" ] || { echo "Aborted. You can run 'npx vercel --prod' later."; exit 0; }
    npx --yes vercel --prod --yes
    echo
    echo "============================================"
    echo "  Deployed! Open the URL npx printed above."
    echo "  Manage at https://vercel.com/dashboard"
    echo "============================================"
    ;;
  2)
    echo
    echo ">> Make sure the repo is pushed to GitHub first (run push.sh)."
    echo ">> Then open:  https://vercel.com/new"
    echo ">> Pick your GitHub account → select the matrik-mlm repo → Deploy."
    echo ">> Vercel auto-detects the static index.html — no settings needed."
    echo ">> vercel.json in this folder sets clean caching automatically."
    ;;
  *)
    echo "Invalid choice. Re-run and pick 1 or 2."; exit 1;;
esac

echo
echo "  Demo logins (same on every deploy):"
echo "    Member: ID M100001  /  PIN 1234"
echo "    Admin:  user admin  /  pass admin"
