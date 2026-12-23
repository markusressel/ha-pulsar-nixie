ruff := "uvx ruff@0.17.8"

[default]
default:
    @just --list

# Installs the test dependencies into .venv
sync:
    uv sync --locked --all-groups

# Runs the tests
test: sync
    uv run pytest

# Checks the code style
lint:
    {{ ruff }} check .
    {{ ruff }} format --check .

# Fixes what ruff can fix, and formats the code
format:
    {{ ruff }} check --fix .
    {{ ruff }} format .
