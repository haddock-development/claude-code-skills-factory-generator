# Repository Guidelines

## Project Structure & Module Organization
Central artifacts sit at the root: `skills-factory-generator-prompt.md` (Claude prompt), `README-skills-factory.md` (generator usage), and `CLAUDE.md` (guardrails). Example outputs live in `claude_code_agent_skill_examples/`, one directory per skill with `SKILL.md`, `data/`, `examples/`, optional `scripts/`. Authoring references stay in `claude_code_agent_skill_instructions/`, templates in `templates/`, und zusätzliche Bundles liegen unter `claude_code_hooks_examples/`, `claude_code_slash_commands_examples/`, `claude_code_plugins_examples/`, `claude_code_output_styles_examples/`, `claude_code_subagents_instructions/`, `claude_code_troubleshooting_instructions/`, `claude_code_docker_mcp_server_instructions/`, sowie den erweiterten Guides in `claude-cookbooks/`. Docker-spezifische Hinweise befinden sich im `docker/` Ordner.

## Skill Generation Workflow
1. Adjust variables in `skills-factory-generator-prompt.md`—including `Generation_Profile` (governance/data_science/rapid_prototyping) and optional `Enable_*` flags—and run them in Claude Code to produce skill folders. Profiles prefill sensible toggles, but explicit `yes/no` settings always win.
2. Review each `SKILL.md` and supporting assets for accuracy, tone, and Claude Code usability.
3. Run the validator, resolve issues, then zip the folder before testing imports.

## Build, Test, and Development Commands
Run all tooling with Python 3.11+. Key commands:
```bash
# Validate a single skill directory before exporting
python scripts/factory_validator.py path/to/skill-dir

# Batch-validate every skill under a folder
python scripts/factory_validator.py --batch generated-skills/

# Install validator dependencies (PyYAML) when setting up locally
python -m pip install pyyaml
```
Run the validator before every review to keep artefacts compliant.

## Coding Style & Naming Conventions
Python helpers in `scripts/` should follow PEP 8, use 4-space indentation, and include docstrings for public functions. Prefer descriptive, lowercase module names (`factory_validator.py`) and readable snake_case for functions. Skill directories must be kebab-case (`marketing-audit-suite`), `SKILL.md` files need YAML frontmatter with `name` and `description`, and sample prompts should demonstrate `invoke "<skill-name>"` inside fenced code blocks.

## Testing Guidelines
Treat the validator as the primary test harness; run it for each new skill, commit once it exits 0, and flag any failures in review notes. If you add Python logic to `scripts/`, include focused unit checks under `tests/` (create the folder as needed) and gate merges on `python -m pytest`. Keep sample CSV rows to three or fewer so automated checks stay fast.

## Commit & Pull Request Guidelines
Use imperative commit subjects that surface scope (`Add batch validator summaries`) and reserve bodies for essential context. Pull requests should summarise generated skills, include validator output, link tracking issues, and attach ZIPs or sample prompts. Screenshots of successful Claude imports help reviewers confirm the end-to-end flow.

## Skill Packaging Checklist
Before review, ensure each skill folder ships with `SKILL.md`, `examples/sample_prompt.md`, optional but valid `data/sample_data.csv`, and a matching ZIP. Confirm ZIP contents use forward slashes and mirror the directory layout so Claude import succeeds on the first try. If monitoring hooks are enabled for a Claude Code skill, include the `hooks/` directory with reviewed configs, scripts, and README guidance that references the observability repo. When slash-command hints are enabled, verify the generated reference/checklist files align with your command policies. If plugin scaffolds are enabled, ensure manifests, commands, and marketplace stubs are reviewed. Optional references such as `reference/agent-skills-notes.md`, `reference/mcp-server-notes.md`, `reference/mcp-server-builder-notes.md`, `reference/subagents-notes.md`, `reference/troubleshooting-notes.md`, sowie optionale `notebooks/getting_started.ipynb` sollten verlinkt werden. Ergänze bei Bedarf weiterführende Guides aus `claude-cookbooks/` (z. B. für RAG, Tool Use oder Evaluations). Wenn GitLab CI Bundles aktiviert sind, liegt das Material unter `gitlab-ci/` – unbedingt Pfade/Variablen im SKILL.md beschreiben; entsprechendes gilt für GitHub Actions Bundles (`github-actions/`).

## Hook Monitoring (Optional)
- Use the `Enable_Hook_Monitoring` variable only for Claude Code targets.
- Generated hooks mirror the patterns from the multi-agent observability project; review and edit `hooks/README.md` plus helper scripts before distributing.
- In SKILL.md, keep monitoring opt-in; instruct developers to run `/hooks` manually and explain how to disable instrumentation.

## Slash Command Hints (Optional)
- Set `Enable_Slash_Command_Hints` to `yes` for Claude Code skills that benefit from curated `/` workflows.
- Review generated `reference/slash-commands.md` and `forms/slash-command-playbook.md` to ensure commands align with your environment.
- SKILL.md should prompt users to opt in and remind them that Slash Commands are manual actions.

## Plugin Scaffold (Optional)
- Enable `Enable_Plugin_Scaffold` only for Claude Code skills that warrant plugin distribution.
- Audit the generated plugin manifest, command files, and marketplace stub before sharing.
- Required assets:
  - `plugins/<skill-name>-plugin/.claude-plugin/plugin.json` with command + skill entries
  - `plugins/<skill-name>-plugin/.claude-plugin/marketplace.json` stub for local installs
  - `plugins/<skill-name>-plugin/commands/<command>.md` with YAML frontmatter describing the workflow
  - `plugins/<skill-name>-plugin/skills/<skill-name>/SKILL.md` copy (or README pointer) to the primary skill content
  - Optional `plugins/<skill-name>-plugin/hooks/` when monitoring is bundled
  - Plugin README covering install/remove steps
