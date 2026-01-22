# Content Creation Workspace Setup

## Quick Start (10 minutes)

This workspace gives you a complete content creation system with AI assistance, campaign templates, and organized workflows.

### 1. Clone & Customize (2 minutes)

```bash
git clone [this-repo] your-business-name
cd your-business-name
```

### 2. Set Up Your Directory Structure (1 minute)

```bash
# Rename the template to your business name
mv YourName/ YOURNAME/  # Replace with your actual name
mv client-template/ client-template/  # Keep as template for clients

# Your final structure will be:
# YourName/
#   drafts/ (your content drafts)
#   content/ (published/reference material)
#   .cursor/rules/ (your voice & guidelines)
# client-template/ (duplicate this for each client)
# .cursor/rules/ (global rules, campaigns, frameworks)
```

### 3. Customize Your Voice (3 minutes)

Edit `YourName/.cursor/rules/900-my-voice.mdc`:
- Replace family details with yours
- Update your writing style and tone
- Add your signature phrases and expressions
- Include your business context

### 4. Update Global Rules (2 minutes)

Edit `.cursor/rules/010-global-writing-rules.mdc`:
- Confirm content formats match your needs
- Adjust workflow rules for your process

### 5. Customize Product Information (2 minutes)

Edit `.cursor/rules/products-and-sales-copy.mdc`:
- Replace with your products and pricing
- Update sales copy and positioning
- Include your key testimonials

## What You Get

### ✅ Content Organization System
- Structured drafts by platform (LinkedIn, Twitter, newsletters, blog posts)
- Date-based file naming convention
- Separation between drafts and published content

### ✅ AI Voice Training
- Comprehensive voice guidelines for consistent tone
- Platform-specific content requirements
- Campaign templates and frameworks

### ✅ Campaign Library
- Welcome sequences
- Flash sales (like Paparazzi campaign)
- Launch sequences
- Follow-up campaigns

### ✅ Client Management
- Template structure for client work
- Separate voice guidelines per client
- Organized workflow for multiple businesses

## Using the System

### Daily Content Creation
1. Run `date +%Y-%m-%d` to get today's date
2. Create file: `YourName/drafts/platform/YYYY-MM-DD-topic.md`
3. AI will reference your voice rules automatically
4. Follow content frameworks in `.cursor/rules/030-content-formats.mdc`

### Campaign Creation
1. Use campaign templates in `.cursor/rules/campaigns/`
2. AI will adapt to your voice and products
3. Organize in appropriate drafts folder

### Client Work
1. Duplicate `client-template/` folder for each client
2. Add client voice rules in `client-name/.cursor/rules/900-client-voice.mdc`
3. AI will switch voices based on which folder you're working in

## Advanced Features

### Audience Segmentation
- Built-in segmentation data tracking
- Personalization merge tag usage
- Content targeting by audience type

### Content Repurposing
- Framework for adapting content across platforms
- Voice consistency across all formats
- Systematic content optimization

### Performance Tracking
- Subject line performance data
- Content format guidelines based on results
- Optimization recommendations

## Troubleshooting

### AI Not Following Your Voice?
- Check that you're working in the correct directory
- Ensure your voice rules are complete in `900-my-voice.mdc`
- Ask AI to reference specific voice guidelines

### Campaign Templates Not Working?
- Verify campaign rules are in `.cursor/rules/campaigns/`
- Use the `fetch_rules` command with specific campaign names
- Check that product information is updated

### Content Not Platform-Appropriate?
- Reference `.cursor/rules/030-content-formats.mdc`
- Ask AI to apply specific platform guidelines
- Review content-type specifications

## Support

For questions about using this system:
1. Ask the AI to explain any rule or framework
2. Reference the `.cursor/rules/020-workflow-rules.mdc` for process questions
3. Use `codebase_search` to find examples and patterns

---

**You now have a complete content creation system that scales with your business and maintains voice consistency across all your content.** 