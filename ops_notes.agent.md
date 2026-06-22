---
description: "Operational notes and defaults for agent auto-start and trigger behavior; human-editable guidance for maintainers."
name: ops-notes
---

# Operational notes

- These agent manifests are created to make the full dev-firm agent fleet available.
- Auto-start preference: agents are intended to be available (idle) for Copilot sessions. To change behavior, update AGENTS.md or per-agent files.
- Workflow: merge copilot-setup-steps.yml to default branch to preinstall toolchains used by agents.
