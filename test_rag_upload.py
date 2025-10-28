"""
Test script to upload documents and query the RAG system
"""
import requests
import json
import time

# API base URL
BASE_URL = "http://localhost:8000"

def check_health():
    """Check if the server is running"""
    try:
        response = requests.get(f"{BASE_URL}/health", timeout=5)
        print("✅ Server is running!")
        print(f"Health Status: {response.json()}")
        return True
    except Exception as e:
        print(f"❌ Server is not responding: {e}")
        return False

def upload_document(zip_path):
    """Upload a ZIP file with documents"""
    print(f"\n📤 Uploading document from: {zip_path}")
    
    try:
        with open(zip_path, 'rb') as f:
            files = {'file': ('medical_docs.zip', f, 'application/zip')}
            response = requests.post(f"{BASE_URL}/api/v1/upload", files=files, timeout=300)
        
        if response.status_code == 200:
            result = response.json()
            print("✅ Upload successful!")
            print(f"   Documents processed: {result.get('document_count', 'N/A')}")
            print(f"   Processing time: {result.get('processing_time', 'N/A')}s")
            return True
        else:
            print(f"❌ Upload failed: {response.status_code}")
            print(f"   Error: {response.text}")
            return False
    except Exception as e:
        print(f"❌ Upload error: {e}")
        return False

def query_rag(question, evaluate=False):
    """Query the RAG system"""
    print(f"\n❓ Asking: {question}")
    
    try:
        payload = {
            "query": question,
            "top_k": 5,
            "evaluate": evaluate,
            "temperature": 0.1
        }
        
        response = requests.post(
            f"{BASE_URL}/api/v1/query",
            json=payload,
            timeout=60
        )
        
        if response.status_code == 200:
            result = response.json()
            print("\n" + "="*80)
            print(f"📝 ANSWER:")
            print(result['answer'])
            print("\n" + "="*80)
            print(f"\n📚 SOURCES ({len(result['sources'])} retrieved):")
            for i, source in enumerate(result['sources'][:3], 1):
                print(f"\n   Source {i}:")
                print(f"   {source['content'][:200]}...")
            
            print("\n" + "="*80)
            print(f"⏱️  Processing time: {result['processing_time']:.2f}s")
            print(f"🎯 Confidence score: {result['confidence_score']:.2f}")
            
            if evaluate and 'evaluation_metrics' in result:
                print(f"\n📊 RAGAS Metrics:")
                metrics = result['evaluation_metrics']
                print(f"   Faithfulness: {metrics.get('faithfulness', 'N/A')}")
                print(f"   Answer Relevancy: {metrics.get('answer_relevancy', 'N/A')}")
                print(f"   Context Recall: {metrics.get('context_recall', 'N/A')}")
                print(f"   Context Precision: {metrics.get('context_precision', 'N/A')}")
            
            print("="*80)
            return result
        else:
            print(f"❌ Query failed: {response.status_code}")
            print(f"   Error: {response.text}")
            return None
    except Exception as e:
        print(f"❌ Query error: {e}")
        return None

def main():
    """Main test flow"""
    print("🚀 Testing RAG System\n")
    
    # 1. Check if server is running
    if not check_health():
        print("\n❌ Please start the server first: python -m uvicorn app.main:app --reload")
        return
    
    time.sleep(2)
    
    # 2. Upload documents
    zip_path = r"C:\Users\unnat\Downloads\HackACure-Dataset\medical_docs.zip"
    if not upload_document(zip_path):
        print("\n❌ Upload failed. Cannot proceed with queries.")
        return
    
    print("\n⏳ Waiting for indexing to complete...")
    time.sleep(3)
    
    # 3. Test queries
    test_questions = [
        "What is the circulatory system?",
        "Explain the structure and function of the heart",
        "What are the main components of the respiratory system?"
    ]
    
    print("\n" + "="*80)
    print("🧪 TESTING RAG SYSTEM WITH SAMPLE QUESTIONS")
    print("="*80)
    
    for i, question in enumerate(test_questions, 1):
        print(f"\n\n{'='*80}")
        print(f"TEST {i}/{len(test_questions)}")
        print('='*80)
        
        # First query without evaluation (faster)
        result = query_rag(question, evaluate=False)
        
        if result is None:
            print(f"⚠️  Skipping question {i} due to error")
            continue
        
        time.sleep(2)
    
    # 4. One query WITH evaluation (slower but shows metrics)
    print("\n\n" + "="*80)
    print("📊 TESTING WITH RAGAS EVALUATION")
    print("="*80)
    
    query_rag(test_questions[0], evaluate=True)
    
    print("\n\n✅ Testing complete!")
    print("\n💡 TIP: You can also access the API docs at: http://localhost:8000/docs")

if __name__ == "__main__":
    main()
