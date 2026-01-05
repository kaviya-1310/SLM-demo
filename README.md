# RAG Chat Application

## Prerequisites
To run this application, you must have the following installed on your machine:
1. **Python 3.10+**: [Download Python](https://www.python.org/downloads/)
2. **Node.js 18+**: [Download Node.js](https://nodejs.org/en/download/)

## Setup Instructions

### 1. Backend Setup
The backend handles document processing and the LLM chat logic.

1. Open a terminal in the `backend` directory.
2. Create settings file if not exists (already created as `.env`).
3. Install dependencies:
   ```powershell
   python -m venv venv
   .\venv\Scripts\activate
   pip install -r requirements.txt
   ```
4. Start the backend server:
   ```powershell
   uvicorn main:app --reload --port 8000
   ```
   The API will be available at `http://localhost:8000`.

### 2. Frontend Setup
The frontend is a Next.js application.

1. Open a terminal in the `frontend` directory.
2. Install dependencies:
   ```powershell
   npm install
   # You may need to install tailwind typography manually if it fails
   npm install -D @tailwindcss/typography
   ```
3. Start the development server:
   ```powershell
   npm run dev
   ```
4. Open your browser to `http://localhost:3000`.

## Features
- **RAG Pipeline**: Loads documents from `backend/data`, splits them, embeds them using HuggingFace local embeddings, and retrieves relevant context.
- **LangGraph**: Orchestrates the flow between retrieval and generation.
- **Modern UI**: Dark mode, streaming-like experience (simulated via full response for now), and markdown support.

## Configuration
- Edit `backend/.env` to change your API Key or Model.
- Add `.txt` files to `backend/data` to add to the knowledge base.
