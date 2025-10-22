# Test Example for Skills Factory Generator

This file demonstrates how to use the Skills Factory Generator with sample variables to create actual skills.

## Test Case 1: Marketing Domain

### Variables to Use
```
VARIABLES:
- Business_Domain: Marketing
- Target_Use_Cases: Social media content creation, campaign analysis
- Number_of_Skills: 2
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_browser
```

### Expected Output
Should generate two skills:
1. `social-media-content-creator/`
2. `campaign-performance-analyzer/`

Each skill should include:
- SKILL.md with proper YAML frontmatter linking to supporting assets
- Medium complexity Python scripts for automation
- Sample CSV data (1-3 rows)
- sample_prompt.md with proper invocation format referencing key artefacts
- checklists/workflow.md outlining the execution checklist for medium complexity
- forms/validation-update.md capturing validator results and referenced by SKILL.md
- reference/legacy-patterns.md documenting past approaches linked from SKILL.md
- evals/ scenario JSON files for evaluation-driven development
- reference/slash-commands.md and related forms when Slash Command hints are enabled
- Optional resource folders (`reference/`, `playbooks/`) when additional guidance is helpful
- Browser-import ready ZIP file

Ensure the SKILL.md Validation Loop section tells contributors to run validators, record findings in `forms/validation-update.md`, and iterate until clean, while the Current Method block links to `reference/legacy-patterns.md` for historical context and the Evaluation Scenarios section cites the JSON files in `evals/`.

## Test Case 2: HR Domain

### Variables to Use
```
VARIABLES:
- Business_Domain: HR
- Target_Use_Cases: Employee onboarding, performance reviews
- Number_of_Skills: 1
- Overlap_Preference: mutually_exclusive
- Complexity_Level: minimal
- Target_Platform: claude_code
```

### Expected Output
Should generate one skill:
1. `employee-onboarding-assistant/`

With minimal complexity (instructions only, no Python scripts).

## Test Case 3: Finance Domain (Advanced)

### Variables to Use
```
VARIABLES:
- Business_Domain: Finance
- Target_Use_Cases: Expense report processing, financial dashboarding
- Number_of_Skills: 3
- Overlap_Preference: overlapping
- Complexity_Level: advanced
- Target_Platform: claude_api
- Enable_Hook_Monitoring: no
```

### Expected Output
Should generate three skills with overlapping capabilities:
1. `expense-report-processor/`
2. `financial-dashboard-creator/`
3. `budget-analyzer/`

All with advanced Python automation scripts, workflow checklists, and optional resource folders when needed.

## Test Case 4: Claude Code Monitoring

### Variables to Use
```
VARIABLES:
- Business_Domain: DevOps
- Target_Use_Cases: Deployment auditing, observability handoff
- Number_of_Skills: 1
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_code
- Enable_Hook_Monitoring: yes
- Enable_Slash_Command_Hints: yes
```

### Expected Output
Should generate one skill:
1. `deployment-observability-coordinator/`

Deliverables include `hooks/monitoring_hooks.json`, `hooks/README.md`, helper scripts under `hooks/scripts/`, and Slash Command references (`reference/slash-commands.md`, `forms/slash-command-playbook.md`, optional `checklists/slash-command-runbook.md`). SKILL.md must feature both "Hook Monitoring (Optional)" and "Slash Commands & Shortcuts" sections describing activation steps, security notes, and combined `/` workflows. The sample prompt should ask whether to enable monitoring and show the relevant `/hooks` command sequence.
## Test Case 4: Claude Code Monitoring & Plugins

### Variables to Use
```
VARIABLES:
- Business_Domain: DevOps
- Target_Use_Cases: Deployment auditing, observability handoff
- Number_of_Skills: 1
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_code
- Enable_Hook_Monitoring: yes
- Enable_Slash_Command_Hints: yes
- Enable_Plugin_Scaffold: yes
- Enable_Docker_Agent_Bundle: yes
- Enable_Subagent_Notes: yes
- Enable_Troubleshooting_Notes: yes
- Enable_GitLab_CI_Bundle: yes
- Enable_GitHub_Actions_Bundle: yes
- Enable_Headless_Mode_Bundle: yes
- Enable_MCP_Server_Notes: yes
- Enable_MCP_Server_Builder_Notes: yes
```

### Expected Output
Should generate one skill:
1. `deployment-observability-coordinator/`

