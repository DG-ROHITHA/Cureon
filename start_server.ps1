# Auto-start RAG System
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting RAG System Server" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location "C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system"

Write-Host "Setting environment variables..." -ForegroundColor Yellow
$env:LLAMA_MODEL = "llama3.2:1b"

Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& ".\venv\Scripts\Activate.ps1"

Write-Host ""
Write-Host "Starting server on http://localhost:8000" -ForegroundColor Green
Write-Host "Wait for 'Application startup complete' message..." -ForegroundColor Green
Write-Host ""
Write-Host "Then open browser: http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host ""
Write-Host "KEEP THIS WINDOW OPEN!" -ForegroundColor Red
Write-Host ""

python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
