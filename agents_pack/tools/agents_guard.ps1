Param(
    [switch]$Strict
)
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Tmp = Join-Path $env:TEMP ("agents_guard_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $Tmp | Out-Null

# Copy working dir to temp
robocopy . $Tmp /MIR /NFL /NDL /NJH /NJS /XF ".git" > $null

Push-Location $Tmp
try {
    pwsh -File tools\generate_agents.ps1 | Out-Null
} finally {
    Pop-Location
}

# Compare generated files only
$targets = @(
    "docs\agents\AGENT.backend.md",
    "docs\agents\AGENT.frontend.md",
    "docs\agents\AGENT.devops.md",
    "docs\agents\AGENT.docs.md",
    "docs\agents\AGENT.security.md",
    "docs\agents\AGENT.product.md",
    "docs\agents\AGENT.ops-live.md"
)

$drift = $false
foreach ($t in $targets) {
    $orig = Get-Content -Raw -LiteralPath $t
    $regen = Get-Content -Raw -LiteralPath (Join-Path $Tmp $t)
    if ($orig -ne $regen) {
        Write-Host "DRIFT: $t"
        $drift = $true
    }
}

if ($drift) {
    if ($Strict) {
        Write-Error "agents_guard: drift detected. Run tools\generate_agents.ps1 and commit."
        exit 1
    } else {
        Write-Warning "agents_guard: drift detected."
        exit 0
    }
} else {
    Write-Host "agents_guard: no drift."
    exit 0
}
