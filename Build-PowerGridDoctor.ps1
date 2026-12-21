param(
    [ValidateSet("debug", "releasedbg", "release")]
    [string]$Mode = "releasedbg"
)

$ErrorActionPreference = "Stop"
$Author = "kcissicknasty"

if (-not (Get-Command xmake -ErrorAction SilentlyContinue)) {
    throw "xmake was not found on PATH."
}

Push-Location $PSScriptRoot
try {
    Write-Host "[$Author] Configuring PowerGridDoctor ($Mode)"
    xmake f -m $Mode -y
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }

    Write-Host "[$Author] Building PowerGridDoctor ($Mode)"
    xmake build
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
} finally {
    Pop-Location
}
