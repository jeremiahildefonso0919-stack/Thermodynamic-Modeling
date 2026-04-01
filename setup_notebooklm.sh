#!/usr/bin/env bash
# NotebookLM CLI setup for Thermodynamic Modeling research
# Run this script once to install and configure the NotebookLM CLI

set -euo pipefail

echo "=== Installing NotebookLM CLI ==="
pip install notebooklm-py
pip install "notebooklm-py[browser]"

echo ""
echo "=== Installing Playwright Chromium browser ==="
playwright install chromium

echo ""
echo "=== Installing NotebookLM Claude Code skill ==="
notebooklm skill install

echo ""
echo "=== Authentication ==="
echo "Opening browser for Google login..."
notebooklm login

echo ""
echo "=== Creating Test Research notebook ==="
notebooklm create "Test Research"

echo ""
echo "=== Adding Wikipedia AI source ==="
notebooklm source add "https://en.wikipedia.org/wiki/Artificial_intelligence"

echo ""
echo "=== Asking a question ==="
notebooklm ask "What is AI in one sentence?"

echo ""
echo "=== Generating research on microbial fuel cells ==="
notebooklm source add-research "microbial fuel cells thermodynamics" --mode deep --import-all

echo ""
echo "Setup complete."
