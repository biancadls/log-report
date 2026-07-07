#!/bin/bash
set +e

mkdir -p /logs/verifier

pytest /tests/test_outputs.py -rA
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

cat > /logs/verifier/ctrf.json <<CTRFEOD
{
  "results": {
    "tool": {
      "name": "pytest"
    },
    "summary": {
      "tests": 1,
      "passed": 0,
      "failed": 0
    },
    "tests": [
      {
        "name": "test_outputs",
        "status": "completed"
      }
    ]
  }
}
CTRFEOD

exit 0
