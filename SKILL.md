---
name: skills-factory-generator
description: Generate multiple complete Claude Skills automatically with proper directory structure, validation, and browser-import ready ZIP packages. Use when you need to create multiple skills for a business domain, scale skill creation, or automate skill generation with consistent quality and formatting.
license: Complete terms in LICENSE.txt
---

# Skills Factory Generator

A comprehensive meta-prompt system that transforms simple variable inputs into production-ready Claude Skills, following all best practices from the official Claude Skills documentation.

## Quick Start

### Generate Skills Now

Copy the entire `skills-factory-generator-prompt.md` file into Claude, then add your variables at the end:

```markdown
VARIABLES:
- Business_Domain: Marketing
- Target_Use_Cases: Social media content, campaign analysis
- Number_of_Skills: 2
- Overlap_Preference: mutually_exclusive
- Complexity_Level: medium
- Target_Platform: claude_browser
```

### What You Get

For each skill generated, you'll receive a complete package:

```
/your-skill-name/
├── SKILL.md                   (Main skill file with proper YAML)
├── scripts/
│   └── optional_function.py   (Only if complexity requires it)
├── data/
│   └── sample_data.csv        (1-3 rows of test data)
├── examples/
│   └── sample_prompt.md       (Copy-paste ready invocation)
└── your-skill-name.zip        (Browser-import ready)
```

## Core Features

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

### 🔍 Comprehensive Validation

Use the included validator to ensure quality:

```bash
# Validate single skill
python scripts/factory_validator.py skills/your-skill

# Validate batch of skills
python scripts/factory_validator.py --batch generated-skills/
```

## Domain Templates

### Marketing Skills
- Social media content creation
- Campaign performance analysis
- Brand guideline enforcement

### HR Skills
- Job description optimization
- Performance review generation
- Employee onboarding automation

### Finance Skills
- Expense report processing
- Financial dashboard creation
- Budget analysis and forecasting

### E-Commerce Skills
- Product description optimization
- Customer support automation
- Inventory management analysis

### Healthcare Skills
- Patient education materials
- Clinical documentation assistance
- Administrative workflow automation

## Usage Examples

### Example 1: Marketing Skills

**Input Variables:**
```markdown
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
```markdown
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

## Validation Features

The enhanced validator includes comprehensive checks:

- ✅ **kebab-case naming validation**
- ✅ **YAML frontmatter syntax checking**
- ✅ **Description quality verification** (what + when)
- ✅ **File size limits** (SKILL.md < 500 lines)
- ✅ **Sample data limits** (CSV 1-3 rows max)
- ✅ **Sample prompt format checking**
- ✅ **ZIP content validation**
- ✅ **Python script necessity validation**

## File Structure

```
skills-factory-generator/
├── skills-factory-generator-prompt.md    # Main generator prompt
├── scripts/
│   └── factory_validator.py              # Enhanced validation script
├── templates/
│   └── domain-templates.md               # Business domain templates
├── README-skills-factory.md              # Comprehensive documentation
├── TEST_EXAMPLE.md                       # Test cases and examples
├── SKILL.md                              # This skill file
└── skills-factory-generator.zip          # Distribution package
```

## Implementation Guidelines

### For Best Results

1. **Be Specific with Use Cases**: Instead of "general tasks," use "inventory reporting, customer segmentation"
2. **Choose Appropriate Complexity**: Start with minimal complexity, increase only if needed
3. **Plan for Overlap**: Use "mutually_exclusive" for distinct capabilities, "overlapping" for complementary skills
4. **Consider Your Platform**: claude_browser for individuals, claude_api for organizations, claude_code for developers

### Validation Process

Always validate generated skills before deployment:

1. **Run the validator**: `python scripts/factory_validator.py --batch output/`
2. **Check sample prompts**: Test invocation examples
3. **Import test ZIP**: Verify browser import functionality
4. **Test skill functionality**: Use skills with actual tasks

## Advanced Usage

### Custom Domain Templates

Extend the generator by adding new domain templates in `templates/domain-templates.md`:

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

### Integration Patterns

1. **Team Distribution**: Generate skill packs for different departments
2. **Version Control**: Store generated skills in git repositories
3. **Automated Deployment**: Use CI/CD pipelines for skill validation and deployment
4. **Quality Assurance**: Implement regular skill review and update cycles

## Troubleshooting

### Common Issues

**Skills not triggering in Claude:**
- Check description quality - must include "what" AND "when"
- Ensure description includes relevant keywords
- Test with sample_prompt.md examples

**ZIP files not importing:**
- Ensure ZIP contains proper directory structure
- Check that SKILL.md is in the root of the ZIP
- Validate using the factory_validator.py script

**Validation failures:**
- Run validator for detailed error messages
- Check kebab-case naming conventions
- Verify YAML frontmatter format

### Getting Help

1. **Check validation output**: Detailed error messages guide fixes
2. **Review examples**: Use TEST_EXAMPLE.md for reference
3. **Consult templates**: Domain templates provide quality benchmarks
4. **Test incrementally**: Start with minimal variables, add complexity gradually

## Contributing

To improve the Skills Factory Generator:

1. **Test extensively**: Validate with different domains and complexity levels
2. **Report issues**: Document problems with specific variable combinations
3. **Suggest templates**: Contribute domain-specific templates
4. **Share examples**: Provide successful variable combinations

This meta-prompt system represents a significant advancement in automated skill creation, enabling rapid scaling of Claude capabilities while maintaining strict quality standards and best practices.