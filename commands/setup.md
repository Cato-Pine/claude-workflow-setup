# Claude Workflow Setup

Set up the /hello and /bye workflow system interactively.

## Overview

This command will:
1. Ask where you keep your code projects
2. Ask where your cloud sync folder is
3. Create the necessary folder structure
4. Install the /hello and /bye commands
5. Create an example project

## Step 1: Get User Paths

Ask the user for two paths:

### Code Projects Path
```
Where do you keep your code projects?

This is where git repositories live. Examples:
- ~/projects
- ~/code
- ~/dev

Enter path [default: ~/projects]:
```

Store as `PROJECTS_PATH`.

### Cloud Sync Path
```
Where is your cloud sync folder?

This is where documentation and session notes will be stored.
It should be a folder that syncs (Dropbox, pCloud, Google Drive, OneDrive, iCloud).

Examples:
- ~/Dropbox/Claude
- ~/pCloudDrive/Claude
- ~/Google Drive/Claude
- ~/OneDrive/Claude

Enter path:
```

Store as `DOCS_PATH`.

## Step 2: Validate Paths

**For PROJECTS_PATH:**
- If doesn't exist, ask: "Create [path]? (y/n)"
- If yes, create it

**For DOCS_PATH:**
- If doesn't exist, ask: "Create [path]? (y/n)"
- If yes, create it
- Warn: "Make sure this folder syncs with your cloud service"

## Step 3: Create Folder Structure

Create these directories:

```bash
# Documentation structure
mkdir -p "$DOCS_PATH/SessionNotes"
mkdir -p "$DOCS_PATH/claude-projects"

# Projects folder (if needed)
mkdir -p "$PROJECTS_PATH"
```

## Step 4: Create Config File

Create `~/.claude-workflow/config.json`:

```json
{
  "projects_path": "[PROJECTS_PATH]",
  "docs_path": "[DOCS_PATH]",
  "created": "[YYYY-MM-DD]"
}
```

```bash
mkdir -p ~/.claude-workflow
# Write config.json with user's paths
```

## Step 5: Install Commands

Copy the hello.md and bye.md commands to Claude's commands folder:

```bash
mkdir -p ~/.claude/commands

# The hello and bye commands should be copied from wherever
# the user cloned this repo, OR downloaded from the repo directly
```

**Option A:** If user cloned the repo:
```bash
cp /path/to/claude-workflow-setup/commands/hello.md ~/.claude/commands/
cp /path/to/claude-workflow-setup/commands/bye.md ~/.claude/commands/
```

**Option B:** Create them directly (embed the content).

## Step 6: Create README in Docs Folder

Create `$DOCS_PATH/README.md`:

```markdown
# Claude Workflow Documentation

This folder contains your Claude Code session documentation.

## Structure

- `SessionNotes/` - Brief summaries of all sessions
- `claude-projects/` - Documentation-only projects and detailed notes

## Session Notes

When you run `/bye`, session notes are saved here:
- Brief notes go to `SessionNotes/SESSION-YYYY-MM-DD.md`
- Detailed notes go to `claude-projects/[project]/SessionNotes/`

## Projects

Code projects live in: [PROJECTS_PATH]
Documentation projects live in: claude-projects/

## Commands

- `/hello` - Start a session, pick a project
- `/bye` - End a session, save notes
```

## Step 7: Create Example Project (Optional)

Ask: "Would you like to create an example project to test the workflow? (y/n)"

If yes:

1. Ask: "Code project or documentation project?"

2. **For code project:**
   ```bash
   mkdir -p "$PROJECTS_PATH/example-project"
   # Create CLAUDE-INSTRUCTIONS.md from template
   cd "$PROJECTS_PATH/example-project"
   git init
   ```

3. **For documentation project:**
   ```bash
   mkdir -p "$DOCS_PATH/claude-projects/example-project"
   mkdir -p "$DOCS_PATH/claude-projects/example-project/SessionNotes"
   # Create CLAUDE-INSTRUCTIONS.md from template
   ```

## Step 8: Confirm Setup

Display summary:

```
Setup complete!

Configuration:
- Code projects: [PROJECTS_PATH]
- Documentation: [DOCS_PATH]
- Config saved: ~/.claude-workflow/config.json

Commands installed:
- /hello - Start a session
- /bye - End a session

Folder structure created:
- [DOCS_PATH]/SessionNotes/
- [DOCS_PATH]/claude-projects/

Next steps:
1. Run /hello to start your first session
2. Pick or create a project
3. When done, run /bye to save your work

Happy coding!
```

## Troubleshooting

**Commands not working?**
- Check that `~/.claude/commands/` contains hello.md and bye.md
- Restart Claude Code

**Paths wrong?**
- Edit `~/.claude-workflow/config.json`
- Or run /setup again

**Cloud sync not working?**
- Make sure DOCS_PATH is inside a folder that syncs
- Check your cloud service is running
