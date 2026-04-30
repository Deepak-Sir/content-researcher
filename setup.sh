#!/usr/bin/env bash
# setup.sh — one-command repo initialization
# After downloading or cloning this folder, run:
#   bash setup.sh
# It will initialize the git repo, make the first commit,
# and (optionally) push to your GitHub remote.

set -e

REPO_URL="https://github.com/Deepak-Sir/content-researcher.git"

echo "🛡️  Content Researcher — God Mode Edition"
echo "    Repo setup script"
echo ""

# Check git is installed
if ! command -v git &> /dev/null; then
  echo "❌ git is not installed. Install git first: https://git-scm.com/downloads"
  exit 1
fi

# Initialize repo if not already initialized
if [ ! -d ".git" ]; then
  echo "📦 Initializing git repository..."
  git init -b main
else
  echo "✅ Git repo already initialized."
fi

# Stage everything
echo "📝 Staging files..."
git add -A

# Make the first commit if there's no HEAD yet
if ! git rev-parse --verify HEAD &> /dev/null; then
  echo "💾 Creating initial commit..."
  git commit -m "feat: initial release v3.0.0 — god-mode content researcher skill"
else
  echo "✅ Repo already has commits."
fi

# Add remote if missing
if ! git remote get-url origin &> /dev/null; then
  echo "🔗 Adding remote origin: $REPO_URL"
  git remote add origin "$REPO_URL"
else
  echo "✅ Remote 'origin' already configured."
fi

echo ""
echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Make sure the repo exists on GitHub: $REPO_URL"
echo "     (Create it as an empty repo — no README, no .gitignore)"
echo ""
echo "  2. Push:"
echo "     git push -u origin main"
echo ""
echo "  3. (Optional) Tag the release:"
echo "     git tag -a v3.0.0 -m \"v3.0.0 — God Mode Edition\""
echo "     git push origin v3.0.0"
echo ""
echo "Then on GitHub, add these repo topics for discoverability:"
echo "  claude, claude-skills, claude-code, anthropic, ai-writing,"
echo "  anti-hallucination, content-research, fact-verification,"
echo "  seo, geo, aeo, prompt-engineering, ai-content"
echo ""
