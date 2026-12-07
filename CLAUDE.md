# athera-client-template

Template for `athera-client-<client>` repos: client profile, optional dedicated Odoo addons, website and apps (kit mixed layout).

## Stack
mixed (Odoo 20 addons / website / apps) — list exact versions here (runtime, framework, DB).

## Commands (the only ones you need)
| Task | Command |
|---|---|
| First setup | `make setup` |
| Run locally | `make dev` |
| Lint / format | `make lint` |
| Tests | `make test` |
| Build images | `make build` |
| Start / stop stack | `make up` / `make down` |

## Folder map
- `apps/` or `src/` — application code
- `infra/` — deploy scripts, Ansible, nginx/traefik config
- `docs/` — PROGRESS, DECISIONS, ARCHITECTURE
- `.github/workflows/` — ci.yml, deploy.yml

## Project-specific rules
- Athera platform rules: `~/work/athera/CLAUDE.md` and `athera-infra/docs/DECISIONS.md` (one shared Postgres, no per-project DB service, Odoo 20 only).
- Deploy = `deploy.yml` → forced command `athera-deploy <app> <tag>` on the VPS; set repo variable `APP` to enable.

## Environments
- Local: docker compose · Staging: `staging` branch → VPS staging · Production: tag `v*` → VPS prod (manual approval)
