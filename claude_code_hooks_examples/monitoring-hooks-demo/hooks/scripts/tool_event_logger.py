#!/usr/bin/env python3
"""Example event logger used by the monitoring hooks demo."""

import argparse
import json
import os
import sys
from datetime import datetime, timezone


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--event", required=True)
    parser.add_argument(
        "--log-file",
        default=os.path.expanduser("~/.claude/observability/tool-events.log"),
    )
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

    print(f"[hooks-demo] Logged {record['event']} for {record['tool_name']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
