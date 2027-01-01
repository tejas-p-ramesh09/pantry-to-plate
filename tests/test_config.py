from pathlib import Path

import pytest
from pydantic import ValidationError

from pantry_to_plate.config import Settings

ENV_EXAMPLE = Path(__file__).parents[1] / ".env.example"


@pytest.fixture(autouse=True)
def no_log_level_in_environment(monkeypatch):
    monkeypatch.delenv("PANTRY_LOG_LEVEL", raising=False)


def test_log_level_defaults_to_info():
    assert Settings(_env_file=None).log_level == "INFO"


def test_environment_overrides_env_file(monkeypatch, tmp_path):
    env_file = tmp_path / ".env"
    env_file.write_text("PANTRY_LOG_LEVEL=ERROR\n")
    assert Settings(_env_file=env_file).log_level == "ERROR"

    monkeypatch.setenv("PANTRY_LOG_LEVEL", "DEBUG")
    assert Settings(_env_file=env_file).log_level == "DEBUG"


def test_unknown_log_level_is_rejected(monkeypatch):
    monkeypatch.setenv("PANTRY_LOG_LEVEL", "LOUD")

    with pytest.raises(ValidationError):
        Settings(_env_file=None)


def test_variables_for_other_tools_are_ignored(tmp_path):
    env_file = tmp_path / ".env"
    env_file.write_text("PANTRY_DB_PASSWORD_FILE=./.local/postgres-password\n")

    assert Settings(_env_file=env_file).log_level == "INFO"


def test_env_example_is_valid():
    assert Settings(_env_file=ENV_EXAMPLE).log_level == "INFO"
