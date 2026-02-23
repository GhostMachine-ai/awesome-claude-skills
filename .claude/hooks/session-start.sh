#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Installing Python dependencies for awesome-claude-skills..."

pip install \
  "anthropic>=0.39.0" \
  "mcp>=1.1.0" \
  "pillow>=10.0.0" \
  "imageio>=2.31.0" \
  "imageio-ffmpeg>=0.4.9" \
  "numpy>=1.24.0" \
  pypdf \
  pdf2image \
  python-pptx \
  six \
  defusedxml \
  openpyxl \
  --quiet

echo "Python dependencies installed successfully."
