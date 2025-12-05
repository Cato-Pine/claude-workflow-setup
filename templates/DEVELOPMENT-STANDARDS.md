# Development Standards

Guidelines for consistent, high-quality code across all projects.

---

## Creating New Projects

Use the project template from this workflow setup:

1. Copy `templates/project-template/` to your projects folder
2. Rename folder to your project name
3. Update `CLAUDE.md` with project-specific details
4. Initialize git: `git init`

---

## Code Principles

- **DRY** - Don't Repeat Yourself; extract reusable logic
- **YAGNI** - Don't build features until they're needed
- **SOLID** - Follow object-oriented design principles
- **Clean Code** - Meaningful names, small functions, self-documenting code

---

## Git Conventions

### Commit Messages

```
type(scope): description

Types: feat, fix, docs, style, refactor, test, chore
```

**Examples:**
- `feat(auth): add OAuth2 login support`
- `fix(api): handle null response from endpoint`
- `docs(readme): update installation steps`

### Branching

- `main` - Production-ready, protected
- `develop` - Integration branch
- `feature/*` - New features
- `fix/*` - Bug fixes
- `release/*` - Release preparation

### Rules

- Commit frequently with clear messages
- One branch per feature/fix
- Keep branches short-lived
- Always pull before pushing
- Never commit secrets or .env files

---

## Code Style

- Use consistent formatting (Prettier, Black, etc.)
- Lint before committing
- Write tests for new features
- Document complex logic only (prefer self-documenting code)

---

## Security

- Never commit secrets, API keys, or credentials
- Use environment variables for configuration
- Validate all user input
- Keep dependencies updated
- Follow OWASP guidelines

---

## AI Assistant Guidelines

When working with Claude Code or similar AI assistants:

- Read existing code before modifying
- Follow established patterns in the codebase
- Keep changes minimal and focused
- Don't add speculative features
- Preserve existing code style
- Run tests after changes
