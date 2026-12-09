#!/usr/bin/env bash
set -e

# Install Claude Code and uv
curl -fsSL https://claude.ai/install.sh | bash
curl -LsSf https://astral.sh/uv/install.sh | sh

# Point Claude Code at Ollama cloud, with every model slot on one open-weight model
cat >> ~/.bashrc <<'EOF'

export PATH="$HOME/.local/bin:$PATH"
export OLLAMA_MODEL="gpt-oss:120b"
export ANTHROPIC_BASE_URL="https://ollama.com"
export ANTHROPIC_AUTH_TOKEN="$OLLAMA_API_KEY"
export ANTHROPIC_API_KEY=""
export ANTHROPIC_MODEL="$OLLAMA_MODEL"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$OLLAMA_MODEL"
export ANTHROPIC_DEFAULT_SONNET_MODEL="$OLLAMA_MODEL"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$OLLAMA_MODEL"
export CLAUDE_CODE_SUBAGENT_MODEL="$OLLAMA_MODEL"
EOF
