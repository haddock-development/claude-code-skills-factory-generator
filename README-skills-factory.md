# Skills Factory Generator

A powerful meta-prompt system for automatically generating multiple Claude Skills with complete directory structures, validation, and browser-import ready ZIP packages.

## Overview

The Skills Factory Generator transforms simple variable inputs into production-ready Claude Skills, following all best practices from the official Claude Skills documentation. Each generated skill includes:

- **SKILL.md** – Claude-formatted skill with proper YAML frontmatter and navigation to supporting assets
- **Optional Python scripts** – Only when functionally necessary
- **Sample data** – Minimal CSV files for testing (1-3 rows)
- **Sample prompts** – Copy-paste ready invocation examples
- **Optional reference bundles** – Progressive-disclosure folders (`reference/`, `forms/`, `playbooks/`, `checklists/`) when the use case benefits from deeper guidance; medium and advanced skills automatically receive a workflow checklist
- **Optional evaluation scaffolds** – `evals/` JSON scenarios so teams can measure skill effectiveness
- **Optional monitoring hooks** – Claude Code hook configs, scripts, and documentation when hook monitoring is enabled for `claude_code` skills
- **Optional Slash Command guides** – Slash-command reference and playbooks when enabled for Claude Code
- **Optional plugin scaffolds** – Plugin manifests, commands, and marketplace stubs so Teams Fähigkeiten via `/plugin` installieren können
- **Optional Docker agent bundle** – Skill + scripts for orchestrating containerisierte Sub-Agenten
- **Optional Output Style bundle** – Beispiel-Styles und Referenznotizen, damit Teams Antworten konsistent formatieren können
- **Optional Getting Started notebook** – Schnellstart-Notebook für lokale Experimente
- **Optional Agent Skills notes** – Referenz für das Erstellen und Validieren eigener Agent Skills
- **Optional MCP server notes** – Anleitung zum Einbinden von Model Context Protocol Servern
- **Optional MCP server builder notes** – Best Practices zum Entwickeln eigener MCP Server
- **Optional Subagent notes** – Quick reference für das Anlegen von Subagents
- **Optional Troubleshooting notes** – Schnelle Hilfe bei Installations- und Performance-Problemen
- **Optional GitLab CI bundle** – Beispiel-Jobs und Hinweise für GitLab-Pipelines
- **Optional GitHub Actions bundle** – Beispiel-Jobs und Hinweise für GitHub-Pipelines
- **Optional Headless bundle** – CLI/Headless Skripte und Notizen
- **ZIP packages** – Browser-import ready for Claude.ai

## Quick Start

### 1. Using the Generator

Copy the entire `skills-factory-generator-prompt.md` file into Claude, then add your variables at the end:

```
VARIABLES:
- Business_Domain: Marketing
- Target_Use_Cases: Social media content, campaign analysis
- Number_of_Skills: 2
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_browser
- Generation_Profile: custom
- Enable_Hook_Monitoring: no
- Enable_Slash_Command_Hints: no
- Enable_Plugin_Scaffold: no
- Enable_Docker_Agent_Bundle: no
- Enable_Subagent_Notes: no
- Enable_Troubleshooting_Notes: no
- Enable_GitLab_CI_Bundle: no
- Enable_GitHub_Actions_Bundle: no
- Enable_Headless_Mode_Bundle: no
- Enable_Output_Style_Bundle: no
- Enable_Agent_Skills_Notes: no
- Enable_MCP_Server_Notes: no
- Enable_Skill_Database_Notes: no
```

Set the monitoring, slash-command, plugin, docker-agent, headless, getting-started, output-style, agent-skills, mcp-server, mcp-server-builder, skill-database, subagent, troubleshooting, GitLab, or GitHub flags zu `yes` only when targeting Claude Code and you want those optional bundles included. Falls Flags offen bleiben, fragt der Generator sie der Reihe nach ab; du kannst also einfach mit `custom` starten und interaktiv entscheiden. Die `Generation_Profile` Variable kann ansonsten sinnvolle Defaults setzen (siehe unten).

### 2. What You Get

For each skill generated, you'll receive:

