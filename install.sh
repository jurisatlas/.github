#!/usr/bin/env bash
# JurisAtlas Interactive Country & AI Client Setup (macOS & Linux — No Git Required)
# Inspect source before running: https://github.com/jurisatlas/.github/blob/main/install.sh
set -euo pipefail

export PATH="${HOME}/.local/bin:${HOME}/.cargo/bin:/opt/homebrew/bin:/usr/local/bin:${PATH}"

if ! command -v uvx >/dev/null 2>&1; then
    if ! command -v curl >/dev/null 2>&1; then
        echo "[ERROR] 'curl' is required to install uv, but was not found on PATH." >&2
        echo "Please install curl or uv manually: https://docs.astral.sh/uv/getting-started/installation/" >&2
        exit 1
    fi
    echo "Installing lightweight uv package runner..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="${HOME}/.local/bin:${HOME}/.cargo/bin:/opt/homebrew/bin:/usr/local/bin:${PATH}"
fi

if ! command -v uvx >/dev/null 2>&1; then
    echo "[ERROR] 'uvx' could not be found after installing uv." >&2
    echo "Please restart your terminal and try again, or visit https://jurisatlas.github.io" >&2
    exit 1
fi

UVX_ARGS=(
    --from
    "https://github.com/jurisatlas/cli/archive/refs/heads/main.zip"
    jurisatlas
)

if [ "${JURISATLAS_REFRESH:-0}" = "1" ]; then
    UVX_ARGS=(--refresh "${UVX_ARGS[@]}")
fi

if [ "$#" -gt 0 ]; then
    UVX_ARGS+=("$@")
fi

# Support both direct invocation and `curl -fsSL ... | bash` with interactive prompts
if [ ! -t 0 ] && [ -r /dev/tty ] && (true < /dev/tty) 2>/dev/null; then
    uvx "${UVX_ARGS[@]}" < /dev/tty
else
    uvx "${UVX_ARGS[@]}"
fi
