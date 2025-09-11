# Unified Agents Pack

This archive contains:
- docs/agents/AGENT.unified.md : single template
- docs/agents/agents.config.json : per-agent config
- tools/generate_agents.ps1 : generator (Windows-first)
- tools/agents_guard.ps1 : guard (drift detection)
- .github/workflows/agents_guard.yml : CI enforcement
- Generated AGENT.*.md files
- originals/ : your previously provided files for reference

Usage:
  pwsh -File tools\generate_agents.ps1
  pwsh -File tools\agents_guard.ps1 --strict
