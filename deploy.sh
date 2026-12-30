#!/usr/bin/env bash
# PROof — publish script (create public repo -> push main -> enable GitHub Pages -> verify)
# Usage: ./deploy.sh <github-account>      (default account below)
set -euo pipefail

ACCOUNT="${1:-bumritto}"
REPO="${ACCOUNT}/proof-license-register"
DIR="$(cd "$(dirname "$0")" && pwd)"
PAGES_URL="https://${ACCOUNT}.github.io/proof-license-register/"

echo "1) Account: $(gh api user --jq .login)"

# 1) Create public repo
if gh repo view "$REPO" >/dev/null 2>&1; then
  echo "Repo already exists: $REPO"
else
  gh repo create "$REPO" --public --description "PROof — free PRO License Register for ASCAP / BMI / SESAC / GMR music licenses"
fi

# 2) Push main branch from this folder
cd "$DIR"
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/${REPO}.git"
fi
git branch -M main
git push -u origin main

# 3) Enable GitHub Pages from main branch root
if ! gh api "repos/${REPO}/pages" >/dev/null 2>&1; then
  gh api -X POST "repos/${REPO}/pages" -f 'source[branch]=main' -f 'source[path]=/'
else
  echo "GitHub Pages already configured"
fi

# 4) Wait for the Pages build and verify the live page
for i in $(seq 1 30); do
  code="$(curl -s -o /tmp/proof.html -w '%{http_code}' -L "$PAGES_URL" || true)"
  if [ "$code" = "200" ] && grep -q "PROof — PRO License Register" /tmp/proof.html; then
    echo "VERIFIED LIVE: $PAGES_URL (HTTP $code)"
    exit 0
  fi
  echo "  attempt ${i}: HTTP ${code} — waiting 10s"
  sleep 10
done
echo "GitHub Pages not live yet. Check build status: gh api repos/${REPO}/pages"
exit 1
