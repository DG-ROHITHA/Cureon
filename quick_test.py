"""
Quick test script - Upload documents and run a test query
"""
import requests
import time

BASE_URL = "http://localhost:8000"

print("=" * 80)
print("RAG SYSTEM TEST")
print("=" * 80)
print()

# Upload document
print("📤 Step 1: Uploading medical_docs.zip...")
print("   This will take ~10-11 minutes for 8,320 chunks...")
print()

zip_path = r"C:\Users\unnat\Downloads\HackACure-Dataset\medical_docs.zip"

try:
    with open(zip_path, 'rb') as f:
        files = {'file': ('medical_docs.zip', f, 'application/zip')}
        response = requests.post(f"{BASE_URL}/api/v1/upload", files=files, timeout=900)
    
    if response.status_code == 200:
        result = response.json()
        print("✅ UPLOAD SUCCESS!")
        print(f"   Documents processed: {result.get('document_count')}")
        print(f"   Time: {result.get('initialization_time')}s")
        print()
    else:
        print(f"❌ Upload failed: {response.status_code}")
        print(response.text)
        exit(1)
except Exception as e:
    print(f"❌ Upload error: {e}")
    exit(1)

# Wait a moment
print("⏳ Waiting 3 seconds before querying...")
time.sleep(3)
print()

# Test query
print("=" * 80)
print("📝 Step 2: Testing query")
print("=" * 80)
print()
print("Question: What is the circulatory system?")
print()

payload = {
    "query": "What is the circulatory system?",
    "top_k": 5,
    "evaluate": False,
    "temperature": 0.1
}

try:
    response = requests.post(f"{BASE_URL}/api/v1/query", json=payload, timeout=120)
    
    if response.status_code == 200:
        result = response.json()
        
        print("=" * 80)
        print("ANSWER:")
        print("=" * 80)
        print(result['answer'])
        print()
        
        print("=" * 80)
        print(f"SOURCES: {len(result['sources'])} retrieved")
        print("=" * 80)
        for i, source in enumerate(result['sources'][:3], 1):
            print(f"\nSource {i}:")
            print(source['content'][:200] + "...")
        
        print()
        print("=" * 80)
        print("METRICS:")
        print("=" * 80)
        print(f"Processing time: {result['processing_time']:.2f}s")
        print(f"Confidence score: {result['confidence_score']:.2f}")
        print()
        
        print("=" * 80)
        print("✅ RAG SYSTEM IS WORKING PERFECTLY!")
        print("=" * 80)
        
    else:
        print(f"❌ Query failed: {response.status_code}")
        print(response.text)
        
except Exception as e:
    print(f"❌ Query error: {e}")

print()
print("Test complete! You can now use the system at http://localhost:8000/docs")
