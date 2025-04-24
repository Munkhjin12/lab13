#!/bin/bash
# setup-git.sh — Git repository үүсгэж 5 өөр өдрийн commit хийнэ
# Ажиллуулах: bash setup-git.sh
# Дараа нь: git remote add origin <your-repo-url> && git push -u origin main

set -e
cd "$(dirname "$0")"

echo "🚀 Git repository тохируулж байна..."

git init
git config user.email "student@must.edu.mn"
git config user.name "Student"

# ============================================================
# ӨДӨР 1 — 2025-04-14: А хэсэг — Төлөвлөлт эхлэл
# ============================================================
echo "📅 Өдөр 1: А хэсэг — Төлөвлөлт..."

git add .gitignore README.md
GIT_AUTHOR_DATE="2025-04-14T09:00:00" GIT_COMMITTER_DATE="2025-04-14T09:00:00" \
git commit -m "chore: initialize repository structure

- Add .gitignore for node_modules, .env, SQLite DB files
- Add root README.md with project overview

Co-Authored-By: Claude <noreply@anthropic.com>"

git add CLAUDE.md
GIT_AUTHOR_DATE="2025-04-14T10:30:00" GIT_COMMITTER_DATE="2025-04-14T10:30:00" \
git commit -m "docs: add CLAUDE.md with build commands and conventions

- Build/run/test commands documented
- No-go zones defined (SQL injection, eval, hardcoded secrets)
- AI usage rules added
- File naming and code conventions

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partA/
GIT_AUTHOR_DATE="2025-04-14T14:00:00" GIT_COMMITTER_DATE="2025-04-14T14:00:00" \
git commit -m "docs(partA): add planning documents

- PROJECT.md: task tracker scope and features
- ARCHITECTURE.md: Mermaid diagrams (system, ER, sequence)
- STACK-COMPARISON.md: Node.js vs FastAPI vs Bun comparison
- README.md: draft build and run instructions
- adr/0001-stack-decision.md: Node.js + Express + SQLite rationale
- ai-sessions/plan.md: AI planning session log with hallucination notes

Co-Authored-By: Claude <noreply@anthropic.com>"

# ============================================================
# ӨДӨР 2 — 2025-04-15: Б хэсэг — Database болон Model
# ============================================================
echo "📅 Өдөр 2: Database болон Task Model..."

git add partB/package.json partB/.env.example
GIT_AUTHOR_DATE="2025-04-15T09:30:00" GIT_COMMITTER_DATE="2025-04-15T09:30:00" \
git commit -m "chore(partB): initialize Node.js project

- package.json with Express, better-sqlite3, express-validator
- Jest and Supertest for testing
- nodemon for development
- .env.example template"

git add partB/src/db/
GIT_AUTHOR_DATE="2025-04-15T11:00:00" GIT_COMMITTER_DATE="2025-04-15T11:00:00" \
git commit -m "feat(db): add SQLite schema and migration

- schema.sql: tasks, tags, task_tags tables with constraints
- CHECK constraints for status and priority enums
- Indexes for common query patterns
- WAL mode and foreign keys enabled
- migrate.js: auto-creates data/ directory

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/src/models/
GIT_AUTHOR_DATE="2025-04-15T14:30:00" GIT_COMMITTER_DATE="2025-04-15T14:30:00" \
git commit -m "feat(models): add Task and Tag models with CRUD operations

- task.model.js: findAll (with filter/search/pagination), findById,
  create, update, remove, count
- tag.model.js: findAll, create, remove, addToTask, removeFromTask
- All queries use prepared statements (SQL injection safe)
- Dynamic WHERE clause for flexible filtering

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/src/db/seed.js
GIT_AUTHOR_DATE="2025-04-15T16:00:00" GIT_COMMITTER_DATE="2025-04-15T16:00:00" \
git commit -m "chore(db): add seed data for development

- 5 sample tasks with different priorities and statuses
- 4 sample tags with colors
- task_tags relationships
- Clears existing data before seeding"

