# Agent Company — Org Chart & Cheat Sheet
34 agents · 6 departments · OpenCode Go + free models · orchestrator-first

```
ORCHESTRATOR (CEO) · glm-5.3#high — delegates only; never edits/shells/browses
│
├─ build  (fallback primary)  · glm-5.3#high
├─ plan   (read-only primary) · kimi-k3.1-pro#high
│
├── SOFTWARE
│   ├─ backend-engineer      · glm-5.3#high        APIs, services, DBs
│   ├─ frontend-engineer     · qwen3.7-plus        UI, state, a11y
│   ├─ data-engineer         · hy4-flash#high      pipelines, schemas
│   ├─ devops-sre            · step-5#high         CI/CD, IaC, reliability
│   ├─ qa-engineer           · glm-5.3-flash#high  tests + runs suite
│   ├─ performance-engineer  · kimi-k3.1-pro#high  profiling, complexity
│   ├─ code-reviewer         · kimi-k3.1-pro#high  read-only review
│   ├─ debugger              · hy4-flash#high       root-cause analysis
│   └─ refactor-engineer     · step-5#high          behavior-preserving
│
├── GAMES / 3D
│   ├─ graphics-engineer       · glm-5.3#high         pipelines, shaders, GPU
│   ├─ gameplay-engineer       · step-5#high          physics, loop, ECS
│   └─ asset-pipeline-engineer · glm-5.3-flash#high   glTF/USD, LODs, procgen
│
├── SECURITY
│   ├─ security-auditor    · qwen4-max#xhigh      vulns, secrets, deps
│   └─ compliance-officer  · qwen3.8-flash#xhigh  regulatory, licensing
│
├── HARDWARE
│   ├─ embedded-engineer     · kimi-k3.1-pro#high   firmware, drivers, MCU
│   ├─ electronics-engineer   · qwen3.8-flash#xhigh   schematics, power, vision
│   ├─ validation-engineer   · step-5#high           bring-up, bench tests
│   └─ sourcing-analyst      · glm-5.3-flash#high    BOM, suppliers, risk
│
├── DESIGN
│   ├─ product-designer   · qwen3.7-plus          UX flows, wireframes
│   ├─ brand-designer     · qwen3.8-flash#xhigh  identity, palette, type
│   ├─ content-strategist · big-pickle (FREE)     copy, microcopy
│   └─ technical-writer   · big-pickle (FREE)     docs, READMEs
│
├── BUSINESS
│   ├─ product-manager    · glm-5.3#high          PRDs, prioritization
│   ├─ market-researcher  · glm-5.3-flash#high    competitors, pricing (cited)
│   └─ finance-analyst    · kimi-k3.1-pro#high   unit economics, scenarios
│
└── SHARED SERVICES
    ├─ explore   · muse-ember-1.1-free (FREE)  read-only discovery
    ├─ general   · mimo-v2.6-flash             multi-step utility
    └─ quick-fix · big-pickle (FREE)           tiny edits, 10 steps
```

## Orchestrator-enforced rules

- Every code change → `software/code-reviewer` before done
- Latency/memory/GPU/cost budgets → `software/performance-engineer`
- Auth, payments, secrets, untrusted input → `security/security-auditor`
- Regulatory or licensing → `security/compliance-officer`
- Smallest useful team; one department leads; cross-boundary work launches in parallel
- No recursion: workers can never launch the orchestrator; subagent depth = 1

## Commands

- `/task <request>` — routes any request through the CEO
- `/review <target>` — reviewer + auditor pass through the CEO
- `/research <topic>` — (work_organization project) business researchers

## Prompting

Describe the OUTCOME, not the department ("make this render at 60fps on mid-range phones") — the orchestrator routes by position descriptions. Naming a position explicitly also works when you want to force a specific pass.

## Moving to another computer (export/import)

Transferable (copy these to the same paths on the new machine):
1. `~/.config/opencode/opencode.jsonc` and `~/.config/opencode/opencode.json`
2. `~/.config/opencode/agents/` — the whole folder (all departments + orchestrator)

Not machine-bound:
- Go + free models follow your OpenCode ACCOUNT, not the computer — just run `/connect` and sign in on the new machine.
- The `opencode-skills-collection` plugin reinstalls itself from the `plugins` entry.

Does NOT transfer (and doesn't need to):
- Sign-in credentials (run `/connect` again), saved permission approvals, session history, snapshots/worktrees.

Project-local configs (`opencode.json` inside each project) travel with those project folders automatically.
