#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# deploy.sh  —  Deploy to https://aquamarine-creponne-812ec3.netlify.app/
# 
# Requirements: Node.js ≥ 16, npm
# Usage: bash deploy.sh
# ─────────────────────────────────────────────────────────────
set -e

SITE_ID="aquamarine-creponne-812ec3"   # Netlify site name/ID
DEPLOY_DIR="$(cd "$(dirname "$0")" && pwd)"  # this folder

echo "──────────────────────────────────────"
echo " ARC RAIDERS — Netlify Deploy"
echo "──────────────────────────────────────"

# 1. Install Netlify CLI if not present
if ! command -v netlify &> /dev/null; then
  echo "► Installing netlify-cli..."
  npm install -g netlify-cli
fi

echo "► netlify-cli: $(netlify --version)"

# 2. Login check — opens browser if not already authenticated
echo "► Checking auth..."
netlify status || netlify login

# 3. Deploy to production
echo "► Deploying to https://aquamarine-creponne-812ec3.netlify.app/ ..."
netlify deploy \
  --prod \
  --dir "$DEPLOY_DIR" \
  --site "$SITE_ID" \
  --message "Arc Raiders Dashboard — $(date '+%Y-%m-%d %H:%M')"

echo ""
echo "✓ Deploy complete!"
echo "  Live at: https://aquamarine-creponne-812ec3.netlify.app/"
