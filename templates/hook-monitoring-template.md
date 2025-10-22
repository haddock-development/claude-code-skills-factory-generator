# Hook Monitoring Bundle Template

Use this template when `Target_Platform` is `claude_code` and `Enable_Hook_Monitoring` is `yes`. It mirrors the patterns from [`claude-code-hooks-multi-agent-observability`](https://github.com/haddock-development/claude-code-hooks-multi-agent-observability) while keeping activation strictly opt-in.

## Directory Layout
```
hooks/
├── README.md                # Activation steps, security callouts, opt-in flow
├── monitoring_hooks.json    # Hook definitions loaded via /hooks
└── scripts/
    └── tool_event_logger.py # Optional helper executed by hooks
```

## README.md Snippet
````markdown
# Claude Code Monitoring Hooks (Optional)

These hooks log tool usage and relay events to the observability pipeline. They never enable themselves automatically.

## Enable
1. Review the configuration in `monitoring_hooks.json`.
2. In Claude Code, run `/hooks` and choose **Import hooks from file**.
3. Select `User settings` or `Project` storage as appropriate.
4. Paste the JSON and confirm.

## Disable
Open `/hooks`, locate the imported hooks, and delete them or switch storage to "None".

> **Security**: Hooks run with your credentials. Audit the scripts before enabling them.

For full instrumentation guidance, see the [multi-agent observability hooks repo](https://github.com/haddock-development/claude-code-hooks-multi-agent-observability).
````

## monitoring_hooks.json Example
```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash|Edit|Write|Task",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/hooks/scripts/tool_event_logger.py --event pre --log-file ~/.claude/observability/tool-events.log"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Bash|Edit|Write|Task",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/hooks/scripts/tool_event_logger.py --event post --log-file ~/.claude/observability/tool-events.log"
          }
        ]
      }
    ],
    "Notification": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/hooks/scripts/tool_event_logger.py --event notification --log-file ~/.claude/observability/tool-events.log"
          }
        ]
      }
    ]
  }
}
```

## tool_event_logger.py Skeleton
```python
#!/usr/bin/env python3
"""
Lightweight event logger for Claude Code hook monitoring.
Adapts snippets from the multi-agent observability repository.
"""

import argparse
import json
import os
import sys
from datetime import datetime, timezone

def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--event", required=True)
    parser.add_argument("--log-file", default=os.path.expanduser("~/.claude/observability/tool-events.log"))
    return parser.parse_args()

def main() -> int:
    args = parse_args()
    try:
        payload = json.load(sys.stdin)
    except json.JSONDecodeError:
        return 0

    record = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "event": args.event,
        "tool_name": payload.get("tool_name"),
        "tool_input": payload.get("tool_input"),
        "tool_response": payload.get("tool_response"),
    }

    os.makedirs(os.path.dirname(args.log_file), exist_ok=True)
    with open(args.log_file, "a", encoding="utf-8") as handle:
        json.dump(record, handle)
        handle.write("\n")

    # Surface key info back to Claude in transcript mode
    print(f"[hooks] Logged {args.event} for {record['tool_name']}")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
```

### Optional: Remote Forwarding
Extend the logger to POST to an HTTP endpoint or forward to the observability service from the repo. Always make remote calls opt-in and document credentials.
