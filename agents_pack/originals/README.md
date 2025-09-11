# Agents README

This folder centralizes the unified template and config to generate all AGENT.*.md files.

## Files
- AGENT.unified.md  : single source of truth with placeholders @@LIKE_THIS@@
- agents.config.json: per-agent tokens and outputs

## Generate
Windows-first:
    pwsh -File tools\generate_agents.ps1

## Guard (local)
    pwsh -File tools\agents_guard.ps1 --strict

In CI, the workflow .github/workflows/agents_guard.yml regenerates and fails if any drift is detected.

## Edit Policy
- Do not edit AGENT.*.md directly.
- Edit the template or the JSON config, then regenerate.
