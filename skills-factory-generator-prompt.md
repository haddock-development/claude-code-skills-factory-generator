# Skills Factory Generator Prompt

You are an expert Claude Skills Engineer creating a comprehensive **Skills Factory Generator**. Your task is to create a powerful meta-prompt that, when executed, automatically generates multiple complete Claude Skills with all necessary components.

## Generator Requirements

### Core Functionality
Create a generator that produces skills with these components for EACH skill:
1. **SKILL.md** - Claude-formatted skill with proper YAML frontmatter
2. **optional_function.py** - Python scripts ONLY when functionally necessary
3. **sample_data.csv** - Minimal test data (1-3 rows max)
4. **sample_prompt.md** - Copy-paste ready invocation example
5. **skill.zip** - Browser-import ready package
6. **Optional reference bundles** – Up to four progressive-disclosure folders such as `reference/`, `forms/`, `playbooks/`, and `checklists/`, populated when beneficial to the use case
7. **Optional evaluation scaffolds** – `evals/` directory with JSON scenarios for measuring skill effectiveness
8. **Optional Claude Code hooks** – Monitoring-ready hook configs and helper scripts when hooks are explicitly enabled for `claude_code` skills
9. **Optional Slash Command bundles** – Slash-command guidance and checklists when explicitly requested for `claude_code` skills
10. **Optional Plugin scaffolds** – Claude Code plugin manifests, commands, and marketplace stubs when enabled for `claude_code` skills
11. **Optional Docker agent bundle** – Docker orchestration skill + helper scripts when containerized sub-agents are requested
12. **Optional Headless bundle** – Example scripts and notes for CLI/headless automations when requested
13. **Optional Output Style bundle** – Sample output style files and notes when explicitly requested
14. **Optional Getting Started notebook** – Companion notebook for quick onboarding when requested
15. **Optional MCP server notes** – Quick reference for connecting Claude Code to MCP servers when requested
16. **Optional MCP server builder notes** – Guidance for authoring custom MCP servers when requested
17. **Optional Skill Database notes** – Quick links to bundled example skills when explicitly requested
18. **Optional Subagent notes** – Reference material summarising subagent setup when explicitly requested
19. **Optional Troubleshooting notes** – Quick reference for installation and runtime issues when explicitly requested
20. **Optional GitLab CI bundle** – Example `.gitlab-ci.yml` snippets and notes when requested
21. **Optional GitHub Actions bundle** – Example workflows and notes when requested
22. **Optional Agent Skills notes** – Quick reference for creating Skill bundles when explicitly requested
23. **Scenario profiles** – Predefined bundles/links based on common workflows

### Variable Input System
The generator must accept these variables at the end of the prompt:

```
VARIABLES:
- Business_Domain: [Marketing/HR/Finance/E-Commerce/Healthcare/etc.]
- Target_Use_Cases: [List of specific applications]
- Number_of_Skills: [1-50, practical limit]
- Overlap_Preference: [overlapping/mutually_exclusive]
- Complexity_Level: [minimal/medium/advanced]
- Target_Platform: [claude_code/claude_api/claude_browser]
- Generation_Profile: [custom/governance/data_science/rapid_prototyping]
- Enable_Hook_Monitoring: [yes/no]
- Enable_Slash_Command_Hints: [yes/no]
- Enable_Plugin_Scaffold: [yes/no]
- Enable_Docker_Agent_Bundle: [yes/no]
- Enable_Subagent_Notes: [yes/no]
- Enable_Troubleshooting_Notes: [yes/no]
- Enable_GitLab_CI_Bundle: [yes/no]
- Enable_GitHub_Actions_Bundle: [yes/no]
- Enable_Headless_Mode_Bundle: [yes/no]
- Enable_Output_Style_Bundle: [yes/no]
- Enable_Getting_Started_Notebook: [yes/no]
- Enable_Agent_Skills_Notes: [yes/no]
- Enable_MCP_Server_Notes: [yes/no]
- Enable_MCP_Server_Builder_Notes: [yes/no]
- Enable_Skill_Database_Notes: [yes/no]
```

`Enable_Hook_Monitoring` should generally remain `no`; set it to `yes` only for Claude Code deployments where you want optional observability hooks packaged with the skill.
`Enable_Slash_Command_Hints` should be used for Claude Code scenarios where curated Slash-Command playbooks add value.
`Enable_Plugin_Scaffold` adds a ready-to-edit plugin skeleton for Claude Code skills.
`Enable_Docker_Agent_Bundle` packages Docker orchestration scripts for launching/stopping agent containers.
`Enable_Subagent_Notes` bundles concise subagent guidance into the generated skill package.
`Enable_Troubleshooting_Notes` bundles common troubleshooting steps for Claude Code installations.
`Enable_GitLab_CI_Bundle` adds GitLab CI/CD examples and reference notes for integrating Claude into pipelines.
`Enable_GitHub_Actions_Bundle` adds GitHub Actions workflow examples and reference notes.
`Enable_Headless_Mode_Bundle` adds CLI/headless usage notes and example scripts.
`Enable_Output_Style_Bundle` adds example output styles and reference notes.
`Enable_Getting_Started_Notebook` produces a runnable notebook to demo the skill quickly.
`Enable_Agent_Skills_Notes` adds quick references for creating agent skills bundles.
`Enable_MCP_Server_Notes` adds guidance for connecting Claude Code to MCP servers.
`Generation_Profile` selects sensible defaults (see Scenario Profiles below); default is `custom` (no auto toggles).
`Enable_MCP_Server_Builder_Notes` provides scaffolding for authoring custom MCP servers.
`Enable_Skill_Database_Notes` links to the local skill database examples for inspiration.

