# Claude Code Monitoring Hooks (Example)

This sample mirrors the observability hooks that the skills factory can generate when `Enable_Hook_Monitoring` is set to `yes`.

## Enable
1. Open Claude Code and run `/hooks`.
2. Choose **Import hooks from file** → paste the contents of `monitoring_hooks.json`.
3. Select **Project** storage so the hooks only apply to this repository.
4. Confirm the hooks appear in the list.

## Disable
- Re-open `/hooks`, locate the imported hooks, and delete them.
- Alternatively, switch storage to **None** to preserve the JSON for later.

## Notes
- Hooks run automatically with your credentials—review `scripts/tool_event_logger.py` before activating.
- Logs are written to `~/.claude/observability/tool-events.log`; adjust the path in the JSON if needed.
- For end-to-end observability, see the full project: https://github.com/haddock-development/claude-code-hooks-multi-agent-observability
