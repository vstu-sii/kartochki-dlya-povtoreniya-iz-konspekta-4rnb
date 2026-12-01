# PowerShell, from a fresh clone. Python 3.13 is the peer CI reference version.
git clone https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e.git peer
Set-Location peer
git checkout --detach lab6-quality-demo-2026-11-26-r1
py -3.11 -m venv .venv
if ($LASTEXITCODE -ne 0) { throw "Python 3.11 venv creation failed" }
.\.venv\Scripts\python --version
.\.venv\Scripts\python -m pip install -r tests/evals/requirements.lock
git clone --no-checkout https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e.git .lab6-runtime
git -C .lab6-runtime checkout --detach 8f6d9bc0b9ec13ddf6ce6f147ab177258564a51c
.\.venv\Scripts\python tests/evals/lab6.py --require-tag lab6-quality-demo-2026-11-26-r1 --output ..\review-technical
.\.venv\Scripts\python tests/evals/lab6.py --require-tag lab6-quality-demo-2026-11-26-r1 --require-targets --output ..\review-strict
# The strict run is expected to exit 1 with the current 32/38 mode result.
