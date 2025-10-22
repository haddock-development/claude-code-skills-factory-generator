# Reusable Slash Command Runbook

- [ ] `/hooks` → Ensure monitoring hooks are active (Project storage)
- [ ] `/compact --keep-last 30` → Trim context before verification
- [ ] `/tasks create deploy-verification` → Start the verification task if not running
- [ ] `/tasks resume deploy-verification` → Resume if the task was paused
- [ ] `/tasks stop deploy-verification` → Stop once verifications succeed
- [ ] `/hooks` → Remove hooks when observability is no longer needed
