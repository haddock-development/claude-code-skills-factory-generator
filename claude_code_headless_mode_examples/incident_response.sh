#!/usr/bin/env bash
# Example: run Claude Code headless to triage an incident

incident="$1"
severity="${2:-medium}"

if [ -z "$incident" ]; then
  echo "Usage: $0 \"Incident description\" [severity]" >&2
  exit 1
fi

claude -p "Incident: $incident (Severity: $severity)" \
  --append-system-prompt "You are an SRE expert. Diagnose the issue, assess impact, and provide immediate action items." \
  --output-format json \
  --allowedTools "Bash,Read" \
  --verbose
