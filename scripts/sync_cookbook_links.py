#!/usr/bin/env python3
"""Generate a summary of Claude cookbook resources to streamline doc updates.

This script scans the local `claude-cookbooks/` directory and prints the top-level
sections with README URLs so maintainers can copy/paste fresh links into the generator docs.

Usage:
    python scripts/sync_cookbook_links.py
"""

from pathlib import Path
import json

COOKBOOK_ROOT = Path(__file__).resolve().parents[1] / "claude-cookbooks"
INDEX = {
    "capabilities": "capabilities/README.md",
    "tool_use": "tool_use/README.md",
    "claude_code_sdk": "claude_code_sdk/README.md",
    "skills": "skills/README.md",
    "extended_thinking": "extended_thinking/README.md",
    "finetuning": "finetuning/README.md",
    "observability": "observability/README.md",
    "multimodal": "multimodal/README.md",
    "third_party": "third_party/README.md",
}


def main() -> None:
    if not COOKBOOK_ROOT.exists():
        raise SystemExit("claude-cookbooks directory not found. Clone it alongside the generator repository.")

    summary = []
    for key, relative in INDEX.items():
        readme = COOKBOOK_ROOT / relative
        if readme.exists():
            url = f"https://github.com/anthropics/claude-cookbooks/blob/main/{relative}"
            summary.append({"section": key, "readme": str(readme.relative_to(COOKBOOK_ROOT)), "url": url})

    print(json.dumps({"cookbook_sections": summary}, indent=2))


if __name__ == "__main__":
    main()
