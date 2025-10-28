# Quick Reference Guide

## 🚀 Quick Start Commands

### Setup (First Time)
```bash
# Windows
.\start.ps1

# Linux/Mac
chmod +x start.sh
./start.sh
```

### Manual Start
```bash
# 1. Install Ollama
ollama pull llama3

# 2. Install dependencies
pip install -r requirements.txt

# 3. Run server
uvicorn app.main:app --reload
```

## 📡 API Quick Reference

### Base URL
```
http://localhost:8000
```

### Key Endpoints

#### Upload Documents
```bash
curl -X POST "http://localhost:8000/api/v1/upload" \
  -F "file=@documents.zip"
```

#### Query
```bash
curl -X POST "http://localhost:8000/api/v1/query" \
  -H "Content-Type: application/json" \
  -d "{\"query\": \"Your question here\", \"top_k\": 5}"
```

#### Evaluate
```bash
curl -X POST "http://localhost:8000/api/v1/evaluate" \
  -H "Content-Type: application/json" \
  -d "{\"questions\": [\"Question 1\", \"Question 2\"]}"
```

#### Health Check
```bash
curl http://localhost:8000/health
```

### Interactive Docs
Visit: http://localhost:8000/docs

## 🔧 Configuration

### Environment Variables (.env)
```env
LLAMA_MODEL=llama3
EMBEDDING_MODEL=all-MiniLM-L6-v2
TOP_K=5
API_PORT=8000
LOG_LEVEL=INFO
```

## 🧪 Testing

```bash
# All tests
pytest tests/ -v

# Specific tests
pytest tests/ -k "test_document_processor"

# Skip integration
pytest tests/ -m "not integration"
```

## 🐳 Docker

```bash
# Build
docker build -t rag-system .

# Run
docker run -p 8000:8000 -p 11434:11434 rag-system
```

## 📊 Response Format

```json
{
  "question": "string",
  "answer": "string",
  "contexts": ["string"],
  "sources": [{"source_id": 1, "content": "...", "metadata": {}}],
  "processing_time": 0.0,
  "confidence_score": 0.0
}
```

## 🎯 RAGAS Metrics

- **faithfulness**: Answer accuracy vs context
- **answer_relevancy**: Answer relevance to question
- **context_recall**: Context completeness
- **context_precision**: Context relevance

## 🔍 Troubleshooting

### Ollama Not Found
```bash
# Check if running
ollama list

# Restart (Windows)
# Restart Ollama Desktop app

# Restart (Linux)
systemctl restart ollama
```

### Port Already in Use
```bash
# Change port in .env
API_PORT=8001

# Or specify when running
uvicorn app.main:app --port 8001
```

### Model Download Issues
```bash
# Manual pull
ollama pull llama3

# Verify
ollama list
```

## 📝 Common Workflows

### 1. First Time Setup
1. Install Ollama
2. Run `start.ps1` or `start.sh`
3. Visit http://localhost:8000/docs

### 2. Upload Documents
1. Prepare ZIP with PDF/DOCX/TXT files
2. POST to `/api/v1/upload`
3. Wait for initialization

### 3. Query System
1. POST question to `/api/v1/query`
2. Review answer and sources
3. Check confidence score

### 4. Run Evaluation
1. Prepare test questions
2. POST to `/api/v1/evaluate`
3. Review RAGAS metrics

## 🎓 Key Files

- `app/main.py` - FastAPI application
- `app/core/rag_system.py` - Main orchestration
- `app/api/routes.py` - API endpoints
- `requirements.txt` - Dependencies
- `.env` - Configuration

## 📚 Documentation

- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc
- README.md: Comprehensive guide
- IMPLEMENTATION.md: Technical details
