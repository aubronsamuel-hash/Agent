Param(
    [string]$TemplatePath = "docs\agents\AGENT.unified.md",
    [string]$ConfigPath = "docs\agents\agents.config.json",
    [switch]$VerboseLog
)
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Write-Log($msg) {
    if ($VerboseLog) { Write-Host "[generate] $msg" }
}

if (!(Test-Path $TemplatePath)) { throw "Template not found: $TemplatePath" }
if (!(Test-Path $ConfigPath)) { throw "Config not found: $ConfigPath" }

$template = Get-Content -Raw -LiteralPath $TemplatePath
$config = Get-Content -Raw -LiteralPath $ConfigPath | ConvertFrom-Json

$defaults = $config.defaults
$agents = $config.agents

foreach ($agent in $agents) {
    $out = $template
    $map = @{
        "FILENAME" = $agent.output
        "OWNER" = $defaults.OWNER
        "DATE" = $defaults.DATE
        "STATUS" = $defaults.STATUS
        "SCOPE" = $agent.SCOPE
        "ARCHITECTURE" = $agent.ARCHITECTURE
        "CONVENTIONS" = $defaults.CONVENTIONS
        "TESTING" = $agent.TESTING
        "SECURITY" = $defaults.SECURITY
        "OBSERVABILITY" = $defaults.OBSERVABILITY
        "COMMANDS" = $agent.COMMANDS
        "NOTES" = $defaults.NOTES
    }
    foreach ($k in $map.Keys) {
        $placeholder = "@@{0}@@" -f $k
        $out = $out -replace [regex]::Escape($placeholder), [System.Text.RegularExpressions.Regex]::Escape($map[$k]) -replace "\\\\n","`n"
    }
    $destPath = Join-Path "docs\agents" $agent.output
    Write-Log ("Writing " + $destPath)
    $out | Set-Content -LiteralPath $destPath -NoNewline
}

Write-Host "OK: generation complete."
exit 0
