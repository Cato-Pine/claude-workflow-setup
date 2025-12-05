# Project Context Loader

Start a Claude Code session by selecting a project and loading its context.

## Instructions

1. Read the user's configuration from `~/.claude-workflow/config.json`
2. List all available projects from both locations
3. Ask the user which project to work on
4. Load that project's context

## Configuration

The setup script creates `~/.claude-workflow/config.json` with:
```json
{
  "projects_path": "~/projects",
  "docs_path": "~/Dropbox/Claude"
}
```

Read these paths to know where to look for projects.

## Step 1: List Projects

**Code Projects** (from `projects_path`):
- List all directories containing `CLAUDE-INSTRUCTIONS.md`
- These are git-enabled code projects

**Documentation Projects** (from `docs_path/claude-projects/`):
- List all directories containing `CLAUDE-INSTRUCTIONS.md`
- These are documentation-only projects (synced via cloud)

## Step 2: Present to User

```
# Available Projects

## Code Projects (~/projects/)
- project-name-1
- project-name-2

## Documentation Projects (cloud sync)
- research-project
- planning-docs

Which project would you like to work on?
```

## Step 3: Load Project Context

Once user selects a project:

1. **Read `CLAUDE-INSTRUCTIONS.md`** from the project folder
   - This contains setup info, current status, next steps

2. **For code projects:** Check if git pull is needed
   ```bash
   cd [project-path]
   git fetch
   git status
   ```
   If behind remote, ask user if they want to pull.

3. **Check for session context:**
   - Look for `SessionNotes/NEXT-SESSION-START-HERE.md`
   - If exists, read it for quick context on where we left off

4. **Confirm ready:**
   ```
   Loaded: [Project Name]
   Status: [from CLAUDE-INSTRUCTIONS.md]
   Last session: [date if available]

   Ready to work. What would you like to do?
   ```

## Step 4: Handle New Projects

If user mentions a project that doesn't exist:

1. Ask: "What type of project is this?"
   - **Code project** - Standard development (git, ~/projects/)
   - **Documentation project** - Notes/research only (cloud sync)
   - **MVP/Startup project** - AI Co-Founder mode with autonomous execution

2. Create the appropriate folder:
   - Code/MVP: `[projects_path]/[project-name]/`
   - Docs: `[docs_path]/claude-projects/[project-name]/`

3. Create `CLAUDE-INSTRUCTIONS.md` using the template:
   - Code projects: Use `CLAUDE-INSTRUCTIONS-code.md` template
   - Docs projects: Use `CLAUDE-INSTRUCTIONS-docs.md` template
   - MVP projects: Use `CLAUDE-INSTRUCTIONS-mvp.md` template

4. For code projects, optionally initialize git:
   ```bash
   git init
   ```

5. Create `SessionNotes/` directory inside the project

6. Confirm: "Created [project-name] at [path]. Ready to start!"

## Layered Documentation Structure

```
[docs_path]/
├── SessionNotes/              # BRIEF summaries of all sessions
│   └── SESSION-YYYY-MM-DD.md  # High-level, multi-project
├── claude-projects/
│   └── [project]/
│       └── SessionNotes/      # DETAILED notes for this project
│           ├── SESSION-YYYY-MM-DD-TOPIC.md
│           └── NEXT-SESSION-START-HERE.md
```

- **Root SessionNotes/**: Quick overview of what happened (all projects)
- **Project SessionNotes/**: Deep technical details (single project)

## Key Reminders

- Always read `CLAUDE-INSTRUCTIONS.md` before making changes
- Check `NEXT-SESSION-START-HERE.md` for resume context
- For git projects, check for unpulled changes
- Use TodoWrite for multi-step tasks
