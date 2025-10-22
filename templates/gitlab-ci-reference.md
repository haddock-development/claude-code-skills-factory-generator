# GitLab CI/CD Schnellstart

- Grundsetup: Claude-Container-Image in `.gitlab-ci.yml` nutzen
- Masked Variable `CLAUDE_API_KEY` setzen
- Minimaler Job:
  ```yaml
  claude_assistant_job:
    image: ghcr.io/anthropics/claude-code:latest
    script:
      - claude --non-interactive "<Task>"
  ```
- Optional: `/bin/gitlab-mcp-server` starten und MCP Tool `mcp__gitlab` erlauben
- Weitere Beispiele siehe `claude_code_gitlab_ci_cd_instructions/`
