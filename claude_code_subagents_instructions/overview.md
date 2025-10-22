# Subagents Überblick

- Was sind Subagents, Vorteile (Kontext, Spezialisierung, Wiederverwendung, flexible Permissions)
- Erstellung über `/agents` Interface (Projekt-/User-Level)
- Ablageorte: `.claude/agents/` (Projekt), `~/.claude/agents/` (User)
- Datei format mit YAML Frontmatter (`name`, `description`, `tools`, `model`)
- CLI: `claude --agents '{ ... }'`
- Best Practices: fokussierte Rollen, detaillierte Prompts, limitierte Tools, Versionskontrolle
