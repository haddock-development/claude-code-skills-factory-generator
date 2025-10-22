# Business Domain Templates for Skills Factory Generator

This file contains domain-specific templates and patterns that the Skills Factory Generator can use to create relevant, high-quality skills for different business contexts.

## Supplementary Resource Ideas
- **reference/**: Domain cheat sheets (API matrices, compliance guides, compatibility notes) plus a `legacy-patterns.md` capturing deprecated approaches
- **forms/**: Daily update templates, request forms, validation logs (e.g., `validation-update.md`)
- **playbooks/**: Incident response, rollback instructions, escalation steps
- **checklists/**: Validation lists, launch readiness, QA sign-offs (always include a `workflow.md` checklist for medium or advanced complexity outputs)
- **evals/**: JSON scenarios detailing sample tasks, expected behaviour, and scoring tips
- **Slash command assets**: `reference/slash-commands.md`, `forms/slash-command-playbook.md`, and optional runbooks describing `/` workflows

Incorporate up to four of these folders per skill when they reinforce the core workflow, and link to them from SKILL.md so Claude can load them on demand. When you add `evals/`, reference the JSON filenames inside the Evaluation Scenarios section. When you add Slash command assets, remind users the commands are optional and must be triggered manually.

## Marketing Domain Templates

### Core Marketing Capabilities
1. **Content Creation Skills**
   - Blog post writing, social media content, email newsletters
   - Focus on brand voice, SEO optimization, engagement metrics

2. **Campaign Analysis Skills**
   - Performance tracking, A/B testing analysis, ROI calculation
   - Focus on data interpretation, insight generation, recommendations

3. **Brand Management Skills**
   - Brand guideline enforcement, tone consistency, visual identity
   - Focus on compliance, brand assets, messaging consistency

### Marketing Skill Templates

Suggested supplemental files:
- `reference/marketing-guidelines.md`
- `checklists/workflow.md` (medium/advanced)
- `evals/social-campaign.json`
- `reference/slash-commands.md` (if including command shortcuts)

#### Social Media Content Creator
```
name: social-media-content-creator
description: Create engaging social media content for multiple platforms with brand-consistent messaging and optimal formatting. Use when creating posts for Instagram, Twitter, LinkedIn, or Facebook that require platform-specific formatting and engagement optimization.

Core Capabilities:
- Platform-specific content adaptation
- Hashtag optimization and trending topic integration
- Brand voice consistency across platforms
- Engagement optimization (CTAs, timing, format)

Complexity Levels:
- Minimal: Content templates and best practices
- Medium: Basic analytics integration, performance suggestions
- Advanced: Automated A/B testing, sentiment analysis integration
```

#### Email Campaign Analyzer
```
name: email-campaign-analyzer
description: Analyze email campaign performance data, generate insights, and provide actionable recommendations for improvement. Use when reviewing open rates, click-through rates, conversion data, or comparing campaign performance over time.

Core Capabilities:
- Campaign performance metric analysis
- Benchmark comparison against industry standards
- Subject line effectiveness evaluation
- Segmentation and personalization recommendations

Complexity Levels:
- Minimal: Metric interpretation and basic insights
- Medium: Trend analysis, cohort comparisons
- Advanced: Predictive modeling, automated optimization suggestions
```

## HR Domain Templates

### Core HR Capabilities
1. **Recruitment Skills**
   - Job description writing, candidate screening, interview preparation
   - Focus on compliance, diversity, best practice hiring

2. **Employee Management Skills**
   - Performance reviews, onboarding workflows, policy documentation
   - Focus on consistency, compliance, employee experience

3. **Communication Skills**
   - Internal announcements, policy updates, HR documentation
   - Focus on clarity, tone, legal compliance

### HR Skill Templates

Suggested supplemental files:
- `reference/hr-policy-reference.md`
- `forms/validation-update.md`
- `evals/onboarding-scenario.json`
- `forms/slash-command-playbook.md` (when relevant to onboarding workflows)

#### Job Description Optimizer
```
name: job-description-optimizer
description: Create and optimize job descriptions for maximum candidate attraction while ensuring compliance and inclusivity. Use when writing new job postings, improving existing descriptions, or tailoring content for specific platforms and audiences.

Core Capabilities:
- Inclusive language optimization
- Requirements prioritization and categorization
- Salary transparency and benefits highlighting
- Platform-specific formatting (LinkedIn, Indeed, company careers)

Complexity Levels:
- Minimal: Templates and writing guidelines
- Medium: Market rate integration, skill gap analysis
- Advanced: AI-powered candidate matching, diversity optimization
```

#### Performance Review Generator
```
name: performance-review-generator
description: Generate comprehensive performance reviews with specific examples, measurable achievements, and development goals. Use when conducting employee evaluations, creating review templates, or providing structured feedback for team members.

Core Capabilities:
- STAR method integration for specific examples
- Measurable goal setting and progress tracking
- Development planning and career path guidance
- Consistent evaluation criteria across roles

Complexity Levels:
- Minimal: Review templates and writing frameworks
- Medium: Integration with goal tracking, automated progress summaries
- Advanced: 360-degree feedback compilation, predictive performance analytics
```

## Finance Domain Templates

### Core Finance Capabilities
1. **Financial Reporting Skills**
   - Report generation, data visualization, executive summaries
   - Focus on accuracy, compliance, stakeholder communication

2. **Data Analysis Skills**
   - Trend analysis, variance explanation, forecasting
   - Focus on methodology, accuracy, business insights

3. **Compliance Skills**
   - Regulatory documentation, audit preparation, policy enforcement
   - Focus on accuracy, completeness, risk management

### Finance Skill Templates

Suggested supplemental files:
- `reference/finance-controls.md`
- `checklists/workflow.md`
- `evals/reporting-baseline.json`
- `checklists/slash-command-runbook.md` (optional command sequences for audits)

#### Expense Report Processor
```
name: expense-report-processor
description: Process and categorize expense reports with policy compliance checking and receipt validation. Use when reviewing employee expenses, validating receipts against company policy, or preparing expense reports for approval and payment.

Core Capabilities:
- Expense categorization and policy validation
- Receipt verification and data extraction
- Currency conversion and tax calculation
- Approval workflow preparation

Complexity Levels:
- Minimal: Policy checking templates and categorization guides
- Medium: OCR integration for receipt processing, automated validation
- Advanced: Real-time policy checking, predictive compliance flagging
```

#### Financial Dashboard Creator
```
name: financial-dashboard-creator
description: Create comprehensive financial dashboards with key metrics, trend analysis, and visualizations for executive reporting. Use when preparing monthly financial reports, creating investor updates, or building performance tracking dashboards.

Core Capabilities:
- KPI selection and prioritization
- Data visualization best practices
- Trend analysis and variance explanation
- Executive summary generation

Complexity Levels:
- Minimal: Dashboard templates and metric definitions
- Medium: Automated data integration, dynamic visualization
- Advanced: Predictive analytics, anomaly detection, automated insights
```

## E-Commerce Domain Templates

### Core E-Commerce Capabilities
1. **Product Management Skills**
   - Product descriptions, inventory analysis, pricing strategies
   - Focus on conversion optimization, SEO, competitive positioning

2. **Customer Experience Skills**
   - Customer support responses, personalization, user journey optimization
   - Focus on satisfaction, retention, conversion optimization

3. **Operations Skills**
   - Inventory management, order processing, logistics optimization
   - Focus on efficiency, cost reduction, customer satisfaction

### E-Commerce Skill Templates

Suggested supplemental files:
- `reference/ecommerce-style-guide.md`
- `reference/slash-commands.md` (for marketplace or support automations)
- `playbooks/rollback-playbook.md`
- `evals/listing-improvement.json`

#### Product Description Optimizer
```
name: product-description-optimizer
description: Create compelling, SEO-optimized product descriptions that drive conversion and clearly communicate value propositions. Use when writing new product descriptions, improving existing listings, or optimizing content for search engines and customer engagement.

Core Capabilities:
- SEO keyword integration and readability optimization
- Feature-benefit translation and value proposition highlighting
- Specification formatting and technical detail organization
- Brand voice consistency across product catalog

Complexity Levels:
- Minimal: Description templates and writing guidelines
- Medium: Competitor analysis integration, SEO scoring
- Advanced: A/B testing optimization, conversion rate prediction
```

#### Customer Support Responder
```
name: customer-support-responder
description: Generate professional, empathetic customer support responses that resolve issues efficiently while maintaining brand voice and compliance. Use when responding to customer inquiries, handling complaints, or creating support documentation and templates.

Core Capabilities:
- Issue classification and priority assessment
- Empathetic communication with resolution focus
- Brand voice consistency and policy compliance
- Escalation criteria and documentation

Complexity Levels:
- Minimal: Response templates and communication guidelines
- Medium: Sentiment analysis integration, suggested responses
- Advanced: Automated ticket routing, predictive issue resolution
```

## Healthcare Domain Templates

### Core Healthcare Capabilities
1. **Documentation Skills**
   - Patient records, clinical documentation, compliance reporting
   - Focus on accuracy, privacy, regulatory compliance

2. **Patient Communication Skills**
   - Patient education materials, appointment communications, care instructions
   - Focus on clarity, empathy, health literacy

3. **Administrative Skills**
   - Scheduling, billing, insurance processing, regulatory reporting
   - Focus on efficiency, accuracy, compliance

### Healthcare Skill Templates

#### Patient Education Material Creator
```
name: patient-education-material-creator
description: Create clear, accessible patient education materials that explain medical conditions, treatments, and care instructions in appropriate language. Use when developing patient handouts, care instructions, or educational content for different health literacy levels.

Core Capabilities:
- Health literacy level adaptation
- Medical terminology simplification
- Visual aid recommendations and layout optimization
- Care instruction sequencing and comprehension

Complexity Levels:
- Minimal: Education templates and readability guidelines
- Medium: Integration with specific conditions, multilingual support
- Advanced: Personalized content generation, interactive education materials
```

#### Clinical Documentation Assistant
```
name: clinical-documentation-assistant
description: Assist in creating comprehensive clinical documentation with proper medical terminology, compliance standards, and clear patient information. Use when documenting patient encounters, creating care plans, or preparing clinical summaries for handoffs.

Core Capabilities:
- Medical terminology accuracy and standardization
- SOAP note formatting and comprehensive documentation
- Privacy compliance and secure information handling
- Clinical decision support integration

Complexity Levels:
- Minimal: Documentation templates and formatting guidelines
- Medium: Integration with clinical guidelines, automated coding suggestions
- Advanced: Real-time decision support, predictive documentation completion
```

## Template Usage Guidelines

### Selecting Appropriate Templates
1. **Domain Matching**: Choose templates that align with the business domain
2. **Complexity Alignment**: Match complexity level to technical requirements
3. **Integration Planning**: Consider how skills will work together
4. **Scalability Considerations**: Plan for future expansion and maintenance

### Customization Guidelines
1. **Brand Voice Integration**: Adapt templates to match organizational communication style
2. **Process Alignment**: Ensure workflows match existing business processes
3. **Compliance Requirements**: Incorporate industry-specific regulations and standards
4. **Technical Integration**: Plan for system compatibility and data flow

### Quality Assurance
1. **Template Validation**: Regularly review and update templates for accuracy
2. **User Feedback Collection**: Gather input from actual users for improvement
3. **Performance Monitoring**: Track skill effectiveness and usage patterns
4. **Continuous Improvement**: Update templates based on changing business needs

These templates provide a foundation for creating high-quality, domain-specific skills that address real business needs while maintaining consistency and best practices across the skill ecosystem.