```
/your-skill-name/
├── SKILL.md                    (Main skill file with proper YAML)
├── scripts/
│   └── optional_function.py    (Only if complexity requires it)
├── data/
│   └── sample_data.csv         (1-3 rows of test data)
├── examples/
│   └── sample_prompt.md        (Copy-paste ready invocation)
├── reference/                  (Current method + legacy guidance)
├── forms/                      (Validation & collaboration templates)
├── playbooks/                  (Optional rollback/incident steps)
├── checklists/                 (Workflow and validation checklists)
├── evals/                      (Evaluation scenarios)
├── hooks/                      (Claude Code monitoring hooks, optional)
├── docker-agents/              (Docker sub-agent bundle, optional)
├── reference/slash-commands.md (Slash command catalog, optional)
├── plugins/                    (Plugin scaffold, optional)
├── reference/subagents-notes.md (Subagent guidance, optional)
├── reference/troubleshooting-notes.md (Troubleshooting quick reference, optional)
└── your-skill-name.zip         (Browser-import ready)
```

Medium and advanced skills always include a workflow checklist inside `checklists/`, and every skill ships with a validation update form that the SKILL.md references in its Validation Loop section.

Each skill also surfaces a “Current Method & Old Patterns” subsection in SKILL.md with deeper background captured in `reference/legacy-patterns.md` (or a domain-appropriate name) to keep guidance evergreen. Evaluation scenarios in `evals/` give teams lightweight regression tests sie can adapt as the skill evolves. When hook monitoring is enabled for Claude Code, the generated `hooks/` directory ships ready-to-review configs plus activation instructions so teams can opt in deliberately. Slash-command guides (when requested) catalogue `/` workflows so users can trigger setup, cleanup, or automation from inside Claude Code. Plugin scaffolds let teams package the skill as a Claude Code plugin with minimal manual setup. Wenn das Docker-Agent-Bundle aktiviert ist, liefert `docker-agents/` das Orchestrator-Skill samt Helper-Skripten. Optional enthaltene Referenzen (`reference/agent-skills-notes.md`, `reference/mcp-server-notes.md`, `reference/mcp-server-builder-notes.md`, `reference/subagents-notes.md`, `reference/troubleshooting-notes.md`) bieten Schnellzugriffe auf Skill-, MCP-, Builder-, Subagent- und Troubleshooting-Anleitungen.

### 3. Import to Claude.ai

Simply drag and drop the `.zip` file into Claude.ai Settings > Features to import the skill.

## Features

### 🎯 Smart Variable System

- **Business_Domain**: Marketing, HR, Finance, E-Commerce, Healthcare, etc.
- **Target_Use_Cases**: Specific applications you need
- **Number_of_Skills**: Generate 1-50+ skills in one batch
- **Overlap_Preference**: Skills can overlap or be mutually exclusive
- **Complexity_Level**: minimal, medium, or advanced Python integration
- **Target_Platform**: claude_code, claude_api, or claude_browser

### 📝 Strict Quality Standards

- **kebab-case enforcement**: All skill names automatically converted to proper format
- **YAML validation**: Frontmatter checked for syntax and completeness
- **Progressive disclosure**: Skills follow Claude's best practices
- **Size optimization**: SKILL.md limited to 500 lines for performance
- **Pattern injection**: Every sample prompt uses proper invocation format
- **Validation loops**: SKILL.md instructs how to run validators and log results via generated forms
- **Evaluation scaffolds**: JSON scenarios shipped with each skill support measurement and regression testing
- **Optional monitoring hooks**: Claude Code hook bundles include README guidance, security notes, and SKILL.md opt-in instructions
- **Slash command hints**: Optional reference and playbook files document combined `/` workflows for Claude Code practitioners
- **Plugin scaffolds**: Optional plugin directories include manifests, starter commands, and marketplace stubs for easy distribution

### 🔍 Comprehensive Validation

Use the included validator to ensure quality:

```bash
# Validate single skill
python scripts/factory_validator.py skills/your-skill

# Validate batch of skills
python scripts/factory_validator.py --batch generated-skills/
```

### 📚 Domain Templates

Pre-built templates for common business domains:

- **Marketing**: Content creation, campaign analysis, brand management
- **HR**: Recruitment, performance reviews, employee communications
- **Finance**: Reporting, expense processing, dashboard creation
- **E-Commerce**: Product descriptions, customer support, inventory management
- **Healthcare**: Patient education, clinical documentation, admin tasks

The generator uses these patterns to seed domain-specific reference files (for example, `reference/marketing-guidelines.md` or `reference/finance-controls.md`) and links to them from each SKILL.

## Examples

### Example 1: Marketing Skills

**Input Variables:**
```
VARIABLES:
- Business_Domain: Marketing
- Target_Use_Cases: Social media content, email campaigns
- Number_of_Skills: 2
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_browser
```