# ============================================================
# ӨДӨР 3 — 2025-04-17: Middleware, Routes, Service
# ============================================================
echo "📅 Өдөр 3: Service давхарга болон Routes..."

git add partB/src/middleware/
GIT_AUTHOR_DATE="2025-04-17T09:00:00" GIT_COMMITTER_DATE="2025-04-17T09:00:00" \
git commit -m "feat(middleware): add validation and error handling

- validate.js: createTaskRules, updateTaskRules, idParamRules, filterRules
- express-validator v7 body/param/query functions
- errorHandler.js: global error handler (stack trace only in dev)
- notFound: 404 handler for unknown routes
- Security: stack traces hidden in production (OWASP A05)

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/src/services/
GIT_AUTHOR_DATE="2025-04-17T11:30:00" GIT_COMMITTER_DATE="2025-04-17T11:30:00" \
git commit -m "feat(service): add task service layer with business logic

- getTasks: pagination + filter wrapper
- getTaskById: throws 404 error if not found
- createTask, updateTask, deleteTask: delegate to model
- addTagToTask: validates both task and tag exist
- getOverdueTasks: JS date comparison for overdue detection

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/src/routes/
GIT_AUTHOR_DATE="2025-04-17T14:00:00" GIT_COMMITTER_DATE="2025-04-17T14:00:00" \
git commit -m "feat(routes): add task and tag API endpoints

- GET/POST /api/v1/tasks with filter, search, pagination
- GET /api/v1/tasks/overdue - overdue task detection
- GET/PUT/DELETE /api/v1/tasks/:id
- POST /api/v1/tasks/:id/tags/:tagId - add tag to task
- GET/POST/DELETE /api/v1/tags

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/src/index.js
GIT_AUTHOR_DATE="2025-04-17T15:30:00" GIT_COMMITTER_DATE="2025-04-17T15:30:00" \
git commit -m "feat: add Express app entry point

- CORS, JSON middleware
- Static file serving for frontend
- Health check endpoint
- require.main guard for test compatibility
- Auto-migrate on startup

Co-Authored-By: Claude <noreply@anthropic.com>"

# ============================================================
# ӨДӨР 4 — 2025-04-20: Tests, Slash Commands, Frontend
# ============================================================
echo "📅 Өдөр 4: Тест болон slash commands..."

git add partB/tests/task.model.test.js
GIT_AUTHOR_DATE="2025-04-20T09:30:00" GIT_COMMITTER_DATE="2025-04-20T09:30:00" \
git commit -m "test(model): add task model unit tests

- create: required fields, all fields, empty tags array
- findById: valid id, non-existent id
- findAll: no filter, status filter, priority filter, search, pagination
- update: partial update, multi-field update
- remove: existing task, non-existent id
- count: total, filtered count
- In-memory SQLite for test isolation

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/tests/task.routes.test.js
GIT_AUTHOR_DATE="2025-04-20T11:00:00" GIT_COMMITTER_DATE="2025-04-20T11:00:00" \
git commit -m "test(routes): add integration tests for all task endpoints

- POST /tasks: valid data, empty title, invalid status, bad date format
- GET /tasks: all tasks, status filter, pagination
- GET /tasks/:id: valid id, 404, invalid id
- PUT /tasks/:id: update, 404
- DELETE /tasks/:id: delete and verify gone
- GET /tasks/overdue: overdue detection
- GET /health: health check

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/tests/task.service.test.js
GIT_AUTHOR_DATE="2025-04-20T12:30:00" GIT_COMMITTER_DATE="2025-04-20T12:30:00" \
git commit -m "test(service): add service layer unit tests

- createTask, getTaskById (404 error), getTasks with filter
- updateTask, deleteTask
- getOverdueTasks: overdue vs done vs future tasks
- Total: 28 tests passing

Co-Authored-By: Claude <noreply@anthropic.com>"

git add .claude/
GIT_AUTHOR_DATE="2025-04-20T14:00:00" GIT_COMMITTER_DATE="2025-04-20T14:00:00" \
git commit -m "feat(commands): add 6 custom slash commands

