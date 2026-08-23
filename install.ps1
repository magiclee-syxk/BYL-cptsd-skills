#!/usr/bin/env pwsh
<#
.SYNOPSIS
  One-click deploy BYL-cptsd-toolkit to AI agent skill directories.

.DESCRIPTION
  Detects installed AI agents (Codex / WorkBuddy / Claude Code / generic
  ~/.agents) and copies the BYL-cptsd-toolkit folder into their skills
  directory. Works on Windows PowerShell 5.1+ and PowerShell 7+.

.PARAMETER Agent
  Force a single target: codex | workbuddy | claude | agents | custom

.PARAMETER Dir
  Custom target skills directory (used together with -Agent custom).

.PARAMETER Force
  Overwrite an existing BYL-cptsd-toolkit install.

.PARAMETER Uninstall
  Remove BYL-cptsd-toolkit from the target(s).

.PARAMETER List
  Show detected agent skills directories and exit.

.EXAMPLE
  ./install.ps1
  ./install.ps1 -Agent codex
  ./install.ps1 -Agent custom -Dir C:\my-skills
  ./install.ps1 -Force
  ./install.ps1 -Uninstall
  ./install.ps1 -List
#>
[CmdletBinding()]
param(
    [ValidateSet("codex", "workbuddy", "claude", "agents", "custom")]
    [string]$Agent,
    [string]$Dir,
    [switch]$Force,
    [switch]$Uninstall,
    [switch]$List
)

$ErrorActionPreference = "Stop"

$SkillName = "BYL-cptsd-toolkit"
$Source = Join-Path $PSScriptRoot $SkillName

if (-not (Test-Path -LiteralPath (Join-Path $Source "SKILL.md"))) {
    Write-Error "Source skill not found next to this script: $Source"
    exit 1
}

function Get-Targets {
    $codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
    [ordered]@{
        codex     = Join-Path $codexHome "skills"
        workbuddy = Join-Path $HOME ".workbuddy" "skills"
        claude    = Join-Path $HOME ".claude" "skills"
        agents    = Join-Path $HOME ".agents" "skills"
    }
}

function Select-Targets {
    param($All)
    if ($Agent) {
        if ($Agent -eq "custom") {
            if (-not $Dir) {
                Write-Error "Use -Dir <path> together with -Agent custom."
                exit 1
            }
            return [ordered]@{ custom = $Dir }
        }
        return [ordered]@{ $Agent = $All[$Agent] }
    }
    $detected = [ordered]@{}
    foreach ($k in $All.Keys) {
        if (Test-Path -LiteralPath $All[$k]) { $detected[$k] = $All[$k] }
    }
    return $detected
}

$AllTargets = Get-Targets

if ($List) {
    Write-Host "Detected agent skills directories:" -ForegroundColor Cyan
    foreach ($k in $AllTargets.Keys) {
        $p = $AllTargets[$k]
        $state = if (Test-Path -LiteralPath $p) { "present" } else { "missing" }
        Write-Host ("  {0,-10} {1}  [{2}]" -f $k, $p, $state)
    }
    if (-not $Dir -and -not $Agent) {
        Write-Host "Hint: use -Agent custom -Dir <path> to deploy to a custom directory."
    }
    exit 0
}

$Targets = Select-Targets -All $AllTargets
if ($Targets.Count -eq 0) {
    Write-Host "No agent skills directory detected." -ForegroundColor Yellow
    Write-Host "Install an agent first, or use: ./install.ps1 -Agent custom -Dir <path>"
    exit 1
}

foreach ($k in $Targets.Keys) {
    $dest = Join-Path $Targets[$k] $SkillName
    if ($Uninstall) {
        if (Test-Path -LiteralPath $dest) {
            Remove-Item -LiteralPath $dest -Recurse -Force
            Write-Host "[$k] removed: $dest" -ForegroundColor Green
        }
        else {
            Write-Host "[$k] not installed, skip." -ForegroundColor DarkGray
        }
        continue
    }

    New-Item -ItemType Directory -Path $Targets[$k] -Force | Out-Null
    if (Test-Path -LiteralPath $dest) {
        if ($Force) {
            Remove-Item -LiteralPath $dest -Recurse -Force
            Write-Host "[$k] existing install overwritten." -ForegroundColor Yellow
        }
        else {
            Write-Host "[$k] already installed, use -Force to overwrite: $dest" -ForegroundColor DarkGray
            continue
        }
    }

    Copy-Item -LiteralPath $Source -Destination $dest -Recurse
    if (Test-Path -LiteralPath (Join-Path $dest "SKILL.md")) {
        Write-Host "[$k] installed -> $dest" -ForegroundColor Green
    }
    else {
        Write-Error "[$k] install verification failed: $dest"
        exit 1
    }
}

Write-Host ""
Write-Host "Done. BYL-cptsd-toolkit is now available to your AI agent." -ForegroundColor Cyan
