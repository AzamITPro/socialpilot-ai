# =================================
# SocialPilot AI - Frontend Dockerfile
# =================================
# This file describes how to build the frontend into a Docker container.
# NOT used during local development — only for containerized deployment.

FROM node:24-alpine

WORKDIR /app

# Copy package files first (Docker layer caching)
COPY package.json package-lock.json* ./

# Install dependencies
RUN npm ci

# Copy application code
COPY . .

# Build the Next.js application
RUN npm run build

# Expose the port Next.js runs on
EXPOSE 3000

# Start the application
CMD ["npm", "start"]