- Document the `/plugin marketplace add` and `/plugin install` workflow in SKILL.md so adoption stays opt-in.

## Docker Agent Bundle (Optional)
- Aktivere `Enable_Docker_Agent_Bundle`, wenn Sub-Agenten als Container orchestriert werden sollen.
- Nutze `claude_code_agent_skill_examples/docker-agents-orchestrator/` als Referenz für Skripte und Compose-Vorlage.
- Verweise auf die Kurznotizen in `docker/docker_ai_instructions/docker_compose/ai_models_with_compose.md`, `docker/docker_mcp_toolkit_instructions/overview.md` und `docker/docker_model_runner_instructions/model_runner_notes.md` für weiterführende Hinweise.
- Weisen Sie in SKILL.md klar auf Sicherheitsaspekte (DOCKER_HOST, Ressourcenlimits) hin.

## Headless Mode Bundle (Optional)
- Flag: `Enable_Headless_Mode_Bundle`
- Nutzt `claude_code_headless_mode_examples/` und `templates/headless-mode-reference.md`
- SKILL.md sollte CLI-Beispiele erklären und auf `claude_code_heatless_mode_instructions/` verweisen

## Getting Started Notebook (Optional)
- Flag: `Enable_Getting_Started_Notebook`
- Kopiert `templates/getting-started-notebook.ipynb` nach `notebooks/getting_started.ipynb`
- Fülle Setup- und Beispielzellen; verlinke relevante `claude-cookbooks/` Notebook-Guides
- SKILL.md und sample_prompt sollten das Notebook erwähnen

## Output Style Bundle (Optional)
- Flag: `Enable_Output_Style_Bundle`
- Liefert `output-styles/` mit mindestens einem Style (`.md` mit YAML Frontmatter) plus `reference/output-style-notes.md` aus `templates/output-style-reference.md`
- Dokumentiere in SKILL.md, wie Teams die Styles per `/output-style`-Menü oder durch Kopieren nach `~/.claude/output-styles/` aktivieren und wann sie während des Workflows wechseln sollen

## MCP Server Notes (Optional)
- Flag: `Enable_MCP_Server_Notes`
- Generiert `reference/mcp-server-notes.md` (siehe `templates/mcp-server-reference.md`)
- Halte dort `.mcp.json`-Konfigurationen, benötigte Umgebungsvariablen und Validierungsschritte fest und verweise auf `claude_code_mcp_server_instructions/`
- SKILL.md sollte einen Abschnitt **MCP Servers (Optional)** enthalten und den Leitfaden referenzieren

## MCP Server Builder Notes (Optional)
- Flag: `Enable_MCP_Server_Builder_Notes`
- Generiert `reference/mcp-server-builder-notes.md` (siehe `templates/mcp-server-builder-reference.md`)
- Beschreibe Tool-Contracts, Evaluationsskripte und Deployment-Wege; verweise auf `claude_code_docker_mcp_server_builder_instructions/`
- SKILL.md sollte einen Abschnitt **MCP Server Builder (Optional)** enthalten und Build-/Teststrategie erläutern

## Agent Skills Notes (Optional)
- Flag: `Enable_Agent_Skills_Notes`
- Generiert `reference/agent-skills-notes.md` (siehe `templates/agent-skills-reference.md`)
- Ergänze typische Skill-Strukturen, Veröffentlichungs- und Validierungsschritte sowie Verweise auf `claude_code_agent_skill_instructions/` und `claude_code_agent_skill_examples/`
- SKILL.md sollte erklären, wann neue Skills erstellt werden sollen und wie die Referenz zu nutzen ist

## Subagent Notes (Optional)
- Flag: `Enable_Subagent_Notes`
- Generiert `reference/subagents-notes.md` (siehe `templates/subagent-reference.md`)
- Aktualisiere die Referenz mit:
  - Empfohlenen Subagents (Name, Aufgabenbereich, optionale Tools/Modelle)
  - `/agents` Schritt-für-Schritt (Anlegen, Importieren, Bearbeiten von `.claude/agents/*.json`)
  - Sicherheitsmaßnahmen (Tool-Zugriff begrenzen, sensible Daten schützen, alte Agents archivieren)
- SKILL.md sollte auf die Referenz verlinken, konkrete Subagent-Rollen nennen, und klarstellen, dass Aktivierung manuell erfolgt
- Weitere Details: `claude_code_subagents_instructions/`, Beispiele unter `claude_code_subagents_examples/`

## Troubleshooting Notes (Optional)
- Flag: `Enable_Troubleshooting_Notes`
- Generiert `reference/troubleshooting-notes.md` (siehe `templates/troubleshooting-reference.md`)
- SKILL.md sollte diese Referenz erwähnen und auf `claude_code_troubleshooting_instructions/`

## GitLab CI Bundle (Optional)
- Flag: `Enable_GitLab_CI_Bundle`
- Legt `gitlab-ci/claude-job.example.yml` plus `reference/gitlab-ci-notes.md` an
- Verweise auf `claude_code_gitlab_ci_cd_instructions/` und `claude_code_gitlab_ci_cd_examples/`

## GitHub Actions Bundle (Optional)
- Flag: `Enable_GitHub_Actions_Bundle`
- Stellt `github-actions/claude-workflow.example.yml` und `reference/github-actions-notes.md` bereit
- Verweise auf `claude_code_github_actions_instructions/` und `claude_code_github_actions_examples/`
