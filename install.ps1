# AI Chief of Staff - Bootstrap Installer (Windows)
# Sets up ~/.claude/ directory structure and copies template files.
# Personalization happens inside Claude Code via /onboard.
#
# Usage:
#   .\install.ps1           # Skip existing files
#   .\install.ps1 -Force    # Overwrite all template files

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"

function Write-Header {
    Write-Host ""
    Write-Host "========================================================"  -ForegroundColor White
    Write-Host "   AI Chief of Staff - Bootstrap Installer"               -ForegroundColor White
    Write-Host "========================================================"  -ForegroundColor White
    Write-Host ""
    if ($Force) {
        Write-Host "-Force mode: existing template files will be overwritten." -ForegroundColor Yellow
        Write-Host ""
    }
}

function Check-ClaudeCLI {
    if (-not (Get-Command "claude" -ErrorAction SilentlyContinue)) {
        Write-Host "Warning: Claude Code CLI not found." -ForegroundColor Yellow
        Write-Host "Install it from: https://docs.anthropic.com/en/docs/claude-code"
        Write-Host ""
        $continue = Read-Host "Continue setup anyway? (y/N)"
        if ($continue -notmatch "^[Yy]$") {
            exit 1
        }
    }
}

function Prepare-Directories {
    Write-Host "Creating directories..."
    $dirs = @(
        $ClaudeDir,
        "$ClaudeDir\contacts",
        "$ClaudeDir\commands",
        "$ClaudeDir\objectives",
        "$ClaudeDir\task-outputs",
        "$ClaudeDir\logs"
    )
    foreach ($dir in $dirs) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    Write-Host "  Done" -ForegroundColor Green
    Write-Host ""
}

function Copy-TemplateFile {
    param($Src, $Dest)
    if ($Force -or -not (Test-Path $Dest)) {
        Copy-Item -Path $Src -Destination $Dest -Force
        Write-Host "  Created: $Dest"
    } else {
        Write-Host "  Skipped (already exists): $Dest" -ForegroundColor Yellow
    }
}

function Install-Templates {
    Write-Host "Installing template files..."

    Copy-TemplateFile "$ScriptDir\CLAUDE.md"      "$ClaudeDir\CLAUDE.md"
    Copy-TemplateFile "$ScriptDir\my-tasks.yaml"  "$ClaudeDir\my-tasks.yaml"
    Copy-TemplateFile "$ScriptDir\schedules.yaml" "$ClaudeDir\schedules.yaml"

    $exampleContact = "$ScriptDir\contacts\example-contact.md"
    if (Test-Path $exampleContact) {
        Copy-TemplateFile $exampleContact "$ClaudeDir\contacts\example-contact.md"
    }

    Get-ChildItem "$ScriptDir\commands\*.md" | ForEach-Object {
        Copy-TemplateFile $_.FullName "$ClaudeDir\commands\$($_.Name)"
    }

    Write-Host ""
}

function Print-Summary {
    Write-Host "========================================================"  -ForegroundColor White
    Write-Host "Bootstrap Complete"                                         -ForegroundColor Green
    Write-Host "========================================================"  -ForegroundColor White
    Write-Host ""
    Write-Host "Template files installed to: $ClaudeDir\"
    Write-Host ""
    Write-Host "Next: personalize your setup inside Claude Code"           -ForegroundColor White
    Write-Host ""
    Write-Host "  1) Open Claude Code:"
    Write-Host "       claude"
    Write-Host ""
    Write-Host "  2) Run the onboarding wizard:"
    Write-Host "       /onboard"
    Write-Host ""
    Write-Host "     Claude will ask questions conversationally."
    Write-Host "     You can skip anything, go back, and revise."
    Write-Host "     It takes about 5 minutes."
    Write-Host ""
    Write-Host "Tip: Re-run with -Force to refresh template files later:" -ForegroundColor Yellow
    Write-Host "     .\install.ps1 -Force"
    Write-Host ""
}

Write-Header
Check-ClaudeCLI
Prepare-Directories
Install-Templates
Print-Summary