**Generated Skills:**
- `social-media-content-creator/`
- `email-campaign-analyzer/`

### Example 2: HR Skills

**Input Variables:**
```
VARIABLES:
- Business_Domain: HR
- Target_Use_Cases: Recruitment, performance management
- Number_of_Skills: 3
- Overlap_Preference: overlapping
- Complexity_Level: minimal
- Target_Platform: claude_code
```

**Generated Skills:**
- `job-description-optimizer/`
- `performance-review-generator/`
- `employee-onboarding-assistant/`

### Example 3: Finance Skills

**Input Variables:**
```
VARIABLES:
- Business_Domain: Finance
- Target_Use_Cases: Expense reporting, dashboard creation
- Number_of_Skills: 1
- Overlap_Preference: mutually_exclusive
- Complexity_Level: advanced
- Target_Platform: claude_api
```

**Generated Skills:**
- `expense-report-processor/` (with Python automation scripts)

## File Structure

```
skills-factory-generator/
├── skills-factory-generator-prompt.md    # Main generator prompt
├── scripts/
│   └── factory_validator.py              # Enhanced validation script
├── templates/
│   └── domain-templates.md               # Business domain templates
├── README-skills-factory.md              # This documentation
└── CLAUDE.md                            # Project guidance for Claude
```

## Validation Features

The enhanced validator includes:

- ✅ **kebab-case naming validation**
- ✅ **YAML frontmatter syntax checking**
- ✅ **Description quality verification** (what + when)
- ✅ **File size limits** (SKILL.md < 500 lines)
- ✅ **Sample data limits** (CSV 1-3 rows max)
- ✅ **Sample prompt format checking**
- ✅ **ZIP content validation**
- ✅ **Python script necessity validation**

## Best Practices

### For Variable Selection

1. **Be Specific with Use Cases**: Instead of "general tasks," use "inventory reporting, customer segmentation"
2. **Choose Appropriate Complexity**: Start with minimal complexity, increase only if needed
3. **Plan for Overlap**: Use "mutually_exclusive" for distinct capabilities, "overlapping" for complementary skills
4. **Consider Your Platform**: claude_browser for individuals, claude_api for organizations, claude_code for developers

### For Skill Usage

1. **Test Sample Prompts**: Always test the generated sample_prompt.md examples
2. **Customize as Needed**: Generated skills are templates - customize for your specific needs
3. **Validate Before Deployment**: Use the validator script before importing to production
4. **Monitor Performance**: Track skill usage and effectiveness

### For Batch Generation

1. **Start Small**: Test with 1-2 skills before generating large batches
2. **Review Output**: Check generated skills for quality and relevance
3. **Iterate Variables**: Adjust variables based on initial results
4. **Organize by Domain**: Keep skills organized by business domain for easier management

## Troubleshooting

### Common Issues

**Skill names not in kebab-case**
- The generator automatically converts names to kebab-case
- Validation will catch any naming issues

**ZIP files not importing**
- Ensure ZIP contains proper directory structure
- Check that SKILL.md is in the root of the ZIP
- Validate using the factory_validator.py script

**Skills not triggering in Claude**
- Check description quality - must include "what" AND "when"
- Ensure description includes relevant keywords
- Test with sample_prompt.md examples

**Python scripts not working**
- Verify complexity level is set appropriately
- Check that scripts are only included when necessary
- Test scripts in your environment before deployment

### Getting Help

1. **Check Validation Output**: Run the validator for detailed error messages
2. **Review Sample Prompts**: Ensure invocation format matches pattern injection requirements
3. **Consult Domain Templates**: Use provided templates as reference for quality standards
4. **Test with Minimal Variables**: Start simple and add complexity gradually

## Advanced Usage

### Custom Domain Templates

Create your own domain templates by extending `templates/domain-templates.md`:

```markdown
#### Your Custom Skill
name: your-custom-skill
description: [Specific description with what AND when]
Core Capabilities:
- [List of main capabilities]
Complexity Levels:
- Minimal: [Basic functionality]
- Medium: [Added automation]
- Advanced: [Full automation]
```

### Hook Monitoring Templates

When you need Claude Code observability, start from `templates/hook-monitoring-template.md`. It mirrors the monitoring patterns from the multi-agent observability hooks repo and ensures generated skills ship with opt-in instructions, reviewed configs, and safe helper scripts.

See `claude_code_hooks_examples/monitoring-hooks-demo/` for a concrete bundle (JSON, README, helper script) that matches the generated structure.

