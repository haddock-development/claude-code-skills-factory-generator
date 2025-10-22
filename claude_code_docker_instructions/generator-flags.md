# Generator Flags & Bundles

Zusammenfassung der optionalen Flags in `skills-factory-generator-prompt.md`:

| Flag | Zweck | Output | Docs/Templates |
| --- | --- | --- | --- |
| `Enable_Hook_Monitoring` | Monitoring-Hooks bundeln | `hooks/` inkl. README & scripts | `templates/hook-monitoring-template.md`, `claude_code_hooks_examples/monitoring-hooks-demo/hooks/` |
| `Enable_Slash_Command_Hints` | Slash-Command Guides | `reference/slash-commands.md`, `forms/…`, `checklists/…` | `templates/slash-command-template.md`, `claude_code_slash_commands_examples/` |
| `Enable_Plugin_Scaffold` | Plugin Skeleton | `plugins/<skill>-plugin/…` | `templates/plugin-template.md`, `claude_code_plugins_examples/plugin-marketplace-demo/` |
| `Enable_Docker_Agent_Bundle` | Docker Sub-Agent Skill | `docker-agents/` mit Scripts/Templates | `templates/docker-agent-bundle.md`, `claude_code_agent_skill_examples/docker-agents-orchestrator/`, `claude_code_docker_instructions/docker-agent-orchestrator.md` |
| `Enable_GitLab_CI_Bundle` | GitLab CI/CD Beispiel | `gitlab-ci/` + Referenz | `templates/gitlab-ci-reference.md`, `claude_code_gitlab_ci_cd_examples/` |
| `Enable_GitHub_Actions_Bundle` | GitHub Actions Beispiel | `github-actions/` + Referenz | `templates/github-actions-reference.md`, `claude_code_github_actions_examples/` |
| `Enable_Headless_Mode_Bundle` | Headless/CLI Beispiele | `headless/` + Referenz | `templates/headless-mode-reference.md`, `claude_code_headless_mode_examples/` |
| `Enable_Subagent_Notes` | Subagent Kurzanleitung | `reference/subagents-notes.md` | `templates/subagent-reference.md`, `claude_code_subagents_instructions/` |
| `Enable_Troubleshooting_Notes` | Troubleshooting Kurzreferenz | `reference/troubleshooting-notes.md` | `templates/troubleshooting-reference.md`, `claude_code_troubleshooting_instructions/` |

Alle Bundles sind opt-in und sollten im SKILL.md als optionale Schritte beschrieben werden. EOF
