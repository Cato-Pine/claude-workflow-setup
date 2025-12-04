# Session Wrap-Up

End a Claude Code session by saving notes and updating project status.

## Overview

This command creates layered documentation:
1. **Brief summary** in root `SessionNotes/` (overview of all work)
2. **Detailed notes** in project `SessionNotes/` (technical details per project)
3. **Updates** to `CLAUDE-INSTRUCTIONS.md` (persistent context)

## Step 1: Identify Work Done

List all projects touched in this session:
- Which projects did we work on?
- What were the key accomplishments?
- Any new projects created?
- Any blockers or issues?

## Step 2: Git Status (For Code Projects)

For each code project worked on:

1. **Check status:**
   ```bash
   cd [project-path]
   git status
   ```

2. **Check unpushed commits:**
   ```bash
   git log origin/[branch]..HEAD --oneline
   ```

3. **Ask user:** "Do you want to push these commits?"

4. **If yes:**
   - Show what will be pushed
   - Run `git push origin [branch]`
   - Confirm success

5. **If no:**
   - Document unpushed commits in session notes
   - Note: "X commits not pushed - will ask again next session"

6. **For uncommitted changes:**
   - Ask if user wants to commit
   - If yes, create meaningful commit message
   - If no, document in session notes

## Step 3: Update CLAUDE-INSTRUCTIONS.md

**CRITICAL:** For each project worked on, update its `CLAUDE-INSTRUCTIONS.md`:

Update these sections:
- **Current Status:** What state is the project in now?
- **Next Steps:** What should be done next session?
- **Last Session:** Today's date and brief summary

This is how context persists between sessions!

## Step 4: Create Brief Session Summary (Root)

**Location:** `[docs_path]/SessionNotes/SESSION-YYYY-MM-DD.md`

**Template:**
```markdown
# Session: YYYY-MM-DD

**Projects:** [List all projects worked on]

## [Project Name 1]
- [Brief bullet-point summary]
- Details: claude-projects/[project]/SessionNotes/SESSION-YYYY-MM-DD-TOPIC.md

## [Project Name 2]
- [Brief bullet-point summary]
- Details: claude-projects/[project]/SessionNotes/SESSION-YYYY-MM-DD-TOPIC.md

## Next Session
- [Key priorities across all projects]
```

**What to include:** High-level accomplishments, links to details
**What NOT to include:** Code changes, file paths, commit hashes

## Step 5: Create Detailed Project Notes (Per Project)

**Location:** `[docs_path]/claude-projects/[project]/SessionNotes/SESSION-YYYY-MM-DD-TOPIC.md`

**Template:**
```markdown
# Session: YYYY-MM-DD - [Specific Topic]

**Status:** [Complete/In Progress/Blocked]

## What Was Accomplished
[Detailed technical description]

### Code Changes
- File: path/to/file.js
- Change: [What was changed]
- Reason: [Why it was changed]

### Commits
- abc123 - "Commit message"
- def456 - "Commit message"

### Technical Decisions
1. **Decision:** [What was decided]
   - **Rationale:** [Why]

### Issues/Blockers
- [Any issues encountered]
- [Solutions applied]

### Next Steps
- [Specific next steps for this project]
```

**Include:** All technical details, file paths, commit hashes, decisions

## Step 6: Update NEXT-SESSION-START-HERE.md (Per Project)

**Location:** `[docs_path]/claude-projects/[project]/SessionNotes/NEXT-SESSION-START-HERE.md`

**Template:**
```markdown
# Start Here for Next Session

**Last Updated:** YYYY-MM-DD
**Current Status:** [Brief status]

## Quick Start
1. [First thing to do]
2. [Files to read]
3. [Status to check]

## Last Session Summary
- [What was completed]
- [What's in progress]

## Current State
- Branch: [branch name]
- Latest Commit: [hash]

## Next Priorities
1. [Priority 1]
2. [Priority 2]

## Important Context
- [Any critical info needed to resume]
```

## Step 7: Final Confirmation

Show clear summary:

```
Session wrapped up!

Projects updated:
- [project-1]: CLAUDE-INSTRUCTIONS.md updated
- [project-2]: CLAUDE-INSTRUCTIONS.md updated

Git status:
- [project-1]: 3 commits pushed to origin/main
- [project-2]: No changes

Session notes saved:
- SessionNotes/SESSION-YYYY-MM-DD.md (brief)
- claude-projects/[project]/SessionNotes/SESSION-YYYY-MM-DD-TOPIC.md (detailed)

Ready for next session!
```

## Key Rules

- **Always update CLAUDE-INSTRUCTIONS.md** - This is how context persists
- **Keep brief notes brief** - Root SessionNotes is for quick scanning
- **Keep detailed notes detailed** - Project SessionNotes is for deep dives
- **Always ask about git** - Never assume push/no-push
- **Document blockers** - Important for next session
- **Update NEXT-SESSION-START-HERE.md** - Critical for efficient resume
