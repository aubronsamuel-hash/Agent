# AGENT.ops-live.md
Owner: Sam
Date: 2025-09-11
Status: Active

## Scope
Weekly planning; runbooks; incident handling; on-call; comms templates; SLO tracking.

## Architecture
RACI roles for incidents; status comms; postmortems with corrective actions and verification dates.

## Conventions
Follow project-wide standards: Conventional Commits, ADRs for key decisions, RFC7807 errors, pagination and auth policies consistent with backend.

## Testing Matrix
Ops review checklist and tabletop restore drills.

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
Ops review checklist: docs\ops\review_checklist.md

## Cross-Links
- AGENT.md
- AGENT.product.md
- AGENT.devops.md
- AGENT.security.md
- AGENT.ops-live.md

## Notes
This file is generated. Do not edit by hand; update docs/agents/AGENT.unified.md or docs/agents/agents.config.json and regenerate.