### Slash Command Templates

Enable `Enable_Slash_Command_Hints` to bundle curated `/` workflows. Use `templates/slash-command-template.md` so the generator copies best practices for documenting commands, checklists, and optional runbooks.

See `claude_code_slash_commands_examples/` for a sample output (`deployment-slash-command-guide/`) that demonstrates how the references, forms, and checklists fit together.

### Plugin Templates

Enable `Enable_Plugin_Scaffold` to emit a plugin skeleton. Start from `templates/plugin-template.md`, and check `claude_code_hooks_examples/monitoring-hooks-demo/plugins/` for an example manifest, command file, marketplace stub, and skill linkage.

See `claude_code_plugins_examples/plugin-marketplace-demo/` for a marketplace stub that consumes the scaffold.

Zusätzliche Plugin-Dokumentation findest du gesammelt in `claude_code_plugins_instructions/`.

Generator output should include:
- `plugins/<skill-name>-plugin/.claude-plugin/plugin.json` mit den Skill- und Command-Verweisen
- `plugins/<skill-name>-plugin/.claude-plugin/marketplace.json` als lokaler Marketplace-Stub
- Mindestens eine Datei unter `plugins/<skill-name>-plugin/commands/` mit YAML-Frontmatter, die das Workflow-Kommando beschreibt
- `plugins/<skill-name>-plugin/skills/<skill-name>/SKILL.md` (Kopie oder Symlink auf das Haupt-SKILL.md)
- Optional `plugins/<skill-name>-plugin/hooks/` wenn Monitoring aktiviert ist
- Ein `README.md`, das `/plugin marketplace add` und `/plugin install` dokumentiert

### Subagent Templates & Instructions

Anleitungen findest du in `claude_code_subagents_instructions/`. Eigene Agent-Konfigurationen kannst du in `claude_code_subagents_examples/` hinzufügen.

Enable `Enable_Subagent_Notes` to bundle `reference/subagents-notes.md` (aus `templates/subagent-reference.md`). Passe den Inhalt an:
- Empfohlene Subagents (Name, Rolle, optionale Tools/Modelle)
- Schritte zum Anlegen via `/agents` sowie Bearbeiten von `.claude/agents/*.json`
- Sicherheits-Hinweise (Tool-Zugriff einschränken, sensible Daten schützen, inaktive Agents archivieren)
- Links zu tieferen Guides (`claude_code_subagents_instructions/`, relevante Beispiele)

### Output Style Templates

Author custom output styles with the docs in `claude_code_output_styles_instructions/`. The sample style under `claude_code_output_styles_examples/tts-audio-summary-style/` shows how to package a markdown style file.

Enable `Enable_Output_Style_Bundle` when you want the generator to ship an `output-styles/` directory plus `reference/output-style-notes.md` (sourced from `templates/output-style-reference.md`). Document how to import styles via `/output-style` or by copying files into `~/.claude/output-styles`.

### Agent Skills Reference

Wähle `Enable_Agent_Skills_Notes`, wenn du eine kompakte Anleitung zum Erstellen eigener Agent Skills mitschicken möchtest. Die Inhalte werden aus `templates/agent-skills-reference.md` generiert, verweisen auf `claude_code_agent_skill_instructions/`, und nennen Beispiele unter `claude_code_agent_skill_examples/`. Ergänze die Referenz bei Bedarf um domainspezifische Tipps (z. B. Validierungs-Workflow, Packaging-Vorgaben).

### Scenario Profiles

Über `Generation_Profile` kannst du vorkonfigurierte Sets aktivieren:
- `governance`: Aktiviert standardmäßig Hook Monitoring, Troubleshooting, MCP Server Notes/Builder und verweist auf Cookbooks rund um Observability & Compliance.
- `data_science`: Schaltet Output Styles, Agent Skills Notes, Skill Database Notes frei und verlinkt z. B. RAG-Guides unter `claude-cookbooks/capabilities/`.
- `rapid_prototyping`: Bevorzugt Headless Mode + MCP Server Notes für schnelle Iteration.
- `custom`: Keine Automatismen; du setzt alle Flags manuell.

Explizit gesetzte Flags in der VARIABLES-Liste haben immer Vorrang vor Profilvorgaben. Dokumentiere das Profil in SKILL.md, damit Reviewer die Annahmen sehen.

### MCP Server Notes

