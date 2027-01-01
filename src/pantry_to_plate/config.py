from typing import Literal

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Settings read from PANTRY_* environment variables, then from .env."""

    # Docker Compose reads the same .env file, so it may hold variables that
    # the app doesn't know about.
    model_config = SettingsConfigDict(
        env_prefix="PANTRY_", env_file=".env", extra="ignore"
    )

    log_level: Literal["DEBUG", "INFO", "WARNING", "ERROR"] = "INFO"
