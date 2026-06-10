#!/usr/bin/env bash
# Invictus Prime — Start backend + frontend
# Run from the project root: bash run.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# ── Check for .env ────────────────────────────────────────────────────────────
if [ ! -f "backend/.env" ]; then
    echo "ERROR: backend/.env not found."
    echo "Copy backend/.env.example to backend/.env and fill in your values."
    echo ""
    echo "  cp backend/.env.example backend/.env"
    echo ""
    exit 1
fi

# ── Kill any stale processes on ports 8000 / 5173-5176 ───────────────────────
for PORT in 8000 5173 5174 5175 5176; do
    PIDS=$(lsof -ti :"$PORT" 2>/dev/null || true)
    if [ -n "$PIDS" ]; then
        echo "Killing stale process(es) on port $PORT: $PIDS"
        echo "$PIDS" | xargs kill -9 2>/dev/null || true
    fi
done

# ── Install backend dependencies (if needed) ──────────────────────────────────
if ! python3 -c "import fastapi" 2>/dev/null; then
    echo "Installing backend dependencies..."
    pip3 install -r backend/requirements.txt
fi

# ── Install frontend dependencies (if needed) ─────────────────────────────────
if [ ! -d "frontend/node_modules" ]; then
    echo "Installing frontend dependencies..."
    cd frontend && npm install && cd ..
fi

# ── Start backend ─────────────────────────────────────────────────────────────
export PYTHONPATH="$SCRIPT_DIR"
echo "Starting backend  → http://localhost:8000"
python3 -m uvicorn backend.main:app --reload --port 8000 --host 0.0.0.0 \
    >> /tmp/invictus_backend.log 2>&1 &
BACKEND_PID=$!

# Wait until backend is healthy
for i in $(seq 1 15); do
    if curl -sf http://localhost:8000/health >/dev/null 2>&1; then
        echo "Backend ready."
        break
    fi
    sleep 1
done

# ── Start frontend ────────────────────────────────────────────────────────────
echo "Starting frontend → http://localhost:5173"
cd frontend && npm run dev >> /tmp/invictus_frontend.log 2>&1 &
FRONTEND_PID=$!
cd ..

echo ""
echo "Both servers are running."
echo "  Backend:  http://localhost:8000"
echo "  Frontend: http://localhost:5173"
echo ""
echo "Logs: /tmp/invictus_backend.log  /tmp/invictus_frontend.log"
echo "Press Ctrl+C to stop both."
echo ""

# ── Trap Ctrl+C to kill both ──────────────────────────────────────────────────
trap "echo ''; echo 'Stopping...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit 0" INT TERM

wait
