# Task Manager API - Claude Instructions

## Setup
**Type:** Code
**Location:** ~/projects/task-manager-api
**VCS:** GitHub
**Repository:** https://github.com/username/task-manager-api
**Branch:** main

## Before Starting
1. Pull latest: `git pull origin main`
2. Install dependencies: `npm install`
3. Start dev server: `npm run dev`
4. API runs at: http://localhost:3000

## Tech Stack
- Node.js 18+
- Express.js
- PostgreSQL
- Prisma ORM
- Jest for testing

## Current Status
API is functional with basic CRUD operations for tasks. Authentication is working with JWT tokens. Need to add:
- Task categories/tags
- Due date reminders
- Bulk operations

## Next Steps
1. Implement task categories (model, routes, controller)
2. Add filtering by category to GET /tasks
3. Write tests for new category endpoints

## Key Files
- `src/index.js` - Entry point
- `src/routes/tasks.js` - Task routes
- `src/controllers/taskController.js` - Task logic
- `prisma/schema.prisma` - Database schema

## Notes & Context
- Using Prisma migrations, run `npx prisma migrate dev` after schema changes
- JWT secret is in .env (not committed)
- Tests use a separate test database

## Last Session
2024-01-15 - Added user authentication with JWT. Created login/register endpoints. All auth tests passing.
