$env:OPENAI_API_KEY = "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"
$env:OPENAI_API_BASE = "https://openrouter.ai/api/v1"
$env:MODEL_NAME = "openai/gpt-3.5-turbo"

if (-not (Test-Path "venv")) {
    python -m venv venv
}
.\venv\Scripts\activate
pip install -r backend/requirements.txt
uvicorn backend.main:app --reload --port 8000
