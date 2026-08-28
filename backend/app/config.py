"""
SocialPilot AI - Application Configuration

Uses pydantic-settings to load configuration from environment variables.
This is the single source of truth for all application settings.

WHY pydantic-settings?
- Validates env vars at startup (catches missing/wrong config early)
- Provides type safety (a PORT will always be an int)
- Supports .env files automatically
- Gives clear error messages when required vars are missing
"""

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Application settings loaded from environment variables."""

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        case_sensitive=False,
        extra="ignore",  # Ignore extra env vars that aren't defined here
    )

    # ----- Application -----
    app_name: str = "SocialPilot AI"
    app_env: str = "development"
    debug: bool = True
    api_version: str = "v1"

    # ----- Server -----
    host: str = "0.0.0.0"
    port: int = 8000
    allowed_origins: str = "http://localhost:3000"

    # ----- Logging -----
    log_level: str = "INFO"

    @property
    def is_development(self) -> bool:
        return self.app_env == "development"

    @property
    def cors_origins(self) -> list[str]:
        """Parse comma-separated origins into a list."""
        return [origin.strip() for origin in self.allowed_origins.split(",")]


# Singleton instance — import this everywhere
settings = Settings()
