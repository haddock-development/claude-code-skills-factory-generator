# Plugin Scaffold Template

Use this template when `Target_Platform` is `claude_code` and `Enable_Plugin_Scaffold` is `yes`. It mirrors the official Claude Code plugin structure so teams can install the skill as a plugin.

## Directory Layout
```
plugins/<skill-name>-plugin/
├── .claude-plugin/
│   ├── plugin.json
│   └── marketplace.json      # Optional stub for local distribution
├── commands/
│   └── <skill-command>.md    # Slash command that invokes the skill workflow
├── skills/
│   └── <skill-name>/
│       └── SKILL.md          # Optional copy or reference to main skill content
├── hooks/                    # Optional, reuse monitoring hooks if enabled
└── README.md                 # Plugin-specific instructions (optional)
```

## plugin.json Example
```json
{
  "name": "<skill-name>-plugin",
  "description": "Plugin wrapper for the <Skill Name> workflow",
  "version": "1.0.0",
  "author": {
    "name": "<Your Team>"
  },
  "commands": [
    "commands/<skill-command>.md"
  ],
  "skills": [
    "skills/<skill-name>"
  ],
  "hooks": [
    "hooks/hooks.json"
  ]
}
```

## marketplace.json Stub
```json
{
  "name": "local-<skill-name>-marketplace",
  "owner": {
    "name": "<Your Team>"
  },
  "plugins": [
    {
      "name": "<skill-name>-plugin",
      "source": "./<skill-name>-plugin",
      "description": "Local plugin for <Skill Name>"
    }
  ]
}
```

## Sample Command file (commands/<skill-command>.md)
```markdown
---
description: Run the <Skill Name> workflow instruction set
---

# /<skill-command>

Invoke the `<skill-name>` skill to perform the <summary>. If monitoring hooks are available, confirm they are active before running this command.
```

## README.md Snippet
```markdown
# <Skill Name> Plugin (Optional)

Install via:
1. `/plugin marketplace add ./plugins/<skill-name>-plugin/.claude-plugin/marketplace.json`
2. `/plugin install <skill-name>-plugin@local-<skill-name>-marketplace`

Restart Claude Code to load the command, then run `/<skill-command>`.
```

## SKILL.md Integration
Add under “Plugin Distribution (Optional)”:
```
## Plugin Distribution (Optional)
- `/plugin marketplace add ./plugins/<skill-name>-plugin/.claude-plugin/marketplace.json`
- `/plugin install <skill-name>-plugin@local-<skill-name>-marketplace`

Review plugin files before installation. Commands remain manual opt-in.
```
