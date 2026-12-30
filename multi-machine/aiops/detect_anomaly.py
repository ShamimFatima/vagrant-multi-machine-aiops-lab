import json
from pathlib import Path

detected = False

for path in sorted(Path("aiops/results").glob("web*.log")):
    records = [json.loads(x) for x in path.read_text().splitlines()]
    errors = sum(r["status"] >= 500 for r in records)
    rate = errors / len(records) * 100

    print(f"{path.stem}: error rate={rate:.1f}%")

    if rate > 10:
        print(f"ANOMALY DETECTED: {path.stem}")
        detected = True
    else:
        print(f"HEALTHY: {path.stem}")

if not detected:
    print("No anomalies detected.")
