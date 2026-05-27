#!/bin/bash
# ─────────────────────────────────────────────────────────────
# ServiceNow ITSM Simulation — GitHub Push Script
# ─────────────────────────────────────────────────────────────
# Usage:
#   chmod +x scripts/setup.sh
#   ./scripts/setup.sh
# ─────────────────────────────────────────────────────────────

set -e

REPO_NAME="servicenow-itsm-simulation"
BRANCH="main"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║   ServiceNow ITSM Simulation — GitHub Setup             ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# ── Step 1: Check git ─────────────────────────────────────────
if ! command -v git &> /dev/null; then
  echo "❌ Git not found. Install git first: https://git-scm.com"
  exit 1
fi
echo "✓ Git found: $(git --version)"

# ── Step 2: Init repo ─────────────────────────────────────────
if [ ! -d ".git" ]; then
  echo ""
  echo "→ Initializing git repository..."
  git init
  echo "✓ Git initialized"
else
  echo "✓ Git repository already initialized"
fi

# ── Step 3: Set branch ────────────────────────────────────────
git checkout -B "$BRANCH" 2>/dev/null || git checkout "$BRANCH"

# ── Step 4: Stage all files ───────────────────────────────────
echo ""
echo "→ Staging files..."
git add .
echo "✓ Files staged"

# ── Step 5: Commit ────────────────────────────────────────────
echo ""
echo "→ Creating initial commit..."
git commit -m "feat: initial ServiceNow ITSM simulation

- GlideRecord simulation engine (src/scripts/glide-record.js)
- Business Rules auto-routing & categorization engine
- SLA Engine with P1-P4 compliance tracking
- CMDB Engine with impact analysis & risk scoring
- Incident + Change management data (JSON tables)
- Full-stack dashboard (index.html): incident portal,
  change management, CMDB viewer, SLA reports
- Interactive Service Portal with live Business Rule trace
- 8 sample incidents with realistic SLA scenarios
- 4 change requests including emergency CAB workflow
- 8 CMDB Configuration Items with relationship graph

ITIL v4 aligned. Mirrors ServiceNow PDI patterns."

echo "✓ Commit created"

# ── Step 6: Add remote ────────────────────────────────────────
echo ""
echo "══════════════════════════════════════════════════════════"
echo ""
echo "Now let's connect to GitHub."
echo ""
read -p "Enter your GitHub username: " GH_USER

if [ -z "$GH_USER" ]; then
  echo "⚠  No username entered. Skipping remote setup."
  echo ""
  echo "Run these commands manually:"
  echo "  git remote add origin https://github.com/YOUR_USERNAME/$REPO_NAME.git"
  echo "  git push -u origin $BRANCH"
  exit 0
fi

REMOTE_URL="https://github.com/$GH_USER/$REPO_NAME.git"

# Remove existing remote if present
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE_URL"
echo "✓ Remote added: $REMOTE_URL"

# ── Step 7: Push ──────────────────────────────────────────────
echo ""
echo "→ Pushing to GitHub..."
echo "  (You may be prompted for your GitHub credentials)"
echo "  (Use a Personal Access Token as your password)"
echo ""

git push -u origin "$BRANCH"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║   ✅ Successfully pushed to GitHub!                     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "  Repository: https://github.com/$GH_USER/$REPO_NAME"
echo ""
echo "  Next steps:"
echo "  1. Visit your repo and add a description"
echo "  2. Add topics: servicenow itil itsm javascript simulation"
echo "  3. Enable GitHub Pages (Settings → Pages → main / root)"
echo "     → Your dashboard will be live at:"
echo "     https://$GH_USER.github.io/$REPO_NAME"
echo ""
