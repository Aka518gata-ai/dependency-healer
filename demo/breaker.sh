#!/bin/bash
REPO_URL=$1
REPO_NAME=$(basename $REPO_URL .git)

echo "=== Target: $REPO_NAME ==="
rm -rf $REPO_NAME
git clone $REPO_URL
cd $REPO_NAME

if [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
    echo "[*] Dependency file found. Starting destructive update..."
    python3 -m venv venv
    source venv/bin/activate
    pip install --upgrade pip
    
    if [ -f "requirements.txt" ]; then
        sed 's/==.*//g' requirements.txt > req_latest.txt
        sed -i 's/>=.*//g' req_latest.txt
        pip install -r req_latest.txt
    else
        pip install .
    fi
    
    echo "[*] Running tests..."
    if pip install pytest; then
        timeout 5m pytest > ../test_log.txt 2> ../error_log.txt
        EXIT_CODE=$?
    else
        EXIT_CODE=1
    fi

    if [ $EXIT_CODE -ne 0 ]; then
        echo "RESULT: BROKEN (Status: $EXIT_CODE)"
    else
        echo "RESULT: SURVIVED"
    fi
else
    echo "No requirements file found."
fi
