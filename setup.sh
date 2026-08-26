#!/bin/bash

set -e

echo "=========================================="
echo "      Gitea Local Project Setup"
echo "=========================================="

echo ""
echo "[INFO] Starting setup..."
echo ""
echo "[INFO] Checking required tools..."

check_command() {
    if command -v "$1" >/dev/null 2>&1; then
        echo "[OK] $1 is installed."
    else
        echo "[ERROR] $1 is not installed."
        exit 1
    fi
}

check_command git
check_command go
check_command make

echo ""
echo "[INFO] Checking dependency versions..."

echo "[VERSION] Git: $(git --version)"
echo "[VERSION] Go: $(go version)"
echo "[VERSION] Make: $(make --version | head -n 1)"

echo ""
echo "[INFO] Checking project directory..."

if [ ! -f "go.mod" ] || [ ! -f "Makefile" ]; then
    echo "[ERROR] This is not the Gitea project directory."
    echo "[ERROR] Please run this script from the Gitea project root."
    exit 1
fi

echo "[OK] Correct Gitea project directory detected."

echo ""
echo "[INFO] Building Gitea from source..."

if make build; then
    echo "[OK] Gitea build completed successfully."
else
    echo "[ERROR] Gitea build failed."
    exit 1
fi

echo ""
echo "[INFO] Verifying Gitea binary..."

if [ -f "gitea.exe" ]; then
    echo "[OK] Gitea binary created successfully."
else
    echo "[ERROR] Gitea binary was not created."
    exit 1
fi

echo ""
echo "[INFO] Checking whether port 3000 is already in use..."

if netstat -ano | grep -q ":3000"; then
    echo "[ERROR] Port 3000 is already in use."
    echo "[ERROR] Please stop the application using port 3000 and try again."
    exit 1
else
    echo "[OK] Port 3000 is available."
fi

echo ""
echo "[INFO] Starting Gitea web server..."

./gitea.exe web &
GITEA_PID=$!

sleep 5

if kill -0 "$GITEA_PID" 2>/dev/null; then
    echo "[OK] Gitea web server started successfully."
else
    echo "[ERROR] Gitea web server failed to start."
    exit 1
fi

echo ""
echo "=========================================="
echo "[SUCCESS] Gitea is running!"
echo "[URL] http://localhost:3000"
echo "=========================================="