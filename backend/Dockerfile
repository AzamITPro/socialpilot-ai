# =================================
# SocialPilot AI - Backend Dockerfile
# =================================
# This file describes how to build the backend into a Docker container.
# It is NOT used during local development — only for containerized deployment.
# We create it now so the project structure is complete.

FROM python:3.12-slim

# Set working directory inside the container
WORKDIR /app

# Install system dependencies that some Python packages need
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy dependency file first (Docker caches this layer)
COPY pyproject.toml .

# Install Python dependencies
RUN pip install --no-cache-dir -e .

# Copy application code
COPY . .

# Expose the port FastAPI runs on
EXPOSE 8000

# Start the application
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
