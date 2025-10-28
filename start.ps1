# Quick start script for Advanced RAG System (Windows PowerShell)

Write-Host "🚀 Advanced RAG System - Quick Start" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green

# Check Python version
Write-Host "`n📋 Checking Python version..." -ForegroundColor Cyan
try {
    $pythonVersion = & python --version 2>&1
    Write-Host "✅ $pythonVersion detected" -ForegroundColor Green
} catch {
    Write-Host "❌ Python not found. Please install Python 3.9+" -ForegroundColor Red
    exit 1
}

# Check if Ollama is installed
Write-Host "`n📋 Checking Ollama installation..." -ForegroundColor Cyan
try {
    $ollamaCheck = & ollama list 2>&1
    Write-Host "✅ Ollama is installed" -ForegroundColor Green
    
    # Check if llama3 model is available
    if ($ollamaCheck -match "llama3") {
        Write-Host "✅ LLaMA 3 model is available" -ForegroundColor Green
    } else {
        Write-Host "⚠️  LLaMA 3 model not found. Pulling model..." -ForegroundColor Yellow
        ollama pull llama3
        Write-Host "✅ LLaMA 3 model downloaded" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Ollama is not installed" -ForegroundColor Red
    Write-Host "Please install Ollama from: https://ollama.com" -ForegroundColor Yellow
    exit 1
}

# Create virtual environment if it doesn't exist
Write-Host "`n📦 Setting up Python environment..." -ForegroundColor Cyan
if (-not (Test-Path "venv")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Yellow
    python -m venv venv
    Write-Host "✅ Virtual environment created" -ForegroundColor Green
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& .\venv\Scripts\Activate.ps1
Write-Host "✅ Virtual environment activated" -ForegroundColor Green

# Install dependencies
Write-Host "`n📦 Installing dependencies..." -ForegroundColor Cyan
pip install --upgrade pip --quiet
pip install -r requirements.txt --quiet
Write-Host "✅ Dependencies installed" -ForegroundColor Green

# Create .env if it doesn't exist
if (-not (Test-Path ".env")) {
    Write-Host "`n⚙️  Creating .env file..." -ForegroundColor Cyan
    Copy-Item .env.example .env
    Write-Host "✅ .env file created (please customize if needed)" -ForegroundColor Green
}

# Start the application
Write-Host "`n🌐 Starting Advanced RAG System..." -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""
Write-Host "📍 API will be available at: http://localhost:8000" -ForegroundColor Cyan
Write-Host "📖 Interactive docs at: http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop" -ForegroundColor Yellow
Write-Host ""

uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
