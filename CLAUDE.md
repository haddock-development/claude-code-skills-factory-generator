# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repo Contains

This is a **Skills Factory Generator** - a meta-prompt system for automatically generating multiple production-ready Claude Skills with complete directory structures, validation, and browser-import ready packages.

### Core Components

- `skills-factory-generator-prompt.md` – The main meta-prompt (41KB) that generates complete Claude skills
- `scripts/factory_validator.py` – Enhanced validation script for post-generation quality assurance
- `scripts/sync_cookbook_links.py` – Utility to keep documentation links current
- `templates/` – Scaffolding templates for optional bundles (hooks, plugins, CI/CD, etc.)
- `claude-cookbooks/` – Advanced notebooks, integration guides, and production patterns
- `claude_code_skill_database/` – Plugin-ready skill database with 20+ example skills

### Documentation & Examples

Comprehensive instruction sets in `claude_code_*_instructions/` and `claude_code_*_examples/` directories covering:
- Hooks monitoring, slash commands, plugin development
- Docker orchestration, MCP servers, subagents
- Output styles, CI/CD integration (GitLab/GitHub)
- Headless mode, troubleshooting, agent skills

## Primary Workflow

### 1. Generate Skills

Copy the entire `skills-factory-generator-prompt.md` into a Claude session and set variables at the end:

```bash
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
# ... other optional flags
```

**Generation Profiles** (`Generation_Profile` variable):
- `governance`: Enables Hook Monitoring, Troubleshooting, MCP Server notes, observability features
- `data_science`: Enables Output Styles, Agent Skills Notes, Skill Database Notes, RAG guides
- `rapid_prototyping`: Enables Headless Mode + MCP Server Notes for quick iteration
- `custom`: No automatic features - set all flags manually

For jede Option, die nach Profil-Anwendung offen bleibt, fragt Claude Code dich nacheinander (Hook Monitoring → … → GitHub Actions), ob du sie aktivieren möchtest. Einfach mit `custom` starten, wenn du komplett interaktiv entscheiden willst.

### 2. Validate Generated Skills

```bash
# Validate single skill
python scripts/factory_validator.py path/to/skill

# Batch validate multiple skills
python scripts/factory_validator.py --batch generated-skills/

# Install dependencies if needed
python -m pip install pyyaml
```

The validator checks:
- ✅ kebab-case naming conventions
- ✅ YAML frontmatter syntax and completeness
- ✅ Description quality (what + when)
- ✅ File size limits (SKILL.md < 500 lines)
- ✅ Sample data limits (CSV 1-3 rows max)
- ✅ Sample prompt format validation
- ✅ ZIP content validation
- ✅ Python script necessity validation

### 3. Package and Import

After validation passes:
1. Zip the skill directory (maintaining forward slashes)
2. Import to Claude.ai via Settings > Features
3. Test with provided sample prompts

## Key Commands

```bash
# Primary validation commands
python scripts/factory_validator.py path/to/skill-dir
python scripts/factory_validator.py --batch generated-skills/

# Update documentation links
python scripts/sync_cookbook_links.py

# Search patterns (prefer rg over grep)
rg pattern
rg "yaml_frontmatter" scripts/
```

## Architecture Overview

### Skill Generation Process

The meta-prompt operates in phases:
1. **Input Processing**: Parses variables, converts concepts to kebab-case
2. **Domain Analysis**: Maps business domain to appropriate templates and patterns
3. **Asset Generation**: Creates SKILL.md, supporting files, optional bundles
4. **Validation Integration**: Builds in validation loops and evaluation scenarios
5. **Packaging**: Generates browser-import ready ZIP files

### Optional Bundle System

Skills can include optional bundles based on flags:

