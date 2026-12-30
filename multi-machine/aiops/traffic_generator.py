import json
import random
import yaml
from pathlib import Path

random.seed(42)
faults = yaml.safe_load(Path("host_vars/web2.yml").read_text())["fault_rate"]

Path("aiops/results").mkdir(exist_ok=True)

for node, rate in [("web1", 2), ("web2", faults)]:
    with open(f"aiops/results/{node}.log", "w") as f:
        for i in range(200):
            failed = random.random() < rate / 100
            record = {
                "node": node,
                "request": i + 1,
                "status": 500 if failed else 200,
                "latency_ms": random.randint(800, 1500) if failed else random.randint(20, 150)
            }
            f.write(json.dumps(record) + "\n")
    print(f"Generated 200 requests for {node}; fault rate={rate}%")
