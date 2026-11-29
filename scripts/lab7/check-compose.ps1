param([string]$EvidenceDirectory = "artifacts/lab7-compose")
$ErrorActionPreference = "Stop"
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw "Docker CLI is unavailable. Compose verification has not run."
}
New-Item -ItemType Directory -Force -Path $EvidenceDirectory | Out-Null
$env:MODEL_PROVIDER = "deterministic"
$env:TELEGRAM_BOT_TOKEN = ""
$env:GEMINI_API_KEY = ""
$env:COMPOSE_PROJECT_NAME = "lab7_archive_check"
try {
    docker compose -f compose.yml config --quiet
    if ($LASTEXITCODE -ne 0) { throw "Compose configuration failed" }
    docker compose -f compose.yml up --build -d --wait --wait-timeout 240 2>&1 |
        Tee-Object -FilePath (Join-Path $EvidenceDirectory "compose-up.log")
    if ($LASTEXITCODE -ne 0) { throw "Compose startup failed" }
    $health = Invoke-RestMethod "http://localhost:8080/api/health" -TimeoutSec 20
    if ($health.status -ne "ok") { throw "Backend health is not ok" }
    $ui = Invoke-WebRequest "http://localhost:8080/" -UseBasicParsing -TimeoutSec 20
    if ($ui.StatusCode -ne 200) { throw "UI smoke failed" }
    $health | ConvertTo-Json -Depth 6 | Set-Content (Join-Path $EvidenceDirectory "health.json")
    docker compose ps --format json | Set-Content (Join-Path $EvidenceDirectory "services.json")
} finally {
    docker compose logs --no-color 2>&1 | Set-Content (Join-Path $EvidenceDirectory "services.log")
    docker compose down
}
