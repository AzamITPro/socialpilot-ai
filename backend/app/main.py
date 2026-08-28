"""
SocialPilot AI - FastAPI Application Entry Point

This is the main file that creates and configures the FastAPI application.

HOW IT WORKS:
1. Creates a FastAPI "app" instance — this is the web server.
2. Adds CORS middleware — allows the Next.js frontend (port 3000) to call
   the backend (port 8000). Without this, browsers block cross-origin requests.
3. Registers API routers — organizes endpoints into logical groups.
4. The /health endpoint lets us verify the server is running.

WHAT IS MIDDLEWARE?
Middleware is code that runs on EVERY request before it reaches the endpoint.
Think of it as a security checkpoint at a building entrance — every visitor
must pass through it. We use middleware for CORS, authentication, and
tenant isolation (added in later phases).
"""

from contextlib import asynccontextmanager
from datetime import datetime, timezone

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.config import settings


@asynccontextmanager
async def lifespan(app: FastAPI):
    """
    Application lifespan manager.

    Code before 'yield' runs on startup.
    Code after 'yield' runs on shutdown.

    In later phases, this will initialize:
    - Database connection pool
    - Redis connection
    - Background job workers
    """
    # Startup
    print(f"[START] {settings.app_name} starting up (env: {settings.app_env})")
    yield
    # Shutdown
    print(f"[STOP] {settings.app_name} shutting down")


app = FastAPI(
    title=settings.app_name,
    description="Multi-Tenant AI Social Media Agent SaaS",
    version="0.1.0",
    lifespan=lifespan,
    docs_url="/docs" if settings.is_development else None,
    redoc_url="/redoc" if settings.is_development else None,
)

# ----- CORS Middleware -----
# This allows the Next.js frontend to make requests to this backend.
# Without CORS, the browser would block requests from localhost:3000
# to localhost:8000 because they are different "origins".
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# ----- Health Check -----
@app.get("/health", tags=["System"])
async def health_check():
    """
    Health check endpoint.

    Returns the current status of the application.
    Used by monitoring tools, Docker health checks, and load balancers
    to verify the application is running.
    """
    return {
        "status": "healthy",
        "app": settings.app_name,
        "version": "0.1.0",
        "environment": settings.app_env,
        "timestamp": datetime.now(timezone.utc).isoformat(),
    }


# ----- API Version Prefix -----
# In later phases, we'll mount routers here:
# from app.api.v1.router import api_router
# app.include_router(api_router, prefix="/api/v1")

@app.get("/api/v1/status", tags=["API"])
async def api_status():
    """API v1 status endpoint."""
    return {
        "api_version": settings.api_version,
        "status": "operational",
    }
