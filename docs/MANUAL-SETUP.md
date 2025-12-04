# Manual Setup Guide

This guide walks you through setting up the Claude Code workflow manually, without using the setup scripts.

## Prerequisites

- [Claude Code](https://claude.ai/claude-code) installed
- A cloud sync folder (Dropbox, pCloud, Google Drive, OneDrive, etc.)
- Terminal/command line access

## Step 1: Choose Your Paths

You'll need two paths:

### Code Projects Path
Where your git repositories live. Examples:
- `~/projects` (Linux/Mac)
- `C:\Users\YourName\projects` (Windows)

### Documentation Path
A folder inside your cloud sync service. Examples:
- `~/Dropbox/Claude`
- `~/pCloudDrive/Claude`
- `~/OneDrive/Claude`

## Step 2: Create Folder Structure

### Linux/Mac
```bash
# Replace with your actual paths
PROJECTS_PATH="$HOME/projects"
DOCS_PATH="$HOME/Dropbox/Claude"

# Create directories
mkdir -p "$PROJECTS_PATH"
mkdir -p "$DOCS_PATH/SessionNotes"
mkdir -p "$DOCS_PATH/claude-projects"
```

### Windows (PowerShell)
```powershell
# Replace with your actual paths
$ProjectsPath = "$env:USERPROFILE\projects"
$DocsPath = "$env:USERPROFILE\Dropbox\Claude"

# Create directories
New-Item -ItemType Directory -Path $ProjectsPath -Force
New-Item -ItemType Directory -Path "$DocsPath\SessionNotes" -Force
New-Item -ItemType Directory -Path "$DocsPath\claude-projects" -Force
```

## Step 3: Create Config File

Create `~/.claude-workflow/config.json` with your paths:

### Linux/Mac
```bash
mkdir -p ~/.claude-workflow
cat > ~/.claude-workflow/config.json << EOF
{
  "projects_path": "$HOME/projects",
  "docs_path": "$HOME/Dropbox/Claude",
  "created": "$(date +%Y-%m-%d)"
}
EOF
```

### Windows (PowerShell)
```powershell
$ConfigDir = "$env:USERPROFILE\.claude-workflow"
New-Item -ItemType Directory -Path $ConfigDir -Force

$Config = @{
    projects_path = "$env:USERPROFILE\projects"
    docs_path = "$env:USERPROFILE\Dropbox\Claude"
    created = (Get-Date -Format "yyyy-MM-dd")
}
$Config | ConvertTo-Json | Out-File "$ConfigDir\config.json" -Encoding UTF8
```

## Step 4: Install Commands

Copy the command files to Claude's commands folder.

### Linux/Mac
```bash
mkdir -p ~/.claude/commands

# If you cloned the repo:
cp /path/to/claude-workflow-setup/commands/hello.md ~/.claude/commands/
cp /path/to/claude-workflow-setup/commands/bye.md ~/.claude/commands/

# Or download directly:
curl -o ~/.claude/commands/hello.md https://raw.githubusercontent.com/YOUR_USERNAME/claude-workflow-setup/main/commands/hello.md
curl -o ~/.claude/commands/bye.md https://raw.githubusercontent.com/YOUR_USERNAME/claude-workflow-setup/main/commands/bye.md
```

### Windows (PowerShell)
```powershell
$ClaudeCommands = "$env:USERPROFILE\.claude\commands"
New-Item -ItemType Directory -Path $ClaudeCommands -Force

# If you cloned the repo:
Copy-Item "C:\path\to\claude-workflow-setup\commands\hello.md" $ClaudeCommands
Copy-Item "C:\path\to\claude-workflow-setup\commands\bye.md" $ClaudeCommands

# Or download directly:
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/YOUR_USERNAME/claude-workflow-setup/main/commands/hello.md" -OutFile "$ClaudeCommands\hello.md"
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/YOUR_USERNAME/claude-workflow-setup/main/commands/bye.md" -OutFile "$ClaudeCommands\bye.md"
```

## Step 5: Create Your First Project

### Code Project

```bash
# Create project folder
mkdir -p ~/projects/my-first-project
cd ~/projects/my-first-project

# Initialize git
git init

# Create CLAUDE-INSTRUCTIONS.md
# Copy from templates/CLAUDE-INSTRUCTIONS-code.md and fill in
```

### Documentation Project

```bash
# Create project folder (in cloud sync)
mkdir -p ~/Dropbox/Claude/claude-projects/my-research
mkdir -p ~/Dropbox/Claude/claude-projects/my-research/SessionNotes

# Create CLAUDE-INSTRUCTIONS.md
# Copy from templates/CLAUDE-INSTRUCTIONS-docs.md and fill in
```

## Step 6: Test the Workflow

1. **Restart Claude Code** (if it was running)

2. **Run `/hello`**
   - You should see your project listed
   - Select it to load context

3. **Do some work**
   - Claude will have your project context loaded

4. **Run `/bye`**
   - Claude will save session notes
   - Update your CLAUDE-INSTRUCTIONS.md

## Step 7: Verify Cloud Sync

After running `/bye`:

1. Check that files appear in your cloud sync folder
2. Wait for sync to complete
3. Check on another device (if available) that files synced

## Troubleshooting

### Commands not showing up
- Make sure files are in `~/.claude/commands/`
- Restart Claude Code
- Check file permissions (readable)

### Config not found
- Verify `~/.claude-workflow/config.json` exists
- Check JSON syntax is valid

### Cloud sync not working
- Verify your docs_path is inside a synced folder
- Check that your cloud sync app is running
- Try manually creating a test file to verify sync works

## File Reference

After setup, your structure should look like:

```
~/.claude-workflow/
└── config.json                    # Your configuration

~/.claude/commands/
├── hello.md                       # /hello command
└── bye.md                         # /bye command

~/projects/                        # Your code projects
└── [project-name]/
    └── CLAUDE-INSTRUCTIONS.md

~/CloudSync/Claude/                # Your docs (cloud synced)
├── README.md
├── SessionNotes/                  # Brief session summaries
└── claude-projects/               # Documentation projects
    └── [project-name]/
        ├── CLAUDE-INSTRUCTIONS.md
        └── SessionNotes/          # Detailed notes
```
