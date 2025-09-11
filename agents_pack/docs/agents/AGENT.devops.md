# AGENT.devops.md
Owner: Sam
Date: 2025-09-11
Status: Active

## Scope
Dockerfiles; Compose profiles; Caddy; GitHub Actions; environments; observability; releases; backups.

## Architecture
local/ci/staging/prod parity with compose profiles, Prometheus/Grafana/Loki stack, blue/green where feasible.

## Conventions
Follow project-wide standards: Conventional Commits, ADRs for key decisions, RFC7807 errors, pagination and auth policies consistent with backend.

## Testing Matrix
CI workflows lint/type/test/build; docker-smoke up minimal; obs-smoke config validation.

## Security
Apply RBAC matrix, secrets policy, password policy (argon2id preferred), rate limiting baseline, CORS restrictions, logs scrub PII.

## Observability
Expose Prometheus metrics where applicable, keep dashboards and alerts updated. Error budget burn alerts in place.

## Definition of Done (DoD)
- CI green from clean clone (backend, frontend, docker-smoke)
- Coverage: backend >= 80%, frontend >= 75% (raise per milestone)
- Security baseline verified (secrets, RBAC, deps, rate limiting)
- Observability updated (metrics + logs + dashboards/alerts where applicable)
- Docs/roadmap/ADR updated with VALIDATE: yes marker
- agents_guard --strict passes; no drift from template

## Checklists
- [ ] Implementation complete (code/config/scripts)
- [ ] Tests (unit + integration/e2e) added and passing
- [ ] Observability (metrics/logs/alerts) wired or confirmed
- [ ] Security review (RBAC, inputs, deps, rate limits)
- [ ] Docs (README, ADRs, STEP) updated
- [ ] CI workflows updated if needed
- [ ] Manual smoke executed and logged

## Commands
Up/Down: PS1\dev_up.ps1 / PS1\dev_down.ps1
Observability smoke: PS1\obs_smoke.ps1

## Cross-Links
- AGENT.md
- AGENT.product.md
- AGENT.devops.md
- AGENT.security.md
- AGENT.ops-live.md

## Notes
This file is generated. Do not edit by hand; update docs/agents/AGENT.unified.md or docs/agents/agents.config.json and regenerate.
