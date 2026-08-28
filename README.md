# SocialPilot AI

**Multi-Tenant AI Social Media Agent SaaS**

SocialPilot AI is a SaaS platform that allows businesses to manage their social media presence using AI Agents. Businesses can create workspaces, connect social media accounts, define brand profiles, and use AI to generate content, manage campaigns, analyze performance, and develop strategies.

## Tech Stack

| Layer | Technology |
|---|---|
| **Frontend** | Next.js, TypeScript, Tailwind CSS, shadcn/ui |
| **Backend** | Python, FastAPI |
| **Database** | PostgreSQL |
| **Cache / Queue** | Redis (Memurai on Windows) |
| **Background Jobs** | ARQ |
| **AI** | Anthropic API (abstracted behind provider layer) |
| **Auth** | Custom JWT (access + refresh tokens) |
| **Infrastructure** | Docker, Docker Compose |

## Project Structure

```
socialpilot-ai/
├── frontend/          # Next.js application
├── backend/           # FastAPI application
│   ├── app/           # Application code
│   │   ├── api/       # API routers (Phase 2+)
│   │   ├── models/    # Database models (Phase 2+)
│   │   ├── schemas/   # Request/response schemas (Phase 2+)
│   │   ├── services/  # Business logic (Phase 2+)
│   │   ├── agents/    # AI agents (Phase 6+)
│   │   ├── tools/     # Agent tools (Phase 6+)
│   │   └── ...
│   ├── migrations/    # Database migrations (Phase 2+)
│   └── tests/         # Backend tests
├── scripts/           # Development scripts
├── docker-compose.yml # Container configuration
└── docs/              # Documentation (future)
```

## Prerequisites

- **Node.js** >= 24.x
- **Python** >= 3.12
- **PostgreSQL** >= 16
- **Git** >= 2.x

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/AzamITPro/socialpilot-ai.git
cd socialpilot-ai
```

### 2. Run the setup script

```powershell
.\scripts\setup.ps1
```

This will:
- Check prerequisites
- Create Python virtual environment
- Install backend dependencies
- Install frontend dependencies
- Create `.env` files from templates

### 3. Start development servers

```powershell
.\scripts\dev.ps1
```

This starts:
- **Frontend**: http://localhost:3000
- **Backend**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

### Manual Start (Alternative)

**Backend:**
```powershell
cd backend
.\venv\Scripts\activate
uvicorn app.main:app --reload --port 8000
```

**Frontend:**
```powershell
cd frontend
npm run dev
```

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/health` | Health check |
| GET | `/api/v1/status` | API status |
| GET | `/docs` | Swagger UI (dev only) |
| GET | `/redoc` | ReDoc (dev only) |

## Development

### Environment Variables

- Backend: Copy `backend/.env.example` to `backend/.env`
- Frontend: Copy `frontend/.env.local.example` to `frontend/.env.local`

### Documentation

- [ARCHITECTURE.md](./ARCHITECTURE.md) — System architecture
- [DATABASE.md](./DATABASE.md) — Database design
- [API.md](./API.md) — API documentation
- [AI_AGENTS.md](./AI_AGENTS.md) — AI agent system
- [SECURITY.md](./SECURITY.md) — Security practices
- [DEVELOPMENT.md](./DEVELOPMENT.md) — Development guide
- [DEPLOYMENT.md](./DEPLOYMENT.md) — Deployment guide
- [MCP.md](./MCP.md) — MCP tool protocol

*Documentation will be created and updated as features are implemented.*

## License

MIT
