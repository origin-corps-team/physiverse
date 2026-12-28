param()

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$temp = Join-Path ([IO.Path]::GetTempPath()) ("physiverse-smoke-" + [guid]::NewGuid().ToString("N"))

try {
    $both = Join-Path $temp "both"
    $existingAgents = Join-Path $both ".claude/agents"
    New-Item -ItemType Directory -Path $existingAgents -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $existingAgents "user-agent.md") -Value "pre-existing-user-agent"
    & (Join-Path $repoRoot "install.ps1") -Target Both -Destination $both
    $required = @(
        ".agents/skills/physiverse/SKILL.md",
        ".agents/skills/gauntlet/SKILL.md",
        ".agents/skills/loop/SKILL.md",
        ".claude/skills/physiverse/SKILL.md",
        ".claude/skills/gauntlet/SKILL.md",
        ".claude/skills/loop/SKILL.md",
        ".claude/agents/physiverse-ground.md",
        ".claude/agents/physiverse-sky.md",
        "AGENTS.md",
        "CLAUDE.md"
    )
    foreach ($relative in $required) {
        $path = Join-Path $both $relative
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "Missing expected install file: $path"
        }
    }

    $customAgent = Join-Path $both ".claude/agents/user-agent.md"
    Set-Content -LiteralPath $customAgent -Value "user-owned"
    & (Join-Path $repoRoot "install.ps1") -Target Both -Destination $both
    if ((Get-Content -LiteralPath $customAgent -Raw).Trim() -ne "user-owned") {
        throw "Installer modified user-owned content on a non-force install."
    }

    $codex = Join-Path $temp "codex"
    & (Join-Path $repoRoot "install.ps1") -Target Codex -Destination $codex
    if (-not (Test-Path (Join-Path $codex ".agents/skills/physiverse/SKILL.md"))) {
        throw "Codex target did not receive the skill."
    }
    if (-not (Test-Path (Join-Path $codex ".agents/skills/loop/SKILL.md"))) {
        throw "Codex target did not receive the loop skill."
    }
    if (Test-Path (Join-Path $codex ".claude/skills")) {
        throw "Codex-only target unexpectedly installed Claude skills."
    }

    $claude = Join-Path $temp "claude"
    & (Join-Path $repoRoot "install.ps1") -Target Claude -Destination $claude
    if (-not (Test-Path (Join-Path $claude ".claude/agents/physiverse-sky.md"))) {
        throw "Claude target did not receive specialist agents."
    }
    if (-not (Test-Path (Join-Path $claude ".claude/skills/gauntlet/SKILL.md"))) {
        throw "Claude target did not receive the gauntlet skill."
    }
    if (Test-Path (Join-Path $claude ".agents/skills")) {
        throw "Claude-only target unexpectedly installed Codex skills."
    }

    $dry = Join-Path $temp "dry-run"
    & (Join-Path $repoRoot "install.ps1") -Target Both -Destination $dry -DryRun
    if (Test-Path -LiteralPath $dry) {
        throw "Dry run created the destination unexpectedly."
    }

    Write-Host "PASS: PowerShell installer smoke tests"
}
finally {
    if (Test-Path -LiteralPath $temp) {
        Remove-Item -LiteralPath $temp -Recurse -Force
    }
}
