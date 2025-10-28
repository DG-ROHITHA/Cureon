# Advanced RAG System with LLaMA 3 & RAGAS Evaluation

Production-grade RAG system with hybrid retrieval, LLaMA 3 generation, and RAGAS evaluation.

## Quick Start

1. Install Ollama and pull LLaMA 3: `ollama pull llama3`
2. Install dependencies: `pip install -r requirements.txt`
3. Run: `uvicorn app.main:app --reload`
4. Visit: http://localhost:8000/docs

## Features

- Hybrid retrieval (FAISS + BM25)
- LLaMA 3 via Ollama
- RAGAS evaluation metrics
- ZIP document upload
- Source attribution

## API Endpoints

- POST /api/v1/upload - Upload documents
- POST /api/v1/query - Query system
- POST /api/v1/evaluate - Run evaluation
- GET /health - Health check

See /docs for full documentation.
