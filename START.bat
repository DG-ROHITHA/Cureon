@echo off
title RAG System Server
color 0A
echo ============================================
echo   RAG SYSTEM SERVER STARTING
echo ============================================
echo.

cd /d C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system

echo [1/3] Setting environment...
set LLAMA_MODEL=llama3.2:1b

echo [2/3] Activating Python environment...
call venv\Scripts\activate.bat

echo [3/3] Starting server on http://localhost:8000
echo.
echo ============================================
echo   SERVER STARTING - PLEASE WAIT
echo ============================================
echo   When you see "Application startup complete"
echo   Open browser: http://localhost:8000/docs
echo ============================================
echo.

python -m uvicorn app.main:app --host 0.0.0.0 --port 8000

pause
