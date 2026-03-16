FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    bash \
    git \
    curl \
    ca-certificates \
    tini \
  && python3 -m pip install --no-cache-dir --break-system-packages uv \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN groupadd -g 10001 runner \
  && useradd -m -u 10001 -g runner -s /bin/bash runner

ENV HOME=/home/runner \
    npm_config_cache=/home/runner/.cache/npm \
    UV_CACHE_DIR=/home/runner/.cache/uv \
    PIP_CACHE_DIR=/home/runner/.cache/pip

WORKDIR /workspace

RUN mkdir -p /home/runner/.cache /workspace \
  && chown -R runner:runner /home/runner /workspace

USER runner

ENTRYPOINT ["tini", "--"]
CMD ["bash", "-lc", "echo 'Usage: docker run --rm petaio/mcp-runner:latest <command> <args...>' && exit 1"]
