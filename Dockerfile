# syntax=docker/dockerfile:1

############################
# 1️⃣  Common base stage
############################
ARG PYTHON_VERSION=3.13.7
# bump this once and it propagates everywhere
FROM python:${PYTHON_VERSION}-slim AS base
# Build‑time environment
# Shared configuration – runs only once and is inherited by later stages
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_CACHE_DIR=/root/.cache/uv

WORKDIR /app
# Create a non‑root user
ARG UID=10001 
ARG GID=10001 
RUN addgroup --system --gid "${GID}" appuser && \
    adduser --system --uid "${UID}" --ingroup appuser appuser

############################
# 2️⃣  Builder stage
############################
FROM base AS builder

# OS‑level build dependencies (only needed while building the venv)
RUN apt update \
    && apt install -y --no-install-recommends \
    curl \
    libpq5 \
    build-essential \
    gcc \
    python3-venv \
    && apt clean \
    && rm -rf /var/lib/apt/lists/*

# Pull UV from its official image
COPY --from=ghcr.io/astral-sh/uv:0.8.23 /uv /uvx /bin/
# Copy only the metadata needed for dependency resolution
COPY --chown=appuser:appuser pyproject.toml uv.lock ./
# Create a virtual environment and install locked dependencies
RUN uv venv .venv
ENV VIRTUAL_ENV=.venv
ENV PATH="/app/.venv/bin:$PATH"
RUN uv sync --locked --no-install-project --no-editable

############################
# 3️⃣  Runtime stage
############################
FROM base AS runtime

# Bring the compiled virtual‑env from the builder
COPY --from=builder --chown=appuser:appuser /app/.venv /app/.venv
# Ensure the venv is on PATH for the final container
ENV VIRTUAL_ENV=/app/.venv
ENV PATH="${VIRTUAL_ENV}/bin:${PATH}"

RUN chown -R appuser:appuser .
# Switch to the non‑root user *before* copying source code
USER appuser

COPY --chown=appuser:appuser . .

EXPOSE 8000