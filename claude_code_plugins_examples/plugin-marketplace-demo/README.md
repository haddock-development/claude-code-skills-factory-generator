# Plugin Marketplace Demo

This example marketplace references the deployment observability plugin scaffold found in `claude_code_hooks_examples/monitoring-hooks-demo/plugins/`.

## Use in Claude Code

1. `/plugin marketplace add ./claude_code_plugins_examples/plugin-marketplace-demo/.claude-plugin/marketplace.json`
2. `/plugin install deployment-observability-plugin@example-marketplace`

Restart Claude Code, then run `/deployment-observability` to confirm the command appears.
