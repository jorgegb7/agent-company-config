# OpenCode Agent Company

A ready-to-run OpenCode V2 configuration that turns OpenCode into a company of
31 selectable specialized agents (plus 3 hidden maintenance agents) with an
orchestrator "CEO" that delegates to six departments. Tuned for an OpenCode Go subscription plus OpenCode free models:
reasoning-heavy positions use Go models with the largest allowances, and free
models (Big Pickle, Muse Ember 1.1 Free) absorb high-volume, low-risk work.

## Departments

- **Software** (9): backend, frontend, data, devops-sre, qa, performance, code-reviewer, debugger, refactor
- **Games / 3D** (3): graphics, gameplay, asset-pipeline
- **Security** (2): security-auditor, compliance-officer
- **Hardware** (4): embedded, electronics, validation, sourcing
- **Design** (4): product, brand, content-strategy, technical-writer
- **Business** (3): product-manager, market-researcher, finance-analyst
- **Shared services** (3): explore, general, quick-fix

See `ORG_CHART.md` for the full chart with models, routing rules, and commands.

## Install

```sh
git clone https://github.com/jorgegb7/agent-company-config.git
cd agent-company-config
./install.sh
```

Then start `opencode` and run `/connect` to sign in with your OpenCode account.
Models follow your account (Go plan + free models), not the machine.

## What's included

- `opencode.jsonc` — default agent, models, permissions, commands
  (also overrides the built-in build/plan/explore/general agents)
- `opencode.json` — schema stub
- `agents/` — 27 agent definition files (orchestrator + departments)
- `ORG_CHART.md` — cheat sheet
- `install.sh` — installer

## What's deliberately NOT included

Credentials, session data, permission approvals, skills libraries, and plugin
artifacts. The skills-collection plugin reinstalls itself via the `plugins`
entry in `opencode.jsonc`.

## Requirements

OpenCode V2 (2.5+). No API keys needed: connect an OpenCode account, or edit
the `model` fields to point at any other provider you have.

Note: `opencode.jsonc` references the `opencode-skills-collection` npm plugin,
which OpenCode fetches on first run — review that package before relying on it.

## License

MIT — see [LICENSE](LICENSE).
