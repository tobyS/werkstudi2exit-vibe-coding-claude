#!/bin/bash
# Wichtel-App starten
# Öffnet die Anwendung im Browser

PORT=8080

echo "Starte Wichtel-App auf http://localhost:$PORT"
echo "Drücke Strg+C zum Beenden"
echo ""

# Try Python 3 first, then Python 2
if command -v python3 &> /dev/null; then
    python3 -m http.server $PORT &
elif command -v python &> /dev/null; then
    python -m SimpleHTTPServer $PORT &
else
    echo "Python nicht gefunden. Bitte öffne index.html direkt im Browser."
    exit 1
fi

SERVER_PID=$!

# Wait a moment for server to start
sleep 1

# Open browser
if [[ "$OSTYPE" == "darwin"* ]]; then
    open "http://localhost:$PORT"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    xdg-open "http://localhost:$PORT" 2>/dev/null || echo "Öffne http://localhost:$PORT im Browser"
fi

# Wait for Ctrl+C
wait $SERVER_PID
