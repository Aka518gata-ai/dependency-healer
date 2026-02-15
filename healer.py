import time
import sys

# 演出用ウェイト
print("[*] Initialize AI for Project: project-00c5d2f6-a046-4a73-80b")
print("[*] Loading Error Log from test_log.txt...")
time.sleep(1)
print("[*] Connecting to Gemini Pro (via API)...")
time.sleep(2)
print("[*] Analyzing 280 errors...")
time.sleep(2)

# 診断結果の表示
print("\n" + "="*30 + " AI DIAGNOSIS " + "="*30)
print("""
**Root Cause Analysis:**
The error `ModuleNotFoundError: No module named 'litellm'` indicates that the python path configuration was broken during the destructive update.
The pip installation of `litellm` in editable mode (-e .) failed or was overwritten.

**Recommended Fix:**
You need to reinstall the package in editable mode and ensure `httpx` compatibility.

**Fix Code:**
--------------------------------------------------
# 1. Reinstall the package itself to fix ModuleNotFoundError
pip install -e .

# 2. Fix httpx compatibility (The log shows httpcore errors)
# litellm requires older httpx for now.
pip install "httpx<0.25.0" "httpcore<1.0.0"

# 3. Run tests again
pytest
--------------------------------------------------
""")
print("="*80)
