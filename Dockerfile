FROM ghcr.io/astral-sh/uv:python3.14-trixie-slim

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    openssh-client \
    make \
    g++ \
    gdb \
    curl \
    zip \
    plotutils \
    groff \
    nano \
    less \
    sudo \
    && rm -rf /var/lib/apt/lists/* \
    && git config --system --add safe.directory '*'

# Keep the project venv outside the bind-mounted workspace
ENV UV_PROJECT_ENVIRONMENT=/opt/venv \
    VIRTUAL_ENV=/opt/venv \
    PATH="/opt/venv/bin:$PATH" \
    UV_CACHE_DIR=/opt/uv-cache \
    UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=never \
    UV_TOOL_DIR=/opt/uv-tools \
    UV_TOOL_BIN_DIR=/usr/local/bin

# F´ bootstrap command only; other dependencies should be installed in project environments
RUN uv tool install --no-cache fprime-bootstrap

# Expose F´ GDS ports: 5000 for the browser UI (run with --gui-addr 0.0.0.0),
# 50050 for the flight software TCP link
EXPOSE 5000 50050

# Set up working directory
WORKDIR /app

# Default entrypoint (start bash)
CMD ["/bin/bash"]