Deliverables include `hooks/monitoring_hooks.json`, `hooks/README.md`, helper scripts under `hooks/scripts/`, Slash Command references (`reference/slash-commands.md`, `forms/slash-command-playbook.md`, optional `checklists/slash-command-runbook.md`), einen Docker-Agent-Bundle (`docker-agents/` inkl. Scripts und Compose-Vorlage), `headless/incident_response.sh`, `reference/headless-notes.md`, `notebooks/getting_started.ipynb`, `gitlab-ci/claude-job.example.yml`, `reference/gitlab-ci-notes.md`, `github-actions/claude-workflow.example.yml`, `reference/github-actions-notes.md`, `reference/agent-skills-notes.md`, `reference/mcp-server-notes.md`, `reference/mcp-server-builder-notes.md`, `reference/subagents-notes.md`, `reference/troubleshooting-notes.md`, sowie eine Plugin scaffold unter `plugins/deployment-observability-coordinator-plugin/` mit `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, `commands/observability-coordinator.md`, `skills/deployment-observability-coordinator/SKILL.md`, und einem README mit Installationshinweisen. SKILL.md muss "Hook Monitoring (Optional)", "Slash Commands & Shortcuts", "Docker Agent Control (Optional)", "Headless Mode (Optional)", "Getting Started (Optional)", "MCP Servers (Optional)", "MCP Server Builder (Optional)", "GitLab CI/CD (Optional)", "GitHub Actions (Optional)", "Agent Skills (Optional)", "Subagents (Optional)", "Troubleshooting Tips" und "Plugin Distribution (Optional)" dokumentieren.

## Test Case 5: Output Style Guidance

### Variables to Use
```
VARIABLES:
- Business_Domain: Customer Support
- Target_Use_Cases: Incident handoff, postmortem drafting
- Number_of_Skills: 1
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_code
- Enable_Hook_Monitoring: no
- Enable_Slash_Command_Hints: no
- Enable_Plugin_Scaffold: no
- Enable_Docker_Agent_Bundle: no
- Enable_Subagent_Notes: no
- Enable_Troubleshooting_Notes: yes
- Enable_GitLab_CI_Bundle: no
- Enable_GitHub_Actions_Bundle: no
- Enable_Headless_Mode_Bundle: no
- Enable_Output_Style_Bundle: yes
- Enable_Agent_Skills_Notes: no
- Enable_Skill_Database_Notes: no
```

### Expected Output
Should generate one skill:
1. `incident-response-notes-coordinator/`

Deliverables include `output-styles/escalation-response-style.md`, `reference/output-style-notes.md`, and `reference/troubleshooting-notes.md`. SKILL.md must provide an **Output Styles (Optional)** section detailing how to load the style via `/output-style` and when to apply it, mention where the style file resides, and cross-link to the troubleshooting reference. The sample prompt should invite the user to import the style before drafting their notes.

## Validation Checklist

After running the generator with these test cases, validate the output using:

```bash
python scripts/factory_validator.py --batch test-output/
```

### Expected Validation Results

For each generated skill, check:
- ✅ Skill directory name is proper kebab-case
- ✅ SKILL.md has valid YAML frontmatter
- ✅ Description includes "what" AND "when"
- ✅ SKILL.md body is under 500 lines
- ✅ Sample data has 1-3 rows only
- ✅ sample_prompt.md has correct invocation format
- ✅ ZIP file contains all required components
- ✅ Python scripts match complexity level
- ✅ When hook monitoring is enabled, the hooks directory includes config + README referenced by SKILL.md
- ✅ When slash command hints are enabled, slash-command reference/playbook files exist and SKILL.md links to them
- ✅ When plugin scaffolds are enabled, the plugin directory contains `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`, command markdown, skills copy of SKILL.md, a README with install steps, and SKILL.md references the bundle
- ✅ When the docker agent bundle is enabled, the docker-agents directory includes scripts/templates and SKILL.md documents safe usage
- ✅ When agent skills notes are enabled, `reference/agent-skills-notes.md` exists with bundling guidance, pointers to docs/examples, and SKILL.md references the section
- ✅ When MCP server notes are enabled, `reference/mcp-server-notes.md` exists with setup steps, links to CLI/SDK docs, and SKILL.md references the section
- ✅ When MCP server builder notes are enabled, `reference/mcp-server-builder-notes.md` exists with build/evaluation guidance and SKILL.md references it
- ✅ When subagent notes are enabled, `reference/subagents-notes.md` lists recommended agents, `/agents` setup steps, safety guidance, and SKILL.md points to it
- ✅ When the output style bundle is enabled, `output-styles/` includes at least one style with YAML frontmatter and `reference/output-style-notes.md` documents how to install it

## Sample Invocation Test

After generation, test each skill using the provided sample_prompt.md:

Example for `social-media-content-creator`:
```
invoke "social-media-content-creator" Create a LinkedIn post about our new product launch focusing on professional benefits and B2B value proposition.
```

## Expected File Structure

For each skill, verify this structure exists:
```
skill-name-kebab-case/
├── SKILL.md                   (Main skill file)
├── scripts/
│   └── function.py           (Only if medium/advanced complexity)
├── data/
│   └── sample_data.csv       (1-3 rows)
├── examples/
│   └── sample_prompt.md      (Copy-paste ready)
├── reference/
│   └── legacy-patterns.md    (Historical context linked from SKILL.md)
│   └── slash-commands.md     (Slash command catalog, optional)
│   └── subagents-notes.md    (Subagent guidance, optional)
│   └── troubleshooting-notes.md (Troubleshooting quick reference, optional)
├── forms/
│   └── validation-update.md  (Log template for validation loops)
├── playbooks/                (Optional incident/rollback steps)
├── checklists/
│   └── workflow.md           (Required for medium/advanced; add more lists as needed)
│   └── slash-command-runbook.md (Optional slash command sequence)
├── hooks/                    (Monitoring assets, optional)
├── plugins/
│   └── <skill-name>-plugin/  (Plugin scaffold directory, optional)
├── headless/                (Headless scripts, optional)
├── docker-agents/           (Docker agent bundle, optional)
├── gitlab-ci/               (GitLab CI bundle, optional)
├── github-actions/          (GitHub Actions bundle, optional)
├── evals/
│   └── scenario-1.json       (Evaluation baseline; add more as needed)
└── skill-name-kebab-case.zip (Browser import ready)
```

If hook monitoring was disabled, omit the `hooks/` directory entirely.
If slash-command hints were disabled, omit the extra slash-command reference/checklist files.
If plugin scaffolds were disabled, omit the `plugins/` folder entirely.
If the headless bundle was disabled, omit `headless/`.
If the docker agent bundle was disabled, omit `docker-agents/`.
If the GitLab CI bundle was disabled, omit `gitlab-ci/`.
If the GitHub Actions bundle was disabled, omit `github-actions/`.

## Quality Benchmarks

### Performance Standards
- **Generation Time**: < 5 minutes per skill
- **Validation Pass Rate**: 100% for all test cases
- **File Size**: ZIP files under 1MB each
- **Import Success**: All ZIP files import successfully to Claude.ai

### Content Quality Standards
- **Description Clarity**: Clear what/when usage indicators
- **Instruction Quality**: Step-by-step, actionable guidance
- **Example Relevance**: Realistic, domain-specific examples
- **Technical Accuracy**: Proper Python code, CSV formatting

## Troubleshooting Test Cases

### If Validation Fails

1. **Naming Issues**: Check kebab-case conversion
2. **YAML Errors**: Verify frontmatter format
3. **File Missing**: Ensure all required files are generated
4. **Size Issues**: Check SKILL.md length and CSV row count

### If Skills Don't Work in Claude

1. **Description Quality**: Enhance with specific triggers
2. **Sample Prompts**: Test invocation examples
3. **Pattern Injection**: Verify proper format usage
4. **Progressive Disclosure**: Check content organization

## Success Criteria

The Skills Factory Generator is successful when:

1. ✅ All test cases generate valid skills
2. ✅ Validation passes with no errors
3. ✅ Generated skills work in Claude.ai
4. ✅ Sample prompts trigger skills correctly
5. ✅ File structures match specifications
6. ✅ ZIP files import without issues
7. ✅ Different complexity levels work as expected
8. ✅ Domain templates provide relevant content

## Next Steps After Testing

1. **Document Results**: Record generation times and validation outcomes
2. **Refine Templates**: Improve domain templates based on test results
3. **Enhance Validator**: Add any missing validation rules
4. **Create Examples**: Document successful variable combinations
5. **Share with Team**: Test with real-world use cases

---

Use this test file to verify the Skills Factory Generator works correctly before using it for production skill creation.
