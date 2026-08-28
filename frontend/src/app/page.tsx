"use client";

import { useState } from "react";
import { Button } from "@/components/ui/button";

/**
 * SocialPilot AI - Landing Page
 *
 * This page serves two purposes:
 * 1. Shows the project is set up correctly (Next.js + Tailwind + shadcn/ui)
 * 2. Tests the backend connection via the /health endpoint (CORS check)
 */
export default function Home() {
  const [healthStatus, setHealthStatus] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const apiUrl = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000";

  const checkBackendHealth = async () => {
    setLoading(true);
    setError(null);
    setHealthStatus(null);

    try {
      const response = await fetch(`${apiUrl}/health`);
      const data = await response.json();
      setHealthStatus(JSON.stringify(data, null, 2));
    } catch (err) {
      setError(
        err instanceof Error ? err.message : "Failed to connect to backend"
      );
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="flex min-h-screen flex-col items-center justify-center bg-gradient-to-b from-gray-50 to-gray-100 p-8 dark:from-gray-950 dark:to-gray-900">
      <main className="flex max-w-2xl flex-col items-center gap-8 text-center">
        {/* Logo / Title */}
        <div className="flex flex-col items-center gap-2">
          <h1 className="text-4xl font-bold tracking-tight text-gray-900 dark:text-white">
            SocialPilot AI
          </h1>
          <p className="text-lg text-gray-600 dark:text-gray-400">
            Multi-Tenant AI Social Media Agent SaaS
          </p>
        </div>

        {/* Status Checks */}
        <div className="flex flex-col gap-4 rounded-lg border border-gray-200 bg-white p-6 shadow-sm dark:border-gray-800 dark:bg-gray-950 w-full">
          <h2 className="text-xl font-semibold text-gray-900 dark:text-white">
            System Status
          </h2>

          <div className="flex flex-col gap-3 text-left text-sm">
            <div className="flex items-center gap-2">
              <span className="inline-block h-2 w-2 rounded-full bg-green-500"></span>
              <span className="text-gray-700 dark:text-gray-300">
                Frontend: Next.js + TypeScript + Tailwind CSS
              </span>
            </div>
            <div className="flex items-center gap-2">
              <span className="inline-block h-2 w-2 rounded-full bg-green-500"></span>
              <span className="text-gray-700 dark:text-gray-300">
                UI Components: shadcn/ui
              </span>
            </div>
            <div className="flex items-center gap-2">
              <span
                className={`inline-block h-2 w-2 rounded-full ${
                  healthStatus
                    ? "bg-green-500"
                    : error
                    ? "bg-red-500"
                    : "bg-gray-300"
                }`}
              ></span>
              <span className="text-gray-700 dark:text-gray-300">
                Backend: FastAPI{" "}
                {healthStatus
                  ? "(Connected)"
                  : error
                  ? "(Error)"
                  : "(Not tested)"}
              </span>
            </div>
          </div>

          {/* Backend Health Check Button */}
          <Button
            onClick={checkBackendHealth}
            disabled={loading}
            className="mt-2"
          >
            {loading ? "Checking..." : "Test Backend Connection"}
          </Button>

          {/* Results */}
          {healthStatus && (
            <pre className="mt-2 rounded-md bg-green-50 p-4 text-left text-xs text-green-800 dark:bg-green-900/20 dark:text-green-300">
              {healthStatus}
            </pre>
          )}
          {error && (
            <div className="mt-2 rounded-md bg-red-50 p-4 text-left text-sm text-red-700 dark:bg-red-900/20 dark:text-red-300">
              <strong>Error:</strong> {error}
              <p className="mt-1 text-xs text-red-500">
                Make sure the backend is running: uvicorn app.main:app --port
                8000
              </p>
            </div>
          )}
        </div>

        {/* Phase Info */}
        <p className="text-sm text-gray-500 dark:text-gray-500">
          Phase 1 - Project Foundation | SocialPilot AI v0.1.0
        </p>
      </main>
    </div>
  );
}
