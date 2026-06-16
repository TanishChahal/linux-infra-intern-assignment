#!/bin/bash
FAILED=0
echo "--- Validation Checks ---"
if systemctl is-active --quiet infra-demo; then
    echo "[PASS] Service running."
else
    echo "[FAIL] Service down."; FAILED=$((FAILED + 1))
fi

if curl -s -o /dev/null -w "%{http_code}" http://localhost:80 | grep -q "200"; then
    echo "[PASS] HTTP endpoint working."
else
    echo "[FAIL] HTTP endpoint failed."; FAILED=$((FAILED + 1))
fi

if sudo ufw status | grep -q "Status: active"; then
    echo "[PASS] Firewall active."
else
    echo "[FAIL] Firewall inactive."; FAILED=$((FAILED + 1))
fi

if [ "$FAILED" -eq 0 ]; then
    echo "STATUS: ALL PASSED"
    exit 0
else
    echo "STATUS: FAILED"
    exit 1
fi