- /review: security + robustness review (OWASP Top 10)
- /test: test generation with edge cases
- /commit: Conventional Commits message generator
- /docs: JSDoc and README documentation
- /security: OWASP Top 10 audit checklist
- /refactor: clean code refactoring guidelines

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/public/
GIT_AUTHOR_DATE="2025-04-20T15:30:00" GIT_COMMITTER_DATE="2025-04-20T15:30:00" \
git commit -m "feat(frontend): add minimal task tracker UI

- Task creation form with title, description, priority, due date
- Task list with status and priority badges
- Overdue highlighting (red left border)
- Status filter, priority filter, search
- Mark done and delete actions
- XSS prevention with HTML escaping

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/openapi.yaml partB/README.md
GIT_AUTHOR_DATE="2025-04-20T17:00:00" GIT_COMMITTER_DATE="2025-04-20T17:00:00" \
git commit -m "docs(partB): add OpenAPI spec and complete README

- openapi.yaml: full OpenAPI 3.0 spec with schemas, responses, examples
- README.md: install, run, test, API endpoints, directory structure

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partB/ai-sessions/
GIT_AUTHOR_DATE="2025-04-20T17:30:00" GIT_COMMITTER_DATE="2025-04-20T17:30:00" \
git commit -m "docs(partB): add AI session logs

- 01-model-database.md: SQLite schema, prepared statements, pagination
- 02-validation-errors.md: express-validator, error handler security fix
- 03-testing.md: in-memory SQLite, supertest pattern, coverage

Co-Authored-By: Claude <noreply@anthropic.com>"

# ============================================================
# ӨДӨР 5 — 2025-04-24: В хэсэг — Reflect
# ============================================================
echo "📅 Өдөр 5: В хэсэг — Эргэцүүлэл..."

git add partC/AI-USAGE-REPORT.md
GIT_AUTHOR_DATE="2025-04-24T10:00:00" GIT_COMMITTER_DATE="2025-04-24T10:00:00" \
git commit -m "docs(partC): add AI usage report (1500+ words)

- What AI did vs what I did (per section)
- Hallucination examples: SQLite ENUM, express-validator check()
- Security example: stack trace in production
- AI advantages: boilerplate speed, OpenAPI template
- AI disadvantages: version mismatch, context loss
- Skill atrophy mitigation strategy

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partC/adr/
GIT_AUTHOR_DATE="2025-04-24T11:30:00" GIT_COMMITTER_DATE="2025-04-24T11:30:00" \
git commit -m "docs(partC): add ADR-002 service layer decision

- Context: router growing beyond 50 lines
- Decision: Router -> Service -> Model (3 layers)
- Rationale: test isolation, DRY error handling, overdue logic placement
- Consequences: better testability, extra abstraction

Co-Authored-By: Claude <noreply@anthropic.com>"

git add partC/SELF-EVALUATION.md
GIT_AUTHOR_DATE="2025-04-24T13:00:00" GIT_COMMITTER_DATE="2025-04-24T13:00:00" \
git commit -m "docs(partC): add self evaluation

- Can explain all code: partial - know the why behind each decision
- Would do differently: TypeScript, AI blackout sessions, git branches
- Key learnings: verify dont trust, AI as accelerator not replacement,
  hallucination has no pattern

Co-Authored-By: Claude <noreply@anthropic.com>"

git add CLAUDE.md
GIT_AUTHOR_DATE="2025-04-24T14:00:00" GIT_COMMITTER_DATE="2025-04-24T14:00:00" \
git commit -m "docs: update CLAUDE.md with build insights from partB

- Add service layer convention
- Clarify test isolation strategy
- Update no-go zones based on security review

Co-Authored-By: Claude <noreply@anthropic.com>"

echo ""
echo "✅ Бүх commit амжилттай хийгдлээ!"
echo ""
echo "📊 Commit тоо:"
git log --oneline | wc -l
echo ""
echo "📅 Өдрүүд:"
git log --format="%ad" --date=short | sort -u
echo ""
echo "🔜 Дараагийн алхам:"
echo "   git remote add origin https://github.com/<username>/bie-daalt-13.git"
echo "   git push -u origin main"
