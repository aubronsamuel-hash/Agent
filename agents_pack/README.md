# Unified Agents Pack

This folder contains a single-source-of-truth template and a Windows-first toolchain to generate all AGENT.*.md files in a consistent, CI-enforced way.

## Structure
- docs/agents/
  - AGENT.unified.md
  - agents.config.json
  - AGENT.backend.md
  - AGENT.frontend.md
  - AGENT.devops.md
  - AGENT.docs.md
  - AGENT.security.md
  - AGENT.product.md
  - AGENT.ops-live.md
- tools/
  - generate_agents.ps1
  - agents_guard.ps1
- .github/workflows/
  - agents_guard.yml
- originals/
  - README.md
  - README.txt

## Usage (Windows-first)
Regenerate agents:
  pwsh -File tools\generate_agents.ps1

Run the local guard in strict mode:
  pwsh -File tools\agents_guard.ps1 --strict

## Usage on Linux/macOS
Install PowerShell manually if not preinstalled:

- Ubuntu/Debian (if apt works):
  sudo apt-get update && sudo apt-get install -y powershell
- Or portable install:
  wget https://github.com/PowerShell/PowerShell/releases/download/v7.4.5/powershell-7.4.5-linux-x64.tar.gz
  mkdir ~/powershell
  tar -xvf ./powershell-7.4.5-linux-x64.tar.gz -C ~/powershell
  ~/powershell/pwsh --version

Then run:
  pwsh -File tools/generate_agents.ps1
  pwsh -File tools/agents_guard.ps1 --strict

The CI workflow .github/workflows/agents_guard.yml will auto-regenerate and fail the build if any drift is detected.

## Edit Policy
- Do not edit AGENT.*.md directly.
- Edit docs/agents/AGENT.unified.md or docs/agents/agents.config.json, then regenerate.

## Notes
- ASCII-only to avoid PowerShell encoding issues.
