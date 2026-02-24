# Vodlix Playwright Setup — Windows (PowerShell)
# Run with: powershell -ExecutionPolicy Bypass -File setup.ps1

Write-Host ""
Write-Host "=============================="
Write-Host "  Vodlix Playwright Setup"
Write-Host "=============================="
Write-Host ""

# Check Node.js
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌  Node.js not found." -ForegroundColor Red
    Write-Host ""
    Write-Host "Install it first:"
    Write-Host "  → https://nodejs.org  (download LTS, run the installer)"
    Write-Host ""
    Write-Host "Then re-run this script."
    exit 1
}

$nodeVer = node -v
Write-Host "✅  Node.js $nodeVer found" -ForegroundColor Green

$npmVer = npm -v
Write-Host "✅  npm $npmVer found" -ForegroundColor Green
Write-Host ""

# Install dependencies
Write-Host "📦  Installing npm dependencies..."
npm install
if ($LASTEXITCODE -ne 0) { Write-Host "❌  npm install failed" -ForegroundColor Red; exit 1 }

Write-Host ""
Write-Host "🌐  Installing Playwright browsers..."
npx playwright install chromium
if ($LASTEXITCODE -ne 0) { Write-Host "❌  Browser install failed" -ForegroundColor Red; exit 1 }

Write-Host ""
Write-Host "==============================" -ForegroundColor Green
Write-Host "  ✅  Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "  Next steps:"
Write-Host "  • Record a test:  npm run record:vodlix"
Write-Host "  • Run tests:      npm test"
Write-Host "  • View report:    npm run report"
Write-Host "==============================" -ForegroundColor Green
Write-Host ""
