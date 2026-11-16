#!/usr/bin/env bash
# The campaign's closing Tier C full-input run (the amortization ledger
# clearer for rounds 1+2). Four parallel operator shards over the whole
# corpus, journaled per shard; --resume continues an interrupted shard.
# Launched at the R2-commit tree (the campaign's final combined tree).
set -a; . "$(dirname "$0")/../../../.env"; set +a
cd "$(dirname "$0")/../../.." || exit 1
OUT=docs/compiler-agent/optimizations/campaign-20261116/tier-c
mkdir -p "$OUT"
python3 - "$OUT" << 'PYEOF'
import json, subprocess, sys, os
from pathlib import Path
out = Path(sys.argv[1])
ops = []
for line in subprocess.run(
        ["python3", "tools/run_scan.py", "manifest", "--out", "/dev/stdout"],
        capture_output=True, text=True).stdout.splitlines():
    line = line.strip()
    if line.startswith("["):
        continue
    try:
        row = json.loads(line)
    except Exception:
        continue
    if isinstance(row, dict) and row.get("operator"):
        if row["operator"] not in ops:
            ops.append(row["operator"])
ops.sort()
n = len(ops)
print(f"{n} operators", flush=True)
for s in range(4):
    shard_ops = [o for i, o in enumerate(ops) if i % 4 == s]
    cmd = ["python3", "tools/run_scan.py", "run",
           "--report", str(out / f"shard{s}-report.json"),
           "--run-id", f"campaign20261116-tierc-shard{s}",
           "--journal", str(out / f"shard{s}-journal.jsonl")]
    for o in shard_ops:
        cmd += ["--operator", o]
    log = open(out / f"shard{s}.log", "w")
    subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT)
    print(f"shard{s}: {len(shard_ops)} operators launched", flush=True)
PYEOF
echo "launched; poll $OUT/shard*-journal.jsonl and $OUT/shard*-report.json"
