#!/bin/bash
# Deploy ACKO prototype to GitHub Pages
# Run from Terminal: ./deploy.sh

cd "$(dirname "$0")"

echo "Pushing to GitHub..."
if git push -u origin main; then
  echo "Push succeeded."
else
  echo "Push failed (run this script from Terminal where you're logged into GitHub)."
  echo "Continuing to open Pages settings..."
fi

echo ""
echo "Opening GitHub Pages settings..."
open "https://github.com/appuajt/My_Home_Page/settings/pages" 2>/dev/null || xdg-open "https://github.com/appuajt/My_Home_Page/settings/pages" 2>/dev/null || echo "Open: https://github.com/appuajt/My_Home_Page/settings/pages"

echo ""
echo "Next: Set Source to 'Deploy from a branch', Branch: main, Folder: / (root), Save"
echo ""
echo "Your shareable link (live in 1–2 min): https://appuajt.github.io/My_Home_Page/"
