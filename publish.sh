#!/bin/bash
# Jerk Gel Docs Publisher
# Run this to sync latest changes from your main folder and push to GitHub

SOURCE="/Users/davisballard/Documents/claude-creative-work/Agency_Simulation_Root/06_Brands/Jerk_Gel/"
DEST="/Users/davisballard/Documents/jerkgel-docs/"

echo "📦 Syncing Jerk Gel files..."
rsync -av --delete --exclude='.git' --exclude='.cursor' --exclude='publish.sh' --exclude='README.md' --exclude='09_Ad_Factory' "$SOURCE" "$DEST"

echo "📝 Committing changes..."
cd "$DEST"
git add .
git commit -m "Update: $(date '+%Y-%m-%d %H:%M')" || echo "No changes to commit"

echo "🚀 Pushing to GitHub..."
git push

echo "✅ Done! GitBook will auto-update in ~1 minute."
