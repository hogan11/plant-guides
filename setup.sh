#!/bin/bash

# =============================================================================
# PLANT-GUIDES: First-Time Setup Script
# =============================================================================
# This script initializes the git repository and pushes to GitHub.
# Run this ONCE to set up your repository.
#
# Prerequisites:
#   - git installed
#   - GitHub account
#   - GitHub Personal Access Token (for HTTPS) or SSH key configured
#
# Usage:
#   chmod +x setup.sh
#   ./setup.sh
# =============================================================================

set -e  # Exit on any error

REPO_NAME="plant-guides"
GITHUB_USERNAME=""

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║           🌿 Plant Guides - Repository Setup 🌿                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Error: GitHub username is required."
    exit 1
fi

echo ""
echo "📁 Initializing git repository..."
git init

echo ""
echo "📝 Adding files..."
git add .

echo ""
echo "💾 Creating initial commit..."
git commit -m "Initial commit: The Art of Repotting infographic"

echo ""
echo "🔗 Adding GitHub remote..."
git branch -M main
git remote add origin "https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "⚠️  IMPORTANT: Before pushing, you need to create the repository on GitHub!"
echo ""
echo "   1. Go to: https://github.com/new"
echo "   2. Repository name: ${REPO_NAME}"
echo "   3. Make it PUBLIC"
echo "   4. Do NOT initialize with README (we already have one)"
echo "   5. Click 'Create repository'"
echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
read -p "Press Enter once you've created the repository on GitHub..."

echo ""
echo "🚀 Pushing to GitHub..."
git push -u origin main

echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "⚙️  Now let's enable GitHub Pages..."
echo ""
echo "   1. Go to: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}/settings/pages"
echo "   2. Under 'Source', select 'Deploy from a branch'"
echo "   3. Select 'main' branch and '/ (root)' folder"
echo "   4. Click 'Save'"
echo ""
echo "   Your site will be live in ~1 minute at:"
echo "   🌐 https://${GITHUB_USERNAME}.github.io/${REPO_NAME}"
echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "✅ Setup complete! Use ./publish.sh for future updates."
echo ""
