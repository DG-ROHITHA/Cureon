#!/bin/bash
# Quick start script for Advanced RAG System

set -e

echo "🚀 Advanced RAG System - Quick Start"
echo "===================================="

# Check Python version
echo "📋 Checking Python version..."
python_version=$(python3 --version 2>&1 | awk '{print $2}')
echo "✅ Python $python_version detected"

# Check if Ollama is installed
echo ""
echo "📋 Checking Ollama installation..."
if command -v ollama &> /dev/null; then
    echo "✅ Ollama is installed"
    
    # Check if llama3 model is available
    if ollama list | grep -q "llama3"; then
        echo "✅ LLaMA 3 model is available"
    else
        echo "⚠️  LLaMA 3 model not found. Pulling model..."
        ollama pull llama3
        echo "✅ LLaMA 3 model downloaded"
    fi
else
    echo "❌ Ollama is not installed"
    echo "Please install Ollama from: https://ollama.com"
    exit 1
fi

# Create virtual environment if it doesn't exist
echo ""
echo "📦 Setting up Python environment..."
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
    echo "✅ Virtual environment created"
fi

# Activate virtual environment
source venv/bin/activate
echo "✅ Virtual environment activated"

# Install dependencies
echo ""
echo "📦 Installing dependencies..."
pip install -q --upgrade pip
pip install -q -r requirements.txt
echo "✅ Dependencies installed"

# Create .env if it doesn't exist
if [ ! -f ".env" ]; then
    echo ""
    echo "⚙️  Creating .env file..."
    cp .env.example .env
    echo "✅ .env file created (please customize if needed)"
fi

# Start the application
echo ""
echo "🌐 Starting Advanced RAG System..."
echo "===================================="
echo ""
echo "📍 API will be available at: http://localhost:8000"
echo "📖 Interactive docs at: http://localhost:8000/docs"
echo ""
echo "Press Ctrl+C to stop"
echo ""

uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
