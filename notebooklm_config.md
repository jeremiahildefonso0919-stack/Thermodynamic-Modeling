# NotebookLM CLI Configuration

## Installed Versions

- `notebooklm-py`: 0.3.4
- `playwright`: 1.56.0 (paired with chromium-1194)

## Setup Steps

```bash
pip install notebooklm-py
pip install "notebooklm-py[browser]"
playwright install chromium
notebooklm skill install
notebooklm login
```

## Quick Start

```bash
# Create a notebook
notebooklm create "Test Research"

# Add a web source
notebooklm source add "https://en.wikipedia.org/wiki/Artificial_intelligence"

# Ask a question
notebooklm ask "What is AI in one sentence?"

# Generate deep research on a topic
notebooklm source add-research "microbial fuel cells" --mode deep --import-all
```

## Research Workflow

See `research_workflow.sh` for a complete automated research pipeline targeting
thermodynamic modeling of microbial fuel cells.

## CI/CD Authentication

For automated environments, export your saved `~/.notebooklm/storage_state.json`
as the `NOTEBOOKLM_AUTH_JSON` environment variable:

```bash
export NOTEBOOKLM_AUTH_JSON=$(cat ~/.notebooklm/storage_state.json)
```

## Playwright / Chromium Compatibility

| playwright | chromium build |
|-----------|----------------|
| 1.56.0    | 1194           |

If upgrading playwright, re-run `playwright install chromium` to fetch the
matching browser binary.
