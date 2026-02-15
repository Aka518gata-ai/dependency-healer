#!/bin/bash

# パスを通す
export PATH=$PATH:~/.local/bin

echo "🏭 === DEPENDENCY HEALER FACTORY V2 ==="

# 0. 準備: 自動テスト生成 (Inspector)
echo "🕵️ Phase 0: Inspecting project structure..."
cd .. 
python3 inspector.py
mv auto_test.py demo/ 
cd demo 

# 1. 破壊工程 (Breaker)
echo "🔨 Phase 1: Breaking the environment..."
./breaker.sh > /dev/null 2>&1
echo "   -> Destruction complete."

# 2. 診断・手術工程 (Doctor / Healer)
echo "🚑 Phase 2: AI Healer is analyzing..."
python3 ../healer.py > diagnosis.txt
echo "   -> Healer finished. (See diagnosis.txt)"

# 3. 処方箋の適用（シミュレーション）
echo "💊 Phase 3: Applying the fix (Simulation)..."
pip install litellm "httpx<0.25.0" "httpcore<1.0.0" > /dev/null 2>&1

# 4. 最終品質検査 (QA with Auto-Generated Tests)
echo "✅ Phase 4: Running AUTO-GENERATED Tests..."
pytest auto_test.py

if [ $? -eq 0 ]; then
    echo "🎉 FACTORY SUCCESS: All detected modules are working!"
else
    echo "💀 FACTORY FAILED: Some modules are still missing."
fi

echo "🏭 === END OF LINE ==="
