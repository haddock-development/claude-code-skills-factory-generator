---
title: Deployment Slash Command Playbook
---

Use this checklist whenever you prepare the deployment verification workflow with Slash Commands.

- [ ] `/hooks` → Import monitoring hooks from `hooks/monitoring_hooks.json`
- [ ] `/hooks list` → Confirm hooks are registered under Project storage
- [ ] `/compact --keep-last 30` → Reduce transcript size post-setup
- [ ] `/tasks create deploy-verification` → Launch verification subagent (fill payload per SKILL.md)
- [ ] `/tasks resume deploy-verification` → Re-run if the task paused before completion
- [ ] `/tasks stop deploy-verification` → Stop the subagent once checks pass
- [ ] Update `forms/validation-update.md` with outcomes and follow-up actions
