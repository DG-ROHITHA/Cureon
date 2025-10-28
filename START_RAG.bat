@echo off
echo ========================================
echo Starting RAG System
echo ========================================
echo.

cd /d C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system

echo Setting environment...
set LLAMA_MODEL=llama3.2:1b

echo Starting server...
echo.
echo Server will start in a few seconds...
echo Keep this window open!
echo.
echo When you see "Application startup complete", open your browser to:
echo http://localhost:8000/docs
echo.

call venv\Scripts\activate.bat
python -m uvicorn app.main:app --reload --port 8000

pause
