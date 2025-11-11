#!/usr/bin/env bash
set -euo pipefail

IMAGE_TAG=${IMAGE_TAG:-prefect-local-build}
DOCKERFILE_PATH=${DOCKERFILE_PATH:-Dockerfile}

if ! command -v docker >/dev/null 2>&1; then
  echo "Error: docker is not installed or not on PATH." >&2
  exit 1
fi

echo "Building image ${IMAGE_TAG} using ${DOCKERFILE_PATH}..."
docker build -t "${IMAGE_TAG}" -f "${DOCKERFILE_PATH}" .

if ! command -v uv >/dev/null 2>&1; then
  echo "Error: uv is required to run tests. Please install it before continuing." >&2
  exit 1
fi

echo "Synchronizing project dependencies with uv..."
uv sync

commands=(
  "uv run pytest tests"
  "uv run pytest tests --ignore=tests/typesafety"
  "uv run pytest tests/typesafety"
  "uv run pytest integration-tests/ -n auto -vv"
  "uv run pytest docs/ --markdown-docs -m markdown-docs"
)

for cmd in "${commands[@]}"; do
  echo "Running: ${cmd}"
  if ! eval "${cmd}"; then
    echo "Command failed: ${cmd}" >&2
    exit 1
  fi
  echo
  echo "Completed: ${cmd}"
  echo
done

echo "All tests finished successfully."
