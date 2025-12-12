#!/bin/bash

# =============================================================================
# PLANT-GUIDES: Publish Script
# =============================================================================
# Use this script to publish updates to your plant-guides site.
# GitHub Pages will automatically update within ~1 minute of pushing.
#
# Usage:
#   ./publish.sh                    # Auto-generated commit message
#   ./publish.sh "Added new guide"  # Custom commit message
# =============================================================================

set -e  # Exit on any error

# Default commit message
COMMIT_MSG="${1:-Update plant guides $(date '+%Y-%m-%d %H:%M')}"

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║              🌿 Publishing Plant Guides 🌿                     ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check if there are changes
if git diff --quiet && git diff --staged --quiet; then
    echo "ℹ️  No changes to publish."
    exit 0
fi

echo "📝 Staging changes..."
git add .

echo ""
echo "💾 Committing: ${COMMIT_MSG}"
git commit -m "$COMMIT_MSG"

echo ""
echo "🚀 Pushing to GitHub..."
git push

echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "✅ Published! Your site will update in ~1 minute."
echo ""
REMOTE_URL=$(git remote get-url origin 2>/dev/null || echo "")
if [[ $REMOTE_URL =~ github\.com[:/]([^/]+)/([^/.]+) ]]; then
    USERNAME="${BASH_REMATCH[1]}"
    REPO="${BASH_REMATCH[2]}"
    echo "🌐 https://${USERNAME}.github.io/${REPO}"
fi
echo ""
