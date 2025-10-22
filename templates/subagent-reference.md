# Subagents – Schnelleinstieg

- Subagents speichern in `.claude/agents/` (Projekt) oder `~/.claude/agents/` (User)
- YAML Frontmatter Felder: `name`, `description`, optional `tools`, `model`
- Tools weglassen => erbt alle Tools (inkl. MCP)
- CLI: `claude --agents '{"code-reviewer": {...}}'`
- `/agents` Kommando nutzen, um Agents zu erstellen/zu bearbeiten
- Best Practices: Fokus auf eine Aufgabe, klare Prompts, sensible Tools einschränken
- Siehe `claude_code_subagents_instructions/` für vollständige Guides