| Bundle | Flag | Output | Activation |
|---|---|---|---|
| Hook monitoring | `Enable_Hook_Monitoring` | `hooks/` config + scripts | `/hooks` |
| Slash commands | `Enable_Slash_Command_Hints` | `reference/slash-commands.md` | Manual `/` usage |
| Plugin scaffold | `Enable_Plugin_Scaffold` | `plugins/<skill>/.claude-plugin/` | `/plugin marketplace add` |
| Docker agents | `Enable_Docker_Agent_Bundle` | `docker-agents/` + scripts | Docker compose |
| Output styles | `Enable_Output_Style_Bundle` | `output-styles/` markdown | `/output-style` |
| MCP server notes | `Enable_MCP_Server_Notes` | `reference/mcp-server-notes.md` | `claude mcp add` |
| Agent skills | `Enable_Agent_Skills_Notes` | `reference/agent-skills-notes.md` | Skill creation |
| GitLab CI | `Enable_GitLab_CI_Bundle` | `gitlab-ci/` examples | GitLab pipeline |
| GitHub Actions | `Enable_GitHub_Actions_Bundle` | `github-actions/` examples | GitHub workflow |

### File Structure Standards

Generated skills follow this structure:
```
skill-name/
├── SKILL.md                    # Main skill with YAML frontmatter
├── examples/sample_prompt.md   # Ready-to-use invocation examples
├── data/sample_data.csv        # Test data (1-3 rows max)
├── scripts/optional_function.py # Only when functionally necessary
├── reference/                  # Domain-specific guidance
├── forms/                      # Collaboration templates
├── checklists/                 # Workflow validation
├── evals/                      # JSON evaluation scenarios
├── hooks/                      # Claude Code monitoring (optional)
├── plugins/                    # Plugin scaffold (optional)
├── docker-agents/              # Docker orchestration (optional)
└── skill-name.zip              # Browser-import ready
```

## Development Guidelines

### Code Standards
- Python helpers: PEP 8, 4-space indentation, docstrings for public functions
- Skill directories: kebab-case naming (`marketing-audit-suite`)
- YAML frontmatter: must include `name` and `description` fields
- Sample prompts: demonstrate `invoke "<skill-name>"` in fenced code blocks

### Testing Workflow
1. Run validator for each new skill
2. Address all validation failures
3. Test sample prompts in Claude
4. Verify ZIP import success
5. Review optional bundle functionality

### Template Management
- Update `templates/*.md` when changing scaffold content
- Keep `README-skills-factory.md`, `AGENTS.md`, and `TEST_EXAMPLE.md` in sync
- Reference templates in generator prompt for consistent output

## Common Tasks

### Adding New Bundle Types
1. Create template in `templates/[bundle-name]-reference.md`
2. Add example in appropriate `claude_code_*_examples/` directory
3. Update generator prompt with new flag and logic
4. Document in README-skills-factory.md

### Updating Domain Templates
1. Edit `templates/domain-templates.md`
2. Test with different business domains
3. Update TEST_EXAMPLE.md with new scenarios
4. Sync documentation links with `sync_cookbook_links.py`

### Debugging Generated Skills
1. Check validator output for specific errors
2. Verify YAML frontmatter syntax
3. Ensure kebab-case naming throughout
4. Test sample prompt format
5. Validate ZIP structure mirrors directory layout

## Integration Points

### Claude Code Features
- **Hooks**: Monitoring and observability via `/hooks`
- **Plugins**: Distribution via `/plugin marketplace add` and `/plugin install`
- **Slash Commands**: Workflow automation via `/` commands
- **Output Styles**: Consistent formatting via `/output-style`
- **Subagents**: Specialized agents via `/agents`

### External Systems
- **Docker**: Containerized agent orchestration
- **MCP Servers**: Model Context Protocol integrations
- **CI/CD**: GitLab and GitHub Actions pipelines
- **Headless Mode**: CLI/automation workflows

## File Naming Conventions

- **Skills**: kebab-case (`customer-feedback-analyzer`)
- **Scripts**: snake_case (`factory_validator.py`)
- **Templates**: kebab-case with hyphens (`hook-monitoring-template.md`)
- **Documentation**: kebab-case (`gitlab-ci-reference.md`)
