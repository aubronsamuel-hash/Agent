# AGENT.security.md
Owner: Sam
Date: 2025-09-11
Status: Active

## Scope
RBAC matrix; secrets policy; password policy; dependency checks; rate limiting; logging hygiene; data classification; threat modeling.

## Architecture
Service-boundary checks with RBAC, strong hashing, centralized allow-list CORS, dependency pinning.

## Conventions
Follow project-wide standards: Conventional Commits, ADRs for key decisions, RFC7807 errors, pagination and auth policies consistent with backend.

## Testing Matrix
Security smoke: rate limit, CORS deny from unknown, RBAC path coverage.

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
Security smoke: PS1\smoke.ps1 (extended) + tests\security\test_rate_limit.py

## Cross-Links
- AGENT.md
- AGENT.product.md
- AGENT.devops.md
- AGENT.security.md
- AGENT.ops-live.md

## Notes
This file is generated. Do not edit by hand; update docs/agents/AGENT.unified.md or docs/agents/agents.config.json and regenerate.
