# Claude Workflow Setup Script
# For Windows PowerShell

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Claude Code Workflow Setup" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Get the directory where this script is located
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoDir = Split-Path -Parent $ScriptDir

# Step 1: Get code projects path
Write-Host "Step 1: Code Projects Location" -ForegroundColor Yellow
Write-Host "------------------------------"
Write-Host "Where do you keep your code projects?"
Write-Host "This is where git repositories live."
Write-Host ""
$DefaultProjects = Join-Path $env:USERPROFILE "projects"
$ProjectsPath = Read-Host "Enter path [$DefaultProjects]"
if ([string]::IsNullOrWhiteSpace($ProjectsPath)) {
    $ProjectsPath = $DefaultProjects
}

# Expand environment variables and ~
$ProjectsPath = $ProjectsPath -replace "^~", $env:USERPROFILE
$ProjectsPath = [Environment]::ExpandEnvironmentVariables($ProjectsPath)

# Step 2: Get cloud sync path
Write-Host ""
Write-Host "Step 2: Cloud Sync Location" -ForegroundColor Yellow
Write-Host "---------------------------"
Write-Host "Where is your cloud sync folder?"
Write-Host "This should be inside Dropbox, pCloud, Google Drive, OneDrive, etc."
Write-Host ""
Write-Host "Examples:"
Write-Host "  $env:USERPROFILE\Dropbox\Claude"
Write-Host "  $env:USERPROFILE\pCloudDrive\Claude"
Write-Host "  $env:USERPROFILE\OneDrive\Claude"
Write-Host ""
$DocsPath = Read-Host "Enter path"

if ([string]::IsNullOrWhiteSpace($DocsPath)) {
    Write-Host "Error: Cloud sync path is required" -ForegroundColor Red
    exit 1
}

# Expand environment variables and ~
$DocsPath = $DocsPath -replace "^~", $env:USERPROFILE
$DocsPath = [Environment]::ExpandEnvironmentVariables($DocsPath)

# Step 3: Create directories
Write-Host ""
Write-Host "Step 3: Creating Folder Structure" -ForegroundColor Yellow
Write-Host "----------------------------------"

# Create projects directory
if (-not (Test-Path $ProjectsPath)) {
    Write-Host "Creating $ProjectsPath..."
    New-Item -ItemType Directory -Path $ProjectsPath -Force | Out-Null
}
Write-Host "[OK] Projects folder: $ProjectsPath" -ForegroundColor Green

# Create documentation directories
Write-Host "Creating documentation structure..."
New-Item -ItemType Directory -Path "$DocsPath\SessionNotes" -Force | Out-Null
New-Item -ItemType Directory -Path "$DocsPath\claude-projects" -Force | Out-Null
Write-Host "[OK] Documentation folder: $DocsPath" -ForegroundColor Green
Write-Host "[OK] Session notes: $DocsPath\SessionNotes" -ForegroundColor Green
Write-Host "[OK] Project docs: $DocsPath\claude-projects" -ForegroundColor Green

# Step 4: Create config file
Write-Host ""
Write-Host "Step 4: Saving Configuration" -ForegroundColor Yellow
Write-Host "----------------------------"

$ConfigDir = Join-Path $env:USERPROFILE ".claude-workflow"
New-Item -ItemType Directory -Path $ConfigDir -Force | Out-Null

$Config = @{
    projects_path = $ProjectsPath
    docs_path = $DocsPath
    created = (Get-Date -Format "yyyy-MM-dd")
}
$Config | ConvertTo-Json | Out-File "$ConfigDir\config.json" -Encoding UTF8

Write-Host "[OK] Config saved: $ConfigDir\config.json" -ForegroundColor Green

# Step 5: Install commands
Write-Host ""
Write-Host "Step 5: Installing Commands" -ForegroundColor Yellow
Write-Host "---------------------------"

$ClaudeCommandsDir = Join-Path $env:USERPROFILE ".claude\commands"
New-Item -ItemType Directory -Path $ClaudeCommandsDir -Force | Out-Null

# Copy commands from repo
$HelloSource = Join-Path $RepoDir "commands\hello.md"
$ByeSource = Join-Path $RepoDir "commands\bye.md"

