# Slash Command Catalog (Optional)

These `/` commands support the deployment observability workflow. Run them inside Claude Code when prompted by the skill.

## Monitoring Setup
- `/hooks` → Import `hooks/monitoring_hooks.json` (choose *Project* storage to scope to this repo)
- `/hooks list` → Verify monitoring hooks are active

## Context Management
- `/compact --keep-last 30` → Trim transcript after hook activation
- `/tasks stop-all` → Clear pending subagents before starting verification

## Verification Workflow
- `/tasks create deploy-verification` → Launch the verification subagent (payload in SKILL.md)
- `/tasks resume deploy-verification` → Continue a paused verification task

## Cleanup
- `/tasks stop deploy-verification` → Stop the verification subagent after checks pass
- `/hooks` → Remove monitoring hooks if no longer needed

> Always confirm command output before moving to the next step.
