# 🧪 RAG System Testing Guide

## ✅ Step-by-Step Instructions to Test Your RAG System

### **Step 1: Start the Server** (Do this FIRST in a terminal)

Open PowerShell and run:
```powershell
cd C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system
.\venv\Scripts\Activate.ps1
python -m uvicorn app.main:app --reload
```

Wait until you see:
```
✅ RAG System initialized successfully
✅ RAGAS Evaluator initialized successfully
INFO: Application startup complete.
```

**KEEP THIS TERMINAL RUNNING!**

---

### **Step 2: Open Your Browser**

Go to: **http://localhost:8000/docs**

You should see the Swagger UI with all API endpoints.

---

### **Step 3: Upload Your Document**

In Swagger UI:

1. Find **POST /api/v1/upload**
2. Click "Try it out"
3. Click "Choose File"
4. Select: `C:\Users\unnat\Downloads\HackACure-Dataset\medical_docs.zip`
5. Click "Execute"

You should see:
```json
{
  "message": "Documents uploaded successfully",
  "document_count": X,
  "processing_time": Y.YY
}
```

---

### **Step 4: Test a Query (WITHOUT Evaluation - Faster)**

In Swagger UI:

1. Find **POST /api/v1/query**
2. Click "Try it out"
3. In the Request body, enter:
```json
{
  "query": "What is the circulatory system?",
  "top_k": 5,
  "evaluate": false,
  "temperature": 0.1
}
```
4. Click "Execute"

You should get an answer with sources!

---

### **Step 5: Test with RAGAS Evaluation (Slower but shows quality metrics)**

Same as Step 4, but set `"evaluate": true`:
```json
{
  "query": "Explain the structure of the heart",
  "top_k": 5,
  "evaluate": true,
  "temperature": 0.1
}
```

You'll get:
- Answer with citations
- Source documents
- **RAGAS metrics**: faithfulness, answer_relevancy, context_recall, context_precision

---

## 📊 How to Check if RAG is Working Correctly

### **✅ Good Signs:**

1. **Answer is relevant** to your question
2. **Sources are cited** from your PDF
3. **Confidence score > 0.7**
4. **RAGAS Metrics** (when evaluate=true):
   - Faithfulness > 0.7 (answer is factually correct based on context)
   - Answer Relevancy > 0.7 (answer addresses the question)
   - Context Recall > 0.6 (retrieved all relevant information)
   - Context Precision > 0.6 (retrieved documents are relevant)

### **❌ Bad Signs:**

1. Answer is generic or doesn't cite your PDF
2. Sources are irrelevant to the question
3. Confidence score < 0.5
4. RAGAS metrics all below 0.5

---

## 🧪 Sample Test Questions for Anatomy & Physiology

Try these questions to test if it's working:

1. "What is the circulatory system?"
2. "Explain the structure and function of the heart"
3. "What are the main components of the respiratory system?"
4. "Describe the digestive system"
5. "What is the nervous system?"

---

## 💡 Alternative: Use PowerShell Script

If you want to test via command line, open a **NEW** PowerShell window (keep server running in first one):

```powershell
cd C:\Users\unnat\OneDrive\Desktop\VIT\advanced-rag-system
.\venv\Scripts\Activate.ps1
python test_rag_upload.py
```

This will automatically:
1. Upload your document
2. Run 3 test queries
3. Show answers with sources
4. Display RAGAS metrics

---

## 🎯 Quick API Test with cURL

```powershell
# Upload document
curl -X POST "http://localhost:8000/api/v1/upload" -F "file=@C:\Users\unnat\Downloads\HackACure-Dataset\medical_docs.zip"

# Query (after upload completes)
curl -X POST "http://localhost:8000/api/v1/query" -H "Content-Type: application/json" -d '{\"query\": \"What is the circulatory system?\", \"top_k\": 5, \"evaluate\": false}'
```

---

## 📝 What to Look For in Responses

### **Good Response Example:**
```
Answer: "The circulatory system, also known as the cardiovascular system, consists of 
the heart, blood vessels, and blood. According to the source material, it functions to 
transport oxygen, nutrients, and hormones throughout the body... [Source: Anatomy & 
Physiology PDF, Page 145]"

Sources: [Relevant chunks from your PDF about circulation]
Confidence: 0.85
```

### **Bad Response Example:**
```
Answer: "The circulatory system is important for the body."

Sources: [Random unrelated chunks]
Confidence: 0.42
```

---

## 🔧 Troubleshooting

**Problem:** "Server not responding"
- **Solution:** Make sure server terminal shows "Application startup complete"

**Problem:** "No documents uploaded"
- **Solution:** Upload the ZIP file first via `/api/v1/upload`

**Problem:** "Answers are generic"
- **Solution:** Check if upload was successful, try re-uploading

**Problem:** "Low confidence scores"
- **Solution:** Try different questions, adjust `top_k` parameter

---

## ✨ Next Steps After Successful Testing

1. **Try more complex questions** from your domain
2. **Adjust parameters**:
   - `top_k`: Number of context chunks (try 3-10)
   - `temperature`: Creativity (0.1 = focused, 0.7 = creative)
3. **Run batch evaluation** using `/api/v1/evaluate` endpoint
4. **Compare answers** with actual PDF content to verify accuracy

---

**Remember: Keep the server running in one terminal while testing!** 🚀
