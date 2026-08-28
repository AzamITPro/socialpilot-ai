# =============================================================
# SocialPilot AI - Development Setup Script (Windows PowerShell)
# =============================================================
# Run this script once to set up the development environment.
#
# Usage:
#   .\scripts\setup.ps1
# =============================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SocialPilot AI - Development Setup"     -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ----- Check Prerequisites -----
Write-Host "[1/6] Checking prerequisites..." -ForegroundColor Yellow

$nodeVersion = node --version 2>$null
if (-not $nodeVersion) {
    Write-Host "  ERROR: Node.js is not installed." -ForegroundColor Red
    exit 1
}
Write-Host "  Node.js: $nodeVersion" -ForegroundColor Green

$pythonVersion = python --version 2>$null
if (-not $pythonVersion) {
    Write-Host "  ERROR: Python is not installed." -ForegroundColor Red
    exit 1
}
Write-Host "  Python: $pythonVersion" -ForegroundColor Green

$gitVersion = git --version 2>$null
if (-not $gitVersion) {
    Write-Host "  ERROR: Git is not installed." -ForegroundColor Red
    exit 1
}
Write-Host "  Git: $gitVersion" -ForegroundColor Green

$pgReady = pg_isready 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "  WARNING: PostgreSQL is not running." -ForegroundColor Yellow
} else {
    Write-Host "  PostgreSQL: Running" -ForegroundColor Green
}

# ----- Backend Setup -----
Write-Host ""
Write-Host "[2/6] Setting up backend..." -ForegroundColor Yellow

if (-not (Test-Path "backend\venv")) {
    Write-Host "  Creating Python virtual environment..."
    python -m venv backend\venv
}
Write-Host "  Virtual environment: OK" -ForegroundColor Green

Write-Host "  Installing backend dependencies..."
& backend\venv\Scripts\pip.exe install -e "backend[dev]" --quiet
Write-Host "  Backend dependencies: OK" -ForegroundColor Green

# ----- Backend .env -----
Write-Host ""
Write-Host "[3/6] Checking backend configuration..." -ForegroundColor Yellow

if (-not (Test-Path "backend\.env")) {
    Copy-Item "backend\.env.example" "backend\.env"
    Write-Host "  Created backend\.env from template" -ForegroundColor Green
} else {
    Write-Host "  backend\.env already exists" -ForegroundColor Green
}

# ----- Frontend Setup -----
Write-Host ""
Write-Host "[4/6] Setting up frontend..." -ForegroundColor Yellow

if (-not (Test-Path "frontend\node_modules")) {
    Write-Host "  Installing frontend dependencies..."
    Set-Location frontend
    npm install --quiet
    Set-Location ..
}
Write-Host "  Frontend dependencies: OK" -ForegroundColor Green

# ----- Frontend .env -----
Write-Host ""
Write-Host "[5/6] Checking frontend configuration..." -ForegroundColor Yellow

if (-not (Test-Path "frontend\.env.local")) {
    Copy-Item "frontend\.env.local.example" "frontend\.env.local"
    Write-Host "  Created frontend\.env.local from template" -ForegroundColor Green
} else {
    Write-Host "  frontend\.env.local already exists" -ForegroundColor Green
}

# ----- Done -----
Write-Host ""
Write-Host "[6/6] Setup complete!" -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  To start development servers, run:"     -ForegroundColor Cyan
Write-Host "    .\scripts\dev.ps1"                     -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
