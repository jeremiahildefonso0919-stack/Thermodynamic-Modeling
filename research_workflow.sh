#!/usr/bin/env bash
# NotebookLM research workflow for Thermodynamic Modeling
# Prerequisites: run setup_notebooklm.sh and complete login first

set -euo pipefail

NOTEBOOK_TITLE="Thermodynamic Modeling — Microbial Fuel Cells"

echo "=== Creating research notebook ==="
NOTEBOOK_JSON=$(notebooklm create "$NOTEBOOK_TITLE" --json)
NOTEBOOK_ID=$(echo "$NOTEBOOK_JSON" | python3 -c "import sys,json; print(json.load(sys.stdin)['id'])")
echo "Notebook ID: $NOTEBOOK_ID"

echo ""
echo "=== Adding sources ==="
notebooklm source add "https://en.wikipedia.org/wiki/Microbial_fuel_cell" --notebook "$NOTEBOOK_ID"
notebooklm source add "https://en.wikipedia.org/wiki/Thermodynamics" --notebook "$NOTEBOOK_ID"
notebooklm source add "https://en.wikipedia.org/wiki/Bioelectrochemistry" --notebook "$NOTEBOOK_ID"

echo ""
echo "=== Running deep web research on microbial fuel cells ==="
notebooklm source add-research "microbial fuel cells thermodynamic modeling electrochemistry" \
  --mode deep \
  --import-all \
  --notebook "$NOTEBOOK_ID"

echo ""
echo "=== Asking key research questions ==="
notebooklm ask "What are the key thermodynamic principles governing microbial fuel cells?" \
  --notebook "$NOTEBOOK_ID"

notebooklm ask "What is the theoretical maximum energy conversion efficiency of a microbial fuel cell?" \
  --notebook "$NOTEBOOK_ID"

notebooklm ask "How do temperature and pH affect the thermodynamic performance of microbial fuel cells?" \
  --notebook "$NOTEBOOK_ID"

echo ""
echo "=== Generating study guide ==="
notebooklm generate report --format study-guide \
  --append "Focus on thermodynamic modeling, Gibbs free energy, and electrochemical efficiency" \
  --notebook "$NOTEBOOK_ID" \
  --json

echo ""
echo "Research workflow complete. Check 'notebooklm artifact list' for generation status."
echo "Download report with: notebooklm download report ./mfc_thermodynamics_report.md"
