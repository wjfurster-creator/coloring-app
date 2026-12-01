#!/usr/bin/env bash
# Manual push helper (not needed if the repo was created via the API).
# Usage: ./push-to-github.sh your-username your-repo-name
set -e
cd "$(dirname "$0")"
USER="$1"; REPO="$2"
[ -z "$USER" ] && { echo "Usage: ./push-to-github.sh <github-username> <repo-name>"; exit 1; }
[ -z "$REPO" ] && REPO="coloring-app"
git remote remove origin 2>/dev/null || true
git remote add origin "git@github.com:${USER}/${REPO}.git"
git push -u origin main
echo "Done — check https://github.com/${USER}/${REPO} and run the 'Build APK' workflow."
