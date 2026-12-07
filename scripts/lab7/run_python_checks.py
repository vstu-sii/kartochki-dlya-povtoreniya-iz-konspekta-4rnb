"""Offline checks with process-local Git config isolation for temporary fixtures."""
import json
import os
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parents[2]
output = root / "docs/quality/evidence/lab7/own-checks"
output.mkdir(parents=True, exist_ok=True)
# Git fixtures do not use network credentials. Temporary injected Git config
# pairs can become incomplete after unittest.patch.dict restores os.environ.
env = {key: value for key, value in os.environ.items() if not key.startswith("GIT_CONFIG_")}
env.update(MODEL_PROVIDER="deterministic", TELEGRAM_BOT_TOKEN="", PYTHONUTF8="1")
commands = {
    "unittest": ["-m", "unittest", "discover", "-s", "tests", "-p", "test_*.py"],
    "aiogram": ["-m", "pytest", "tests/aiogram", "-q", "-o", "asyncio_mode=auto", "-o", "asyncio_default_fixture_loop_scope=function"],
    "legacy-full-suite": ["tests/evals/run_full_suite.py"],
}
results = []
for name, args in commands.items():
    with (output / (name + ".log")).open("w", encoding="utf-8") as stream:
        result = subprocess.run([sys.executable, *args], cwd=root, env=env,
                                stdout=stream, stderr=subprocess.STDOUT, timeout=600)
    results.append({"suite": name, "exit_code": result.returncode})
    print(name, result.returncode, flush=True)
(output / "summary.json").write_text(json.dumps({"checks": results}, indent=2) + "\n", encoding="utf-8")
sys.exit(0 if all(row["exit_code"] == 0 for row in results) else 1)
