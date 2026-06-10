FROM python:3.12-slim

WORKDIR /app

# Copy entire project
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r backend/requirements.txt

# Create persistent data directory (Railway volume mounts here via SDL_DATA_PATH=/data/sdl_data.json)
RUN mkdir -p /data

# Run from /app so imports work (from backend.orchestrator resolves correctly)
# Use PORT env var if set, otherwise default to 8000
CMD python3 -m uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-8000} --log-level debug