if (Test-Path $HelloSource) {
    Copy-Item $HelloSource $ClaudeCommandsDir -Force
    Write-Host "[OK] Installed: /hello" -ForegroundColor Green
} else {
    Write-Host "[Warning] hello.md not found in repo" -ForegroundColor Yellow
}

if (Test-Path $ByeSource) {
    Copy-Item $ByeSource $ClaudeCommandsDir -Force
    Write-Host "[OK] Installed: /bye" -ForegroundColor Green
} else {
    Write-Host "[Warning] bye.md not found in repo" -ForegroundColor Yellow
}

# Install development standards
$StandardsSource = Join-Path $RepoDir "templates\DEVELOPMENT-STANDARDS.md"
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"

if (Test-Path $StandardsSource) {
    Copy-Item $StandardsSource $ClaudeDir -Force
    Write-Host "[OK] Installed: DEVELOPMENT-STANDARDS.md" -ForegroundColor Green
} else {
    Write-Host "[Warning] DEVELOPMENT-STANDARDS.md not found in repo" -ForegroundColor Yellow
}

# Step 6: Create README in docs folder
Write-Host ""
Write-Host "Step 6: Creating Documentation README" -ForegroundColor Yellow
Write-Host "--------------------------------------"

$ReadmeContent = @"
# Claude Workflow Documentation

This folder contains your Claude Code session documentation.

## Structure

- ``SessionNotes/`` - Brief summaries of all sessions
- ``claude-projects/`` - Documentation-only projects and detailed notes

## Paths

- **Code projects:** $ProjectsPath
- **Documentation:** $DocsPath

## Commands

- ``/hello`` - Start a session, pick a project
- ``/bye`` - End a session, save notes

## Session Notes

When you run ``/bye``, session notes are saved:
- Brief notes: ``SessionNotes/SESSION-YYYY-MM-DD.md``
- Detailed notes: ``claude-projects/[project]/SessionNotes/``

---
*Generated by Claude Workflow Setup on $(Get-Date -Format "yyyy-MM-dd")*
"@

$ReadmeContent | Out-File "$DocsPath\README.md" -Encoding UTF8
Write-Host "[OK] Created: $DocsPath\README.md" -ForegroundColor Green

# Step 7: Optional example project
Write-Host ""
$CreateExample = Read-Host "Create an example project to test the workflow? (y/n) [n]"

if ($CreateExample -eq "y" -or $CreateExample -eq "Y") {
    Write-Host ""
    Write-Host "Creating example project..."

    $ExamplePath = Join-Path $DocsPath "claude-projects\example-project"
    New-Item -ItemType Directory -Path "$ExamplePath\SessionNotes" -Force | Out-Null

    $ExampleContent = @"
# Example Project - Claude Instructions

## Setup
**Type:** Documentation
**Location:** $ExamplePath

## Purpose
This is an example project created during setup.
Use it to test the /hello and /bye workflow.

## Current Status
Just created - ready for first session!

## Next Steps
1. Run /hello and select this project
2. Do some work (or pretend to)
3. Run /bye to save session notes

## Notes & Context
This project was created by the setup script.
Feel free to delete it once you're comfortable with the workflow.

## Last Session
$(Get-Date -Format "yyyy-MM-dd") - Project created during setup
"@

    $ExampleContent | Out-File "$ExamplePath\CLAUDE-INSTRUCTIONS.md" -Encoding UTF8
    Write-Host "[OK] Created example project: $ExamplePath" -ForegroundColor Green
}

# Done!
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Setup Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Configuration:"
Write-Host "  Code projects: $ProjectsPath"
Write-Host "  Documentation: $DocsPath"
Write-Host ""
Write-Host "Commands installed:"
Write-Host "  /hello - Start a session"
Write-Host "  /bye   - End a session"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Restart Claude Code (if running)"
Write-Host "  2. Run /hello to start your first session"
Write-Host "  3. Create or select a project"
Write-Host "  4. When done, run /bye to save your work"
Write-Host ""
Write-Host "Note: Make sure $DocsPath syncs with your cloud service!" -ForegroundColor Yellow
Write-Host ""
