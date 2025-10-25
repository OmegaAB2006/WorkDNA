#!/bin/bash

echo "==================================="
echo "GitHub Push Helper for WorkDNA"
echo "==================================="
echo ""
echo "Repository: https://github.com/OmegaAB2006/atria.git"
echo "Branch: master"
echo ""
echo "You have 2 options to push your code:"
echo ""
echo "OPTION 1: Use GitHub Personal Access Token (Recommended)"
echo "----------------------------------------"
echo "1. Go to: https://github.com/settings/tokens"
echo "2. Click 'Generate new token (classic)'"
echo "3. Give it a name: 'WorkDNA Project'"
echo "4. Select scope: 'repo'"
echo "5. Generate and copy the token"
echo ""
echo "Then run this command:"
echo "  git push -u origin master"
echo ""
echo "When prompted:"
echo "  Username: OmegaAB"
echo "  Password: [paste your token]"
echo ""
echo "----------------------------------------"
echo ""
echo "OPTION 2: Use GitHub CLI (gh)"
echo "----------------------------------------"
echo "Run these commands:"
echo "  gh auth login"
echo "  git push -u origin master"
echo ""
echo "==================================="
echo ""

# Check if GitHub CLI is installed
if command -v gh &> /dev/null; then
    echo "GitHub CLI detected! You can use Option 2."
    read -p "Do you want to authenticate with GitHub CLI now? (y/n): " choice
    if [ "$choice" = "y" ]; then
        gh auth login
        echo ""
        echo "Now pushing to GitHub..."
        git push -u origin master
    fi
else
    echo "GitHub CLI not found. Please use Option 1 (Personal Access Token)"
    echo ""
    read -p "Press Enter to open GitHub token page in browser..."
    xdg-open "https://github.com/settings/tokens/new" 2>/dev/null || open "https://github.com/settings/tokens/new" 2>/dev/null
    echo ""
    echo "After creating your token, run: git push -u origin master"
fi
