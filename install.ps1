param(
    [ValidateSet("Both", "Claude", "Codex")]
    [string]$Target = "Both",

    [string]$Destination = (Get-Location).Path,

    [switch]$Force,

    [switch]$DryRun,

    [string]$Ref = $env:PHYSIVERSE_REF
)

$ErrorActionPreference = "Stop"
$Repository = "https://github.com/origin-corps-team/physiverse"

if ([string]::IsNullOrWhiteSpace($Ref)) {
    $Ref = "main"
}

$sourceRoot = $null
$tempRoot = $null

try {
    if (-not [string]::IsNullOrWhiteSpace($PSScriptRoot)) {
        $candidate = $PSScriptRoot
        if (Test-Path (Join-Path $candidate "skills/physiverse/SKILL.md")) {
            $sourceRoot = $candidate
        }
    }

    if (-not $sourceRoot) {
        $tempRoot = Join-Path ([IO.Path]::GetTempPath()) ("physiverse-installer-" + [guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
        $archive = Join-Path $tempRoot "physiverse.zip"
        $archiveUrl = "$Repository/archive/refs/heads/$Ref.zip"
        Write-Host "Fetching Physiverse ($Ref) from GitHub..."
        Invoke-WebRequest -Uri $archiveUrl -OutFile $archive
        Expand-Archive -LiteralPath $archive -DestinationPath $tempRoot -Force
        $extracted = Get-ChildItem -LiteralPath $tempRoot -Directory | Select-Object -First 1
        if (-not $extracted) {
            throw "Could not locate the extracted Physiverse repository."
        }
        $sourceRoot = $extracted.FullName
    }

    $destinationRoot = [IO.Path]::GetFullPath($Destination)
    if (-not $DryRun) {
        New-Item -ItemType Directory -Path $destinationRoot -Force | Out-Null
    }

    function Get-BackupPath([string]$Path) {
        return "$($Path).physiverse-backup-$(Get-Date -Format 'yyyyMMddTHHmmss')"
    }

    function Install-Directory([string]$Source, [string]$TargetPath) {
        if (Test-Path -LiteralPath $TargetPath) {
            $sourceFull = [IO.Path]::GetFullPath($Source).TrimEnd([IO.Path]::DirectorySeparatorChar)
            $targetFull = [IO.Path]::GetFullPath($TargetPath).TrimEnd([IO.Path]::DirectorySeparatorChar)
            if ($sourceFull -ieq $targetFull) {
                Write-Host "Already present in source repository: $TargetPath"
                return
            }
            if (-not $Force) {
                Write-Host "Preserving existing path (use -Force to replace): $TargetPath"
                return
            }
            $backup = Get-BackupPath $TargetPath
            if ($DryRun) {
                Write-Host "DRY RUN: back up $TargetPath to $backup, then install $Source"
                return
            }
            Move-Item -LiteralPath $TargetPath -Destination $backup
            Write-Host "Backed up existing path: $backup"
        }

        if ($DryRun) {
            Write-Host "DRY RUN: install $Source -> $TargetPath"
            return
        }
        $parentPath = Split-Path -Parent $TargetPath
        New-Item -ItemType Directory -Path $parentPath -Force | Out-Null
        Copy-Item -LiteralPath $Source -Destination $TargetPath -Recurse
        Write-Host "Installed: $TargetPath"
    }

    function Install-File([string]$Source, [string]$TargetPath) {
        if (Test-Path -LiteralPath $TargetPath -PathType Leaf) {
            $sourceFull = [IO.Path]::GetFullPath($Source)
            $targetFull = [IO.Path]::GetFullPath($TargetPath)
            if ($sourceFull -ieq $targetFull -or ((Get-FileHash -LiteralPath $Source).Hash -eq (Get-FileHash -LiteralPath $TargetPath).Hash)) {
                Write-Host "Already present: $TargetPath"
                return
            }
            if (-not $Force) {
                Write-Host "Preserving existing file (use -Force to replace): $TargetPath"
                return
            }
            $backup = Get-BackupPath $TargetPath
            if ($DryRun) {
                Write-Host "DRY RUN: back up $TargetPath to $backup, then install $Source"
                return
            }
            Move-Item -LiteralPath $TargetPath -Destination $backup
            Write-Host "Backed up existing file: $backup"
        }
        elseif (Test-Path -LiteralPath $TargetPath) {
            if (-not $Force) {
                Write-Host "Preserving existing path (use -Force to replace): $TargetPath"
                return
            }
            $backup = Get-BackupPath $TargetPath
            if ($DryRun) {
                Write-Host "DRY RUN: back up $TargetPath to $backup, then install $Source"
                return
            }
            Move-Item -LiteralPath $TargetPath -Destination $backup
            Write-Host "Backed up existing path: $backup"
        }

        if ($DryRun) {
            Write-Host "DRY RUN: install $Source -> $TargetPath"
            return
        }
        $parentPath = Split-Path -Parent $TargetPath
        New-Item -ItemType Directory -Path $parentPath -Force | Out-Null
        Copy-Item -LiteralPath $Source -Destination $TargetPath
        Write-Host "Installed: $TargetPath"
    }

    if ($Target -eq "Both" -or $Target -eq "Codex") {
        Install-Directory (Join-Path $sourceRoot "skills/physiverse") (Join-Path $destinationRoot ".agents/skills/physiverse")
        Install-Directory (Join-Path $sourceRoot "skills/gauntlet") (Join-Path $destinationRoot ".agents/skills/gauntlet")
        Install-Directory (Join-Path $sourceRoot "skills/loop") (Join-Path $destinationRoot ".agents/skills/loop")
    }

    if ($Target -eq "Both" -or $Target -eq "Claude") {
        Install-Directory (Join-Path $sourceRoot "skills/physiverse") (Join-Path $destinationRoot ".claude/skills/physiverse")
        Install-Directory (Join-Path $sourceRoot "skills/gauntlet") (Join-Path $destinationRoot ".claude/skills/gauntlet")
        Install-Directory (Join-Path $sourceRoot "skills/loop") (Join-Path $destinationRoot ".claude/skills/loop")
        $agentSource = Join-Path $sourceRoot ".claude/agents"
        $agentDestination = Join-Path $destinationRoot ".claude/agents"
        Get-ChildItem -LiteralPath $agentSource -Filter "physiverse-*.md" -File | ForEach-Object {
            Install-File $_.FullName (Join-Path $agentDestination $_.Name)
        }
    }

    Install-File (Join-Path $sourceRoot "AGENTS.md") (Join-Path $destinationRoot "AGENTS.md")
    Install-File (Join-Path $sourceRoot "CLAUDE.md") (Join-Path $destinationRoot "CLAUDE.md")

    if ($DryRun) {
        Write-Host "Dry run complete."
    }
    else {
        Write-Host "Physiverse installation complete."
        Write-Host "Reload the target project/harness and invoke the physiverse, gauntlet or loop skill."
    }
}
finally {
    if ($tempRoot -and (Test-Path -LiteralPath $tempRoot)) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}
