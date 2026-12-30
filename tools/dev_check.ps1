#requires -Version 7.0
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $repoRoot

function Invoke-Step {
    param([Parameter(Mandatory)][string]$Label, [Parameter(Mandatory)][scriptblock]$Body)
    Write-Host "==> $Label"
    & $Body
    if ($LASTEXITCODE -ne 0) { throw "$Label failed with exit code $LASTEXITCODE" }
}

$nodeMajor = [int]((node -p "process.versions.node.split('.')[0]").Trim())
$prevNodeOpts = $env:NODE_OPTIONS
try {
    if ($nodeMajor -ge 25 -and ($env:NODE_OPTIONS -notmatch 'no-experimental-webstorage')) {
        # Node 25+ exposes a stub global localStorage without --localstorage-file, which breaks jsdom tests.
        $env:NODE_OPTIONS = (($env:NODE_OPTIONS, '--no-experimental-webstorage') | Where-Object { $_ }) -join ' '
    }
    Invoke-Step 'Vitest' { npm test }
} finally {
    $env:NODE_OPTIONS = $prevNodeOpts
}

Invoke-Step 'Build' { npm run build }
Invoke-Step 'Maintenance links' { python tools/check_links.py }
Invoke-Step 'Divergence registry' { python tools/check_divergence.py }
Invoke-Step 'Fork contract tests' { python -m unittest discover -s tests_fork -v }

Write-Host 'DEV CHECK PASSED' -ForegroundColor Green
