# =============================================================
# SocialPilot AI - Development Server Script (Windows PowerShell)
# =============================================================
# Starts both the frontend and backend development servers.
#
# Usage:
#   .\scripts\dev.ps1
#
# This starts:
#   - Backend:  http://localhost:8000 (FastAPI with auto-reload)
#   - Frontend: http://localhost:3000 (Next.js dev server)
#   - API Docs: http://localhost:8000/docs (Swagger UI)
# =============================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SocialPilot AI - Development Servers"   -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ----- Start Backend -----
Write-Host "Starting backend server (port 8000)..." -ForegroundColor Yellow
$backendProcess = Start-Process -FilePath "backend\venv\Scripts\python.exe" `
    -ArgumentList "-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload" `
    -WorkingDirectory "backend" `
    -PassThru `
    -NoNewWindow

Write-Host "  Backend PID: $($backendProcess.Id)" -ForegroundColor Green

# ----- Start Frontend -----
Write-Host "Starting frontend server (port 3000)..." -ForegroundColor Yellow
$frontendProcess = Start-Process -FilePath "npm" `
    -ArgumentList "run", "dev" `
    -WorkingDirectory "frontend" `
    -PassThru `
    -NoNewWindow

Write-Host "  Frontend PID: $($frontendProcess.Id)" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Servers running:"                       -ForegroundColor Cyan
Write-Host "    Frontend: http://localhost:3000"       -ForegroundColor White
Write-Host "    Backend:  http://localhost:8000"       -ForegroundColor White
Write-Host "    API Docs: http://localhost:8000/docs"  -ForegroundColor White
Write-Host ""
Write-Host "  Press Ctrl+C to stop all servers"        -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan

# ----- Wait and cleanup -----
try {
    Wait-Process -Id $backendProcess.Id
} finally {
    Write-Host ""
    Write-Host "Stopping servers..." -ForegroundColor Yellow
    Stop-Process -Id $backendProcess.Id -ErrorAction SilentlyContinue
    Stop-Process -Id $frontendProcess.Id -ErrorAction SilentlyContinue
    # Also stop any orphaned node processes from npm run dev
    Get-Process -Name "node" -ErrorAction SilentlyContinue | Where-Object {
        $_.MainWindowTitle -eq ""
    } | Stop-Process -ErrorAction SilentlyContinue
    Write-Host "All servers stopped." -ForegroundColor Green
}
