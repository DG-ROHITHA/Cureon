# Navigate to project directory
Set-Location "C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system"

# Set environment variable for LLaMA 3
$env:LLAMA_MODEL = "llama3"

# Activate virtual environment and run server
& "C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system\venv\Scripts\python.exe" -m uvicorn app.main:app --reload --port 8000
