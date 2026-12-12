#!/bin/bash
set -e

echo "Starting MoneyPrinterTurbo API..."

python3 main.py &
API_PID=$!

echo "Starting MoneyPrinterTurbo WebUI..."

streamlit run ./webui/Main.py 
  --server.address=0.0.0.0 
  --server.port="${PORT:-10000}" 
  --server.headless=true 
  --browser.gatherUsageStats=false

kill "$API_PID" 2>/dev/null || true