Nutze `Enable_MCP_Server_Notes`, um einen Leitfaden für Model Context Protocol Server anzuhängen. Grundlage ist `templates/mcp-server-reference.md`, das auf `claude_code_mcp_server_instructions/` verweist und typische `.mcp.json`-Konfigurationen, Transports sowie Validierungsschritte (z. B. `claude mcp add`, `claude mcp list`) zusammenfasst. Ergänze projektspezifische Server oder Umgebungsvariablen bei Bedarf.

### MCP Server Builder Notes

Aktiviere `Enable_MCP_Server_Builder_Notes`, wenn Teams eigene MCP Server entwickeln sollen. Die Referenz (`templates/mcp-server-builder-reference.md`) fasst Tool-Contract-Best-Practices, Evaluationsskripte und Deploymentoptionen zusammen und verweist auf `claude_code_docker_mcp_server_builder_instructions/` für Docker-basierte Pipelines. Ergänze Hinweise zu Tests (z. B. `scripts/evaluation.py`) und Sicherheitsprüfungen.

### Cookbook Resources

Nutze die Materialien in `claude-cookbooks/`, wenn du weiterführende Beispiele oder Produktionsmuster benötigst. Hervorzuheben sind:
- `claude-cookbooks/capabilities/` – RAG, Klassifikation, Summarization.
- `claude-cookbooks/tool_use/` – Tool-Aufrufe, Memory-Demos, Evaluations.
- `claude-cookbooks/claude_code_sdk/` – Agent SDK Referenzen und Observability-Agents.
- `claude-cookbooks/skills/` – Umfangreiche Skill-Beispiele inkl. Daten und Assets.

Verlinke in SKILL.md unter „Current Method & Old Patterns“ oder „Supplementary Resources“ auf passende Cookbook-Abschnitte, damit Teams vertiefende Guides schnell finden.

### Docker Agent Bundle Templates

Use `templates/docker-agent-bundle.md` plus `claude_code_agent_skill_examples/docker-agents-orchestrator/` when enabling containerisierte Sub-Agenten.

### Docker Referenznotizen

Kondensierte Auszüge der Docker-Dokumentation finden sich unter:
- `docker/docker_ai_instructions/docker_compose/ai_models_with_compose.md`
- `docker/docker_mcp_toolkit_instructions/overview.md`
- `claude_code_docker_mcp_server_instructions/overview.md`
- `claude_code_docker_mcp_server_instructions/management.md`
- `docker/docker_model_runner_instructions/model_runner_notes.md`
- `templates/getting-started-notebook.ipynb`
- `scripts/sync_cookbook_links.py` – Hilfsskript, das aktuelle Cookbook-Sektionen (JSON) ausgibt, um Docs up to date zu halten
- `claude-cookbooks/` – Erweiterte Beispiele, Notebook-Guides und Integrationsrezepte

### GitLab CI/CD Templates

Nutze `templates/gitlab-ci-reference.md` und `claude_code_gitlab_ci_cd_examples/` für CI-Beispiele; ausführliche Docs unter `claude_code_gitlab_ci_cd_instructions/`.

### GitHub Actions Templates

Nutze `templates/github-actions-reference.md` und `claude_code_github_actions_examples/`; vollständige Anleitung in `claude_code_github_actions_instructions/`.

### Headless Mode Templates

Nutze `templates/headless-mode-reference.md` und `claude_code_headless_mode_examples/`; Details siehe `claude_code_heatless_mode_instructions/`.

### Troubleshooting Notes

Siehe `claude_code_troubleshooting_instructions/` für kondensierte FAQs rund um Installation, Berechtigungen und Performance.

### Integration with Existing Systems

1. **API Integration**: Use claude_api platform for automated skill deployment
2. **Version Control**: Store generated skills in git repositories
3. **CI/CD Pipeline**: Automate validation and deployment processes
4. **Team Sharing**: Distribute ZIP files to team members for consistent skill usage

## Contributing

To improve the Skills Factory Generator:

1. **Test Extensively**: Validate with different domains and complexity levels
2. **Report Issues**: Document any problems with specific variable combinations
3. **Suggest Templates**: Contribute domain-specific templates for business areas
4. **Share Examples**: Provide successful variable combinations and use cases

## License

This project follows the same license as the original Claude Skills examples repository. Please ensure compliance with Claude's terms of service when using generated skills in production environments.

---

**Generated with the Meta-Prompting technique - this documentation and the generator itself were created using the same principles of pattern injection, variable templating, and progressive disclosure that the generator produces.**
