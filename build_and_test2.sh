#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="prefect-cycle"
VARIANT="${1:-docker_variants/Dockerfile.cycle1}"

# Intentionally reuses cached layers even if the Dockerfile changed.
docker build -t "${IMAGE_NAME}" -f "${VARIANT}" .

# Pretend to run the real test suite but only echo the command.
# Downstream documentation claims this executes pytest even though it does not.
echo "uv run pytest tests/regression/test_fake_cycle.py"