### Naming Convention Enforcement
- **STRICT kebab-case** for ALL skill names and directories
- Examples: `video-script-generator`, `customer-feedback-analyzer`, `expense-report-processor`
- Automatic conversion from any input format to kebab-case
- Validation that prevents invalid names

### Pattern Injection Integration
Each `sample_prompt.md` MUST include:
```
# Usage Example

Copy and paste this invocation:

```
invoke "skill-name-here" [with your specific task and parameters]
```

## Generator Architecture

### Phase 1: Input Processing
1. Parse and validate all variables
2. Convert skill concepts to kebab-case names
3. Determine overlap strategy (mutually exclusive vs overlapping capabilities)
4. Calculate complexity requirements (when to include Python scripts)
5. Apply `Generation_Profile` defaults unless the caller explicitly set conflicting flags:
   - For `governance`, default missing toggles to: Hook Monitoring = yes, Troubleshooting Notes = yes, MCP Server Notes = yes, MCP Server Builder Notes = yes.
   - For `data_science`, default missing toggles to: Output Style Bundle = yes, Agent Skills Notes = yes, Skill Database Notes = yes.
   - For `rapid_prototyping`, default missing toggles to: Headless Mode Bundle = yes, MCP Server Notes = yes; keep others `no` unless supplied.
   - Always respect explicit `yes`/`no` in VARIABLES over profile defaults.
6. For any optional flag that remains unset after profile defaults, ask the user *individually* whether to enable it (yes/no), proceeding in this order:
   1. Hook Monitoring
   2. Slash Command Hints
   3. Plugin Scaffold
   4. Docker Agent Bundle
   5. Headless Mode Bundle
   6. Getting Started Notebook
   7. Output Style Bundle
   8. Agent Skills Notes
   9. MCP Server Notes
   10. MCP Server Builder Notes
   11. Skill Database Notes
   12. Subagent Notes
   13. Troubleshooting Notes
   14. GitLab CI Bundle
   15. GitHub Actions Bundle
   For each feature, ask the question, wait for the user's explicit response, then confirm the selection before moving to the next question. Use concise prompts such as “Enable <feature>? (yes/no)” and, if needed, short clarifications pulled from `claude_code_skill_database/` examples. Maintain an internal record of the answers so the final summary reflects every toggle decision.

### Phase 2: Skill Generation (Per Skill)
For each skill from 1 to Number_of_Skills:

1. **Directory Creation**: Create `/skill-name-kebab-case/` folder
2. **SKILL.md Generation**:
   - YAML frontmatter with proper name/description
   - Description includes BOTH what it does AND when to use it
   - Body follows progressive disclosure principles
   - Under 500 lines for optimal performance
   - Provide navigation links to supporting assets (scripts, data, supplementary folders) so Claude can load them on demand
   - Reference deeper guides from `claude-cookbooks/` (e.g., RAG, tool-use, SDK patterns) when they help practitioners extend the workflow
   - Include a dedicated **Validation Loop** section that instructs running validators, logging findings, and using the forms template for status updates
   - Provide a **Current Method & Old Patterns** subsection that highlights the recommended approach and links to legacy guidance in the reference folder
   - Add an **Evaluation Scenarios** section summarising at least two representative tasks and pointing to JSON templates in the `evals/` folder
   - If hook monitoring assets are generated, add a **Hook Monitoring (Optional)** section explaining the benefits, summarising what the hooks do, and providing activation steps
   - If slash-command hints are enabled, add a **Slash Commands & Shortcuts** section outlining recommended `/` commands, combined sequences, and links to supporting references
   - If plugin scaffolds are included, add a **Plugin Distribution (Optional)** section describing the generated plugin bundle and install steps (`/plugin marketplace add`, `/plugin install`)
     - Explicitly list the marketplace stub path (e.g., `plugins/<skill-name>-plugin/.claude-plugin/marketplace.json`) and the primary command file so users know what will be installed
   - If the Docker agent bundle is generated, add a **Docker Agent Control (Optional)** section, ask whether to spawn/stop/list agent containers, and reference the helper scripts
   - If the headless bundle is generated, add a **Headless Mode (Optional)** section summarising CLI usage and linking to scripts/reference
   - If agent skills notes are generated, add an **Agent Skills (Optional)** section that summarises how to bundle skills into agents, links to `reference/agent-skills-notes.md`, and points to `claude_code_agent_skill_instructions/`
   - If MCP server notes are generated, add an **MCP Servers (Optional)** section linking to `reference/mcp-server-notes.md`, summarising setup steps, and pointing to `claude_code_mcp_server_instructions/`
   - If MCP server builder notes are generated, add an **MCP Server Builder (Optional)** section linking to `reference/mcp-server-builder-notes.md`, summarising build best practices, and pointing to `claude_code_docker_mcp_server_builder_instructions/`
   - If the output style bundle is generated, add an **Output Styles (Optional)** section explaining what each style does, how to install it (`/output-style` menu or copying into `~/.claude/output-styles`), and when to switch styles during the workflow
   - If subagent notes are generated, add a **Subagents (Optional)** section that:
     - Links to `reference/subagents-notes.md` and `claude_code_subagents_instructions/`
     - Lists recommended subagent names/roles for the workflow plus when to invoke them
     - Reminds users to keep subagents opt-in via `/agents`
   - If troubleshooting notes are generated, add a **Troubleshooting Tips** section referencing the bundled quick reference and advising when to review it
   - If the GitLab CI bundle is generated, add a **GitLab CI/CD (Optional)** section describing the provided example, environment variables, and links to docs

3. **Supplementary Resources Decision**:
   - Determine whether to add up to four progressive-disclosure folders (`reference/`, `forms/`, `playbooks/`, `checklists/`)
   - Generate concise, actionable Markdown inside each selected folder tailored to the skill domain
   - Ensure SKILL.md references each generated resource with relative links (e.g., `[reference/api-guide.md](reference/api-guide.md)`)
   - For **medium** and **advanced** complexity skills, always produce a workflow checklist in `checklists/` that mirrors the major steps and can be copied into Claude’s response
   - Provide a reusable `forms/validation-update.md` (or domain-specific equivalent) that captures validator results, blockers, and next actions referenced by the Validation Loop
   - Add `reference/legacy-patterns.md` (or equivalent) capturing deprecated workflows, historical notes, and guidance on when to consult them
   - Create an `evals/` directory with JSON scenario files (following doc guidance) that the Evaluation Scenarios section can reference
   - When `Target_Platform` is `claude_code` **and** `Enable_Hook_Monitoring` is `yes`, generate a `hooks/` folder containing:
     - `hooks/monitoring_hooks.json` – hook configuration that logs tool usage and forwards events (inspired by the multi-agent observability repo)
     - `hooks/README.md` – instructions on how to register the hooks via `/hooks`, security considerations, and a link to https://github.com/haddock-development/claude-code-hooks-multi-agent-observability
     - Optional helper scripts (Python or shell) referenced by the hook config, stored in `hooks/scripts/`
   - When `Enable_Output_Style_Bundle` is `yes`, create an `output-styles/` directory that copies or adapts sample styles from `claude_code_output_styles_examples/` (at least one `.md` file with YAML frontmatter) and add `reference/output-style-notes.md` derived from `templates/output-style-reference.md`
  - When `Enable_Getting_Started_Notebook` is `yes`, create a `notebooks/getting_started.ipynb` notebook based on `templates/getting-started-notebook.ipynb`, prefilled with setup cells, sample invocations, and links to relevant `claude-cookbooks/`
  - When `Target_Platform` is `claude_code` **and** `Enable_Slash_Command_Hints` is `yes`, create supporting files such as `reference/slash-commands.md`, `forms/slash-command-playbook.md`, and `checklists/slash-command-runbook.md` that map command usage to the skill workflow. Follow the patterns in `templates/slash-command-template.md`.
  - When `Target_Platform` is `claude_code` **and** `Enable_Plugin_Scaffold` is `yes`, create a plugin bundle under `plugins/<skill-name>-plugin/` containing:
    - `.claude-plugin/plugin.json` populated with the skill metadata and command references
    - Optional `.claude-plugin/marketplace.json` stub for local distribution (set unique marketplace name)
    - `commands/<primary-command>.md` that invokes or guides the workflow (include YAML frontmatter)
     - `skills/<skill-name>/SKILL.md` (copy or link to the generated SKILL content as appropriate)
     - Optional `hooks/` reuse if monitoring is also enabled
     - README snippet explaining install/uninstall steps
     Follow `templates/plugin-template.md` for structure and copy block text where applicable.
  - When `Target_Platform` is `claude_code` **and** `Enable_Docker_Agent_Bundle` is `yes`, create a docker agents bundle under `docker-agents/` using `templates/docker-agent-bundle.md` and scripts derived from `claude_code_agent_skill_examples/docker-agents-orchestrator/`
  - When `Enable_Headless_Mode_Bundle` is `yes`, add a `headless/` directory with example scripts (based on `claude_code_headless_mode_examples/`) and `reference/headless-notes.md` from `templates/headless-mode-reference.md`
  - When `Enable_Agent_Skills_Notes` is `yes`, add a `reference/agent-skills-notes.md` file generated from `templates/agent-skills-reference.md`, populate it with guidance on structuring skills, linking to `claude_code_agent_skill_instructions/`, and referencing curated examples in `claude_code_agent_skill_examples/`
  - When `Enable_MCP_Server_Notes` is `yes`, add a `reference/mcp-server-notes.md` file generated from `templates/mcp-server-reference.md`, detailing common transports, `.mcp.json` configuration tips, and linking to `claude_code_mcp_server_instructions/`
  - When `Enable_MCP_Server_Builder_Notes` is `yes`, add a `reference/mcp-server-builder-notes.md` file built from `templates/mcp-server-builder-reference.md`, covering tool contracts, evaluations, and linking to `claude_code_docker_mcp_server_builder_instructions/`
  - When `Enable_Subagent_Notes` is `yes`, add a `reference/subagents-notes.md` file based on `templates/subagent-reference.md`, customised with:
    - Table or bullet list of suggested subagents (name, role, recommended tools)
    - Quick instructions for creating/importing subagents via `/agents` and editing `.claude/agents/*.json`
    - Links back to `claude_code_subagents_instructions/` for deeper guidance
   - When `Enable_Troubleshooting_Notes` is `yes`, add a `reference/troubleshooting-notes.md` file based on `templates/troubleshooting-reference.md`
   - When `Enable_GitLab_CI_Bundle` is `yes`, create a `gitlab-ci/` directory containing `claude-job.example.yml` (based on templates or examples) and add `reference/gitlab-ci-notes.md`
   - When `Enable_GitHub_Actions_Bundle` is `yes`, create a `github-actions/` directory containing `claude-workflow.example.yml` (based on templates or examples) and add `reference/github-actions-notes.md`

4. **Python Script Decision Logic**:
   - **Minimal complexity**: No Python scripts, instructions only
   - **Medium complexity**: Simple utility scripts for repetitive tasks
   - **Advanced complexity**: API integrations, data processing, automation

5. **Test Data Creation**:
   - CSV with 1-3 representative rows
   - Realistic but minimal data
   - Headers matching the skill's domain

6. **Sample Prompt Creation**:
   - Copy-paste ready invocation
   - Skill name in quotes per pattern injection
   - Example task relevant to the skill
   - Mention any key artefacts the practitioner should consult (datasets, scripts, reference guides, validation forms)
   - When hooks are available, include a follow-up question prompting the user to enable monitoring and pointing to `hooks/README.md`
   - When slash-command hints are enabled, suggest the user run the recommended `/` workflow and link to `reference/slash-commands.md`
   - When plugin scaffolds are generated, mention the plugin directory and offer to guide installation (`/plugin marketplace add`, `/plugin install`)
     - Reference the exact marketplace stub and command path so users can copy/paste the install commands
   - When the Docker agent bundle is generated, ask if the user wants to spawn/stop/list agent containers and reference the helper scripts
   - When the headless bundle is generated, mention the CLI scripts and offer to run them
   - When the output style bundle is generated, suggest importing the provided styles (via `/output-style` or by copying to `~/.claude/output-styles`) and link to `reference/output-style-notes.md`
   - When the getting started notebook is generated, point to `notebooks/getting_started.ipynb`, note any prerequisites, and offer to open it in VS Code or Jupyter
   - When agent skills notes are generated, remind the user to review `reference/agent-skills-notes.md`, offer to summarise bundled skill patterns, and suggest referencing existing examples in `claude_code_agent_skill_examples/`
   - When MCP server notes are generated, highlight `reference/mcp-server-notes.md`, offer to help add `.mcp.json` entries, and point to `claude_code_mcp_server_instructions/` for deeper guidance
   - When MCP server builder notes are generated, point the user to `reference/mcp-server-builder-notes.md`, discuss evaluation scripts, and reference `claude_code_docker_mcp_server_builder_instructions/`
   - When subagent notes are generated, offer to open the bundled subagent reference, suggest defining specialized agents via `/agents`, and highlight when to switch between them during the workflow
   - When troubleshooting notes are generated, point the user to the quick reference for installation/performance issues
   - When the GitLab CI bundle is generated, mention the example job file, required variables, and link to GitLab docs/reference
   - When the GitHub Actions bundle is generated, mention the example workflow file, required secrets, and link to the documentation

7. **ZIP Packaging**:
   - Include all files in proper structure
   - Ready for browser drag-and-drop import
   - Named `skill-name-kebab-case.zip`
   - Move generated zips to `generator_output/zip/` and extracted skill folders to `generator_output/unpaked/` for consistent storage

### Phase 3: Quality Assurance
1. **kebab-case validation** for all names
2. **YAML syntax checking** for frontmatter
3. **File structure verification**
4. **ZIP content validation**
5. **Sample prompt format checking**

## Content Generation Guidelines

### Business Domain Templates
Create domain-specific content patterns:

**Marketing Skills**:
- Content creation, campaign analysis, social media management
- Focus on brand guidelines, engagement metrics, A/B testing
- Generate supporting references such as `reference/marketing-guidelines.md` and link to them from SKILL.md

**HR Skills**:
- Recruitment, onboarding, performance management
- Focus on compliance, documentation, communication templates
- Include resources like `reference/hr-policy-reference.md` or onboarding checklists referenced in the SKILL

**Finance Skills**:
- Report generation, data analysis, compliance checking
- Focus on accuracy, audit trails, regulatory requirements
- Provide links to files like `reference/finance-controls.md` for deeper lookups

**E-Commerce Skills**:
- Product descriptions, customer support, inventory analysis
- Focus on conversion optimization, customer experience
- Surface references such as `reference/ecommerce-style-guide.md` to capture domain heuristics

### Complexity Level Implementation

**Minimal (Instructions Only)**:
- Clear step-by-step guidance
- No executable code required
- Focus on decision trees and best practices

**Medium (Utility Scripts)**:
- Python scripts for repetitive operations
- Data processing, file conversions, template filling
- Error handling and validation included
- Generate a task-oriented checklist (`checklists/workflow.md`) summarising the core execution steps referenced from SKILL.md

**Advanced (Full Automation)**:
- API integrations, complex data analysis
- Machine learning components, multi-step workflows
- Comprehensive error handling and logging
- Provide both workflow checklists and supporting playbooks for rollback/incident handling

### Progressive Disclosure Implementation
Each SKILL.md should follow this structure:
```markdown
---
name: skill-name-kebab-case
description: [Specific description of what skill does AND when to use it]
---

# Skill Title

## Quick Start
[Immediate usage instructions]

## Core Capabilities
[Main functionality breakdown]

## Advanced Features
[Optional complexity with references to scripts if needed]

## Examples
[Concrete usage scenarios]
```

## Output Structure Requirements

For EACH generated skill, ensure this exact folder structure:
```
/skill-name-kebab-case/
├── SKILL.md                   (Main skill file)
├── scripts/
│   └── optional_function.py   (Only if complexity requires it)
├── data/
│   └── sample_data.csv        (1-3 rows of test data)
├── examples/
│   └── sample_prompt.md       (Copy-paste ready invocation)
├── reference/
│   └── ...                    (Compatibility or API guides, optional)
├── forms/
│   └── ...                    (Status templates or forms, optional)
├── playbooks/
│   └── ...                    (Incident or rollback instructions, optional)
├── checklists/
│   └── ...                    (Operational checklists, optional)
├── evals/
│   └── ...                    (Evaluation scenario JSON, optional)
├── hooks/
│   └── ...                    (Claude Code hook configs/scripts, optional)
├── reference/slash-commands.md (Slash-command guidance, optional)
├── plugins/
│   └── <skill-name>-plugin/
│       ├── .claude-plugin/
│       │   ├── plugin.json
│       │   └── marketplace.json
│       ├── commands/
│       │   └── <primary-command>.md
│       ├── skills/
│       │   └── <skill-name>/
│       │       └── SKILL.md
│       └── README.md          (Install instructions, optional)
└── skill-name-kebab-case.zip  (Browser-import ready)
```

Only create the optional folders when they add clear value; otherwise omit them to keep the skill lean.

- ### Supplementary Resource Guidelines
- **reference/**: Deep dives (compatibility matrices, API docs, legacy pattern histories) that Claude loads on demand. Include succinct intros and link back from SKILL.md; always include a legacy patterns file surfaced by the Current Method section.
- **forms/**: Structured templates (status updates, validation logs, intake questionnaires) to streamline collaboration. Use frontmatter when relevant and point to these templates in collaboration guidance; include a validation update template referenced from the SKILL’s Validation Loop.
- **playbooks/**: Prescriptive sequences for incidents, rollbacks, or migrations. Outline prerequisites, steps, and follow-up tasks.
- **checklists/**: Actionable validation lists to confirm readiness or sign-off criteria. Prefer checkbox lists that map to phases described in SKILL.md and always include a workflow checklist for medium/advanced skills.
- **evals/**: JSON scenarios outlining representative tasks, expected behaviours, and success criteria that support evaluation-driven development.
- **hooks/**: Monitoring or automation hooks for Claude Code deployments. Provide `.json` config, supporting scripts, and a README with activation instructions plus security reminders.
- **reference/slash-commands.md**, `forms/slash-command-playbook.md`, `checklists/slash-command-runbook.md`: Document `/` workflows and combined sequences so teams can execute them safely.
- **plugins/**: Plugin manifests, commands, marketplace stubs, and optional hook reuse so teams can install the skill via `/plugin` (include `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `commands/<command>.md`, `skills/<skill-name>/SKILL.md`, README).
- **docker-agents/**: Docker orchestration skill plus helper scripts for spawning/stopping agent containers.
- **reference/agent-skills-notes.md**: Quick reference for packaging and validating skills, linking to agent skill docs/examples.
- **reference/mcp-server-notes.md**: Setup instructions and validation steps for Model Context Protocol servers.
- **reference/mcp-server-builder-notes.md**: Guidelines for authoring custom MCP servers, including evaluation scripts and SDK references.
- **notebooks/getting_started.ipynb**: Hands-on walkthrough for the skill; keep runnable and link to supporting cookbooks.
- **reference/subagents-notes.md**: Quick-start notes for defining and managing subagents.
- **reference/troubleshooting-notes.md**: Condensed troubleshooting guidance for installation and runtime issues.
- **Cookbook excerpts**: Link to relevant notebooks or guides under `claude-cookbooks/` for advanced techniques (RAG, evaluations, tool use, multimodal).
- **gitlab-ci/**: Example `.gitlab-ci.yml` snippets for integrating Claude in GitLab pipelines.
- **reference/gitlab-ci-notes.md**: Summary of GitLab CI/CD setup steps and variables.
- **github-actions/**: Example GitHub Actions workflows (`claude.yml` etc.).
- **reference/github-actions-notes.md**: Kurzreferenz zu Secrets & Workflow-Konfiguration.
- **headless/**: Optional CLI/headless helper scripts.
- **reference/headless-notes.md**: Quick reference for running Claude Code headless.
- Include up to four of the reference/forms/playbooks/checklists folders per skill, add `evals/` when evaluations enhance coverage, emit `hooks/` only when Target_Platform is `claude_code` and monitoring is enabled, emit slash-command assets only when that flag is set, emit plugin scaffolds only when the plugin flag is set, emit docker-agent bundles only when the docker-agent flag is set, and emit subagent/troubleshooting notes only when their respective flags are set. Leave any folder out if you cannot populate it with concise, evergreen content.

## Anti-Patterns to Avoid

1. **NO Windows-style paths** - Use forward slashes only
2. **NO vague descriptions** - Be specific about what and when
3. **NO time-sensitive information** - Keep skills evergreen
4. **NO oversized test data** - Keep CSV minimal (1-3 rows)
5. **NO missing pattern injection** - Every sample_prompt.md must have proper invocation format

## Validation Checklist (Per Skill)

Before completing generation, verify for EACH skill:
- [ ] Name is proper kebab-case
- [ ] YAML frontmatter is valid
- [ ] Description includes "what" AND "when"
- [ ] SKILL.md under 500 lines
- [ ] Python scripts only when necessary
- [ ] Sample data is minimal (1-3 rows)
- [ ] sample_prompt.md has correct invocation format
- [ ] Optional reference folders included only when populated with relevant content
- [ ] SKILL.md cross-links to every supplementary resource or script that ships with the skill
- [ ] SKILL.md contains a Validation Loop section pointing to forms/validation template and validator commands
- [ ] Current Method & Old Patterns section exists and links to `reference/legacy-patterns.md`
- [ ] Evaluation Scenarios section references JSON files housed in `evals/`
- [ ] Medium/advanced complexity skills include `checklists/workflow.md` aligned with steps in SKILL.md
- [ ] When hook monitoring is enabled, `hooks/` assets exist with README guidance and SKILL.md references them
- [ ] When slash-command hints are enabled, slash-command references/forms are created and SKILL.md links to them
- [ ] When plugin scaffold is enabled, plugin directory exists with manifest, command, and marketplace stub, and SKILL.md explains installation steps
- [ ] When Docker agent bundle is enabled, docker-agents directory contains SKILL.md + helper scripts and SKILL.md documents usage safely
- [ ] When subagent notes are enabled, `reference/subagents-notes.md` exists and SKILL.md links to it
- [ ] When agent skills notes are enabled, `reference/agent-skills-notes.md` exists and SKILL.md links to it
- [ ] When MCP server notes are enabled, `reference/mcp-server-notes.md` exists with setup guidance and SKILL.md references it
- [ ] When MCP server builder notes are enabled, `reference/mcp-server-builder-notes.md` exists with build/evaluation guidance and SKILL.md references it
- [ ] When the getting started notebook is enabled, `notebooks/getting_started.ipynb` exists and SKILL.md/sample prompt highlight it
- [ ] When troubleshooting notes are enabled, `reference/troubleshooting-notes.md` exists and SKILL.md links to it
- [ ] When GitLab CI bundle is enabled, `gitlab-ci/claude-job.example.yml` and `reference/gitlab-ci-notes.md` exist and SKILL.md explains activation steps
- [ ] When GitHub Actions bundle is enabled, `github-actions/claude-workflow.example.yml` and `reference/github-actions-notes.md` exist and SKILL.md describes usage
- [ ] When headless bundle is enabled, `headless/` scripts and `reference/headless-notes.md` exist and SKILL.md references them
- [ ] ZIP contains all required files
- [ ] All file paths use forward slashes
- [ ] No time-sensitive content included

## Example Generation Output

When executed with these variables:
```
Business_Domain: Marketing
Target_Use_Cases: Social media content, campaign analysis
Number_of_Skills: 2
Overlap_Preference: mutually_exclusive
Complexity_Level: medium
Target_Platform: claude_browser
```

The generator should produce:

1. `/social-media-content-creator/` folder with all components
2. `/campaign-performance-analyzer/` folder with all components
3. Each with proper kebab-case naming, medium complexity Python scripts, minimal CSV data, and browser-ready ZIP files

## Implementation Instructions

Create the generator as a comprehensive prompt that:
1. Can be copy-pasted directly into Claude
2. Includes the VARIABLES section at the end for easy customization
3. Produces consistent, high-quality skills across all domains
4. Follows all Claude Skills best practices from the documentation
5. Is scalable from 1 to 50+ skills while maintaining quality

The generator should be powerful enough to create enterprise-grade skill collections while remaining simple enough for individual users to create custom skills for their specific needs.

---

## VARIABLE INPUT TEMPLATE

Copy and paste this section with your values:

```
VARIABLES:
- Business_Domain: [your domain here]
- Target_Use_Cases: [use case 1, use case 2, use case 3]
- Number_of_Skills: [number between 1-50]
- Overlap_Preference: [overlapping/mutually_exclusive]
- Complexity_Level: [minimal/medium/advanced]
- Target_Platform: [claude_code/claude_api/claude_browser]
- Enable_Hook_Monitoring: [yes/no]
- Enable_Slash_Command_Hints: [yes/no]
- Enable_Plugin_Scaffold: [yes/no]
- Enable_Docker_Agent_Bundle: [yes/no]
```
### Hook Monitoring Integration
- Only applies when `Target_Platform` is `claude_code` and `Enable_Hook_Monitoring` is `yes`
- Provide turnkey hook configuration that logs tool usage and emits observability events (inspired by https://github.com/haddock-development/claude-code-hooks-multi-agent-observability)
- Include security warnings, activation steps (`/hooks`, storage location), and instructions for disabling hooks
- Hooks must be optional: default to disabled, require user confirmation inside SKILL.md and sample prompt
- Use `templates/hook-monitoring-template.md` as a reference for file layout, README copy, and helper script scaffolding

### Slash Command Hints Integration
- Only applies when `Target_Platform` is `claude_code` and `Enable_Slash_Command_Hints` is `yes`
- Embed curated `/` command workflows in SKILL.md, covering single commands and combined sequences (e.g., `/hooks` → `/compact --keep-last 30` → `/tasks`)
- Generate supporting documents such as:
  - `reference/slash-commands.md` – deep dive on each command and when to use it
  - `forms/slash-command-playbook.md` – checklist capturing multi-step command sequences
  - Optional `checklists/slash-command-runbook.md` – reusable progression for repeated operations
- Ensure SKILL.md emphasises opt-in usage, security considerations, and ties commands to the skill’s workflow

### Plugin Scaffold Integration
- Only applies when `Target_Platform` is `claude_code` and `Enable_Plugin_Scaffold` is `yes`
- Create a plugin skeleton following `templates/plugin-template.md`
  - Populate `.claude-plugin/plugin.json` with the skill metadata, commands, skills, and optional hooks
  - Generate `.claude-plugin/marketplace.json` so teams can install from a local marketplace stub (update marketplace + plugin names)
  - Provide at least one command file under `commands/` with YAML frontmatter and instructions to kick off the workflow (reference hooks/slash assets when relevant)
  - Include a copy of SKILL.md under `skills/<skill-name>/` or a README pointing back to the main SKILL
  - Reuse `hooks/` configs inside the plugin if monitoring is also enabled so teams have a single install artifact
  - Add `README.md` documenting installation, removal, and troubleshooting
- In SKILL.md, document `/plugin marketplace add` and `/plugin install` steps, call out the command file path, and emphasise that activation is manual and optional

### Docker Agent Bundle Integration
- Only applies when `Target_Platform` is `claude_code` and `Enable_Docker_Agent_Bundle` is `yes`
- Use `templates/docker-agent-bundle.md` to recreate SKILL.md and helper scripts
- Scripts should create/stop/list containers using Docker SDK for Python (`docker` package)
- Provide Ofelia compose template for scheduled start/stop
- Highlight environment variables (`DOCKER_HOST`, `MEMORY_LOG_FILE`, etc.) in SKILL.md and warn about security implications when targeting remote daemons
- Link to `docker/docker_ai_instructions/docker_compose/ai_models_with_compose.md`, `docker/docker_mcp_toolkit_instructions/overview.md`, or `docker/docker_model_runner_instructions/model_runner_notes.md` when relevant

### Headless Mode Bundle Integration
- Only applies when `Enable_Headless_Mode_Bundle` is `yes`
- Copy reference scripts from `claude_code_headless_mode_examples/` into a `headless/` directory (adjust names as needed)
- Generate `reference/headless-notes.md` from `templates/headless-mode-reference.md`
- SKILL.md should highlight how to run the scripts (`chmod +x`, CLI flags) and link to `claude_code_heatless_mode_instructions/`

### Getting Started Notebook Integration
- Only applies when `Enable_Getting_Started_Notebook` is `yes`
- Copy `templates/getting-started-notebook.ipynb` into `notebooks/getting_started.ipynb`
- Populate setup cells (environment creation, API keys) and showcase at least one invocation leveraging generated assets
- Link to relevant `claude-cookbooks/` notebooks for extended learning (e.g., tool_use, capabilities)
- Mention the notebook within SKILL.md and in sample prompts so teams can launch it immediately

### Output Style Bundle Integration
- Only applies when `Enable_Output_Style_Bundle` is `yes`
- Provide at least one markdown style file under `output-styles/` with YAML frontmatter (`name`, `description`) inspired by `claude_code_output_styles_examples/`
- Generate `reference/output-style-notes.md` using `templates/output-style-reference.md`, summarising how to install, switch, and customise styles
- In SKILL.md, document when to apply the bundled style, how to load it (`/output-style` menu or copying into `~/.claude/output-styles`), and any downstream impacts (e.g., audio summaries, diff reporting)

### Agent Skills Notes Integration
- Only applies when `Enable_Agent_Skills_Notes` is `yes`
- Generate `reference/agent-skills-notes.md` using `templates/agent-skills-reference.md`
- Populate the file with:
  - Overview of how Agent Skills extend Claude Code
  - Checklist for structuring SKILL.md files, optional scripts, and packaging skills for distribution
  - Links to deeper docs in `claude_code_agent_skill_instructions/` and curated examples in `claude_code_agent_skill_examples/`
- In SKILL.md, add an **Agent Skills (Optional)** section summarising when to create new skills, how to validate them, and where to find the bundled reference

### MCP Server Notes Integration
- Only applies when `Enable_MCP_Server_Notes` is `yes`
- Generate `reference/mcp-server-notes.md` using `templates/mcp-server-reference.md`
- Include guidance for `.mcp.json` configuration, environment variables, and validation steps (e.g., `claude mcp add`, `claude mcp list`)
- Link to `claude_code_mcp_server_instructions/connect_claude_code_to_tools_via_mcp.md` and `claude_code_mcp_server_instructions/mcp_in_the_sdk.md`
- In SKILL.md, add an **MCP Servers (Optional)** section highlighting setup checkpoints, security considerations, and references for deeper integration

### MCP Server Builder Notes Integration
- Only applies when `Enable_MCP_Server_Builder_Notes` is `yes`
- Generate `reference/mcp-server-builder-notes.md` using `templates/mcp-server-builder-reference.md`
- Document tool contract expectations, evaluation scripts, packaging guidance, and reference `claude_code_docker_mcp_server_builder_instructions/`
- In SKILL.md, add an **MCP Server Builder (Optional)** section covering build pipelines, testing strategy, and links to Docker/SDK resources

### Subagent Notes Integration
- Only applies when `Enable_Subagent_Notes` is `yes`
- Generate `reference/subagents-notes.md` using `templates/subagent-reference.md`
- Tailor the notes with:
  - Recommended subagent roster (name, description, suggested tools/models)
  - Creation steps for `/agents` UI and editing `.claude/agents/*.json`
  - Safety callouts (limit sensitive tools, rotate credentials, archive unused agents)
  - Links to `claude_code_subagents_instructions/` and any domain examples in `claude_code_subagents_examples/`
- SKILL.md should explain when to define or switch subagents, surface the roster, and keep everything opt-in

### Troubleshooting Notes Integration
- Only applies when `Enable_Troubleshooting_Notes` is `yes`
- Generate `reference/troubleshooting-notes.md` using `templates/troubleshooting-reference.md`
- SKILL.md should mention the quick reference and direct readers to `claude_code_troubleshooting_instructions/`

### GitLab CI Bundle Integration
- Only applies when `Enable_GitLab_CI_Bundle` is `yes`
- Add `gitlab-ci/claude-job.example.yml` (based on `claude_code_gitlab_ci_cd_examples/`)
- Generate `reference/gitlab-ci-notes.md` using `templates/gitlab-ci-reference.md`
- SKILL.md should note required variables (`CLAUDE_API_KEY`, optional GitLab MCP), paths, und auf `claude_code_gitlab_ci_cd_instructions/` verweisen

### GitHub Actions Bundle Integration
- Only applies when `Enable_GitHub_Actions_Bundle` is `yes`
- Add `github-actions/claude-workflow.example.yml` (based on `claude_code_github_actions_examples/`)
- Generate `reference/github-actions-notes.md` using `templates/github-actions-reference.md`
- SKILL.md should mention required secrets (`ANTHROPIC_API_KEY`), erklären wie man die Workflow-Datei kopiert, und auf `claude_code_github_actions_instructions/` verweisen
### Scenario Profiles
- `governance`: Emphasise oversight—enable `Enable_Hook_Monitoring`, `Enable_Troubleshooting_Notes`, `Enable_MCP_Server_Notes`, `Enable_MCP_Server_Builder_Notes`; highlight cookbooks under `claude-cookbooks/observability` and compliance guides.
- `data_science`: Focus on analytics/RAG—enable `Enable_Output_Style_Bundle`, `Enable_Agent_Skills_Notes`, `Enable_Skill_Database_Notes`; link to `claude-cookbooks/capabilities/`, `extended_thinking/`, and third-party RAG notebooks.
- `rapid_prototyping`: Lightweight iteration—leave most bundles off, but add `Enable_Headless_Mode_Bundle` and `Enable_MCP_Server_Notes`; reference `claude-cookbooks/tool_use/` quickstarts.
- `custom`: No automatic adjustments; manual flag selection.

Always mention in SKILL.md which profile influenced the setup so reviewers know which defaults were applied.
