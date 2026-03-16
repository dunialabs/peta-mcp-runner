#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${IMAGE_NAME:-petaio/mcp-runner}"
TAG="${TAG:-latest}"
PLATFORMS="${PLATFORMS:-linux/amd64,linux/arm64}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Building and pushing ${IMAGE_NAME}:${TAG} for ${PLATFORMS}"

docker buildx build \
  --platform "$PLATFORMS" \
  -t "${IMAGE_NAME}:${TAG}" \
  --push \
  .

echo "Done: ${IMAGE_NAME}:${TAG}"
