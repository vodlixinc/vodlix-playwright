#!/bin/bash
# Vodlix Playwright Setup — macOS / Linux

set -e

echo ""
echo "=============================="
echo "  Vodlix Playwright Setup"
echo "=============================="
echo ""

# Check Node.js
if ! command -v node &>/dev/null; then
  echo "❌  Node.js not found."
  echo ""
  echo "Install it first:"
  echo "  → Mac:   brew install node"
  echo "  → Or:    https://nodejs.org (download LTS)"
  echo ""
  exit 1
fi

NODE_VER=$(node -v)
echo "✅  Node.js $NODE_VER found"

# Check npm
if ! command -v npm &>/dev/null; then
  echo "❌  npm not found. Reinstall Node.js from https://nodejs.org"
  exit 1
fi

echo "✅  npm $(npm -v) found"
echo ""

# Install dependencies
echo "📦  Installing npm dependencies..."
npm install

echo ""
echo "🌐  Installing Playwright browsers..."
npx playwright install chromium

echo ""
echo "=============================="
echo "  ✅  Setup complete!"
echo ""
echo "  Next steps:"
echo "  • Record a test:  npm run record:vodlix"
echo "  • Run tests:      npm test"
echo "  • View report:    npm run report"
echo "=============================="
echo ""
