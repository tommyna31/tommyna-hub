#!/usr/bin/env bash
# Deploy the tommyna-hub media kit to www.tommyna.com
# Usage:  bash deploy.sh

set -uo pipefail

echo "→ Folder: $(pwd)"
echo

fail() { echo "✗ $1"; echo; exit 1; }

# --- Sanity checks: catch the mistakes that silently deploy the old site ---

if [ ! -f index.html ]; then
  fail "No index.html in this folder. You are in the wrong directory."
fi

if [ ! -f wrangler.toml ]; then
  fail "No wrangler.toml in this folder. You are in the wrong directory."
fi

if ! grep -q '^\[assets\]' wrangler.toml; then
  fail "wrangler.toml has no [assets] block, so nothing will be served as files."
fi

if grep -qE '^[[:space:]]*main[[:space:]]*=' wrangler.toml; then
  fail "wrangler.toml still contains a 'main =' line. Delete that line — while it exists, wrangler uploads the old worker.js and ignores index.html."
fi

if [ -f worker.js ]; then
  echo "⚠  worker.js is present. It is listed in .assetsignore, so it will NOT be uploaded."
  echo "   If you no longer need it, delete it to avoid confusion."
  echo
fi

if [ -d logos ]; then
  count=$(ls -1 logos | wc -l | tr -d ' ')
  echo "✓ logos/ found — $count file(s)"
else
  echo "⚠  No logos/ folder. Brand tiles will fall back to text."
fi

if [ -f headshot.jpg ]; then
  echo "✓ headshot.jpg found"
else
  echo "⚠  No headshot.jpg — the hero will show the 'TN' initials."
fi

echo
echo "→ Deploying to Cloudflare..."
echo

npx wrangler deploy
status=$?

echo
if [ $status -ne 0 ]; then
  echo "✗ Deploy failed. Read the error above."
  echo "  Most common cause: not logged in. Run:  npx wrangler login"
  exit $status
fi

echo "✓ Deployed."
echo
echo "Verify the logos are being served:"
echo "  curl -I https://www.tommyna.com/logos/nongshim.png"
echo "  (200 = working, 404 = file missing or misnamed)"
