# Slash Command Bundle Template

Use this template when `Target_Platform` is `claude_code` and `Enable_Slash_Command_Hints` is `yes`. It helps authors package curated Slash-Command guidance alongside the generated skill. Keep commands optional and clearly explain the context in which each command should run.

## Recommended Files
```
reference/slash-commands.md
forms/slash-command-playbook.md
checklists/slash-command-runbook.md (optional)
```

## reference/slash-commands.md Skeleton
```markdown
# Slash Command Catalog (Optional)

These commands streamline common tasks when working with this skill in Claude Code. They never run automatically—use them when you need to trigger the related workflow.

## Hook & Monitoring Setup
- `/hooks` → Import `hooks/monitoring_hooks.json` (if monitoring is enabled)
- `/hooks --storage project` → Apply hooks only to this repo

## Context & Cleanup
- `/compact --keep-last 30` → Reduce transcript length while keeping recent steps
- `/tasks stop-all` → Cancel active subagents before starting a new run

## Deployment Checks
- `/tasks create deploy-verification` → Launch subagent workflow (see SKILL.md for payload)
- `/logs tail --last 200` → Stream recent CLI output (requires custom hook)

> **Note:** Always review command output before proceeding to the next step.
```

## forms/slash-command-playbook.md Skeleton
```markdown
---
title: Slash Command Workflow Checklist
---

**Use this checklist when enabling monitoring and preparing a deployment audit.**

- [ ] Run `/hooks` and import `hooks/monitoring_hooks.json`
- [ ] Confirm hooks appear under User or Project storage
- [ ] Execute `/compact --keep-last 30` after hook setup
- [ ] Launch `/tasks create deploy-verification` with the payload from SKILL.md
- [ ] Review outputs and update `forms/validation-update.md`
```

## checklists/slash-command-runbook.md (Optional)
```markdown
# Reusable Slash Command Runbook

- [ ] `/hooks` → Confirm monitoring hooks are active
- [ ] `/compact --keep-last 30` → Maintain context
- [ ] `/tasks resume recent` → Continue the last verification task if it stalled
- [ ] `/tasks stop-all` → Clean up after verification
```

## Sample SKILL.md Paragraph
```
## Slash Commands & Shortcuts (Optional)
- `/hooks` → import monitoring hooks defined in `hooks/monitoring_hooks.json`
- `/compact --keep-last 30` → trim transcript before running verification
- `/tasks create deploy-verification` → launch the subagent audit workflow

See [reference/slash-commands.md](reference/slash-commands.md) and the checklist in `forms/slash-command-playbook.md` for detailed instructions.
```
