# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a content management and publishing system for multi-platform content creation. The system helps content creators maintain consistency across email, LinkedIn, Twitter/X, Bluesky, and Substack while tracking performance and automating publishing workflows.

## Key Commands

### Client Context Detection
**ALWAYS START HERE**: Run `pwd` to identify current client directory and load appropriate rules.

```bash
pwd  # Identifies current client context (YOURNAME/, jaycampbell.com/, etc.)
```

### Content Publishing Tracking
- `./simple_publish.sh platform trigger content-topic [engagement-notes]` - Track published content with performance metrics

Examples:
```bash
./simple_publish.sh linkedin push algorithm-free-growth-partnerships
```

### MANDATORY Content Development Workflow
**BEFORE ANY CONTENT CREATION - EXECUTE THESE STEPS:**

1. **Context Detection**: Run `pwd` to identify current client directory
2. **MANDATORY Rule Loading**: 
   - First read ALL files in current directory's `.cursor/rules/` 
   - Use Read tool on each .mdc/.md file found
   - Apply these rules as PRIMARY guidance (they override all global rules)
3. **Get Date**: Run `date +%Y-%m-%d` to get accurate date for filenames
4. **Create Content**: Use appropriate `/drafts/` subfolder with `YYYY-MM-DD-topic-description.md` format
5. **Email Subject Lines**: For newsletter/email content, ALWAYS include subject line options section
6. **Voice Verification**: Double-check content matches client-specific voice from loaded rules
7. **Trigger System**: Use psychological trigger system for platform adaptations

**CRITICAL: Never create content without first loading and applying client-specific rules from the current directory.**

### Liquid Code Formatting Rules
**IMPORTANT: When writing Liquid code for email content:**
1. **No spaces after Liquid tags**: Use `{% if condition %}content` NOT `{% if condition %} content`
2. **Use straight apostrophes**: Always use `'` (straight) NOT `'` (curly) in all Liquid conditions and content
3. **Examples**:
   - CORRECT: `{% if subscriber.nk_list_goal == 'grow' %}You want to grow your list`
   - INCORRECT: `{% if subscriber.nk_list_goal == 'grow' %} You want to grow your list`

### Email/Newsletter Content Requirements
**For ALL email and newsletter content, AUTOMATICALLY include this section at the top:**

```markdown
## Subject Line Options

### **Framework-Based Options:**

**Simple Hook Framework (25-40 chars):**
1. "Subject line here" (XX chars)
2. "Another option" (XX chars)

**Story Pivot Framework:**
1. "Personal moment reference" (XX chars)
2. "Simple moment + impact" (XX chars)

**Reality Check Framework:**
1. "Challenge assumption" (XX chars)
2. "Problem + pattern interrupt" (XX chars)

**Quick Win Promise Framework:**
1. "Specific outcome + method" (XX chars)
2. "Clear value proposition" (XX chars)

### **Top Recommendations:**
- **"Best option"** - Reasoning, framework used, audience fit
- **"Second choice"** - Why this works for the audience  
- **"Third option"** - Performance considerations

---
```

**Subject Line Creation Guidelines:**
- Generate 10-15 total options across all frameworks
- Include character counts for each option (critical for mobile optimization)
- Provide 3 top recommendations with detailed reasoning
- Reference client's subject line performance data when available
- Match client voice and avoid generic marketing language
- Follow client-specific subject line frameworks from their rules files

## Architecture & Structure

### Rule Loading Hierarchy
**Rules are applied in this order (later rules override earlier ones):**
1. **Global rules**: `.cursor/rules/` (base layer - universal principles)
2. **Client rules**: `[client-name]/.cursor/rules/` (override layer - brand-specific voice, audience, examples)

**When working in a client directory, ALWAYS:**
- **FIRST ACTION**: Use `pwd` to confirm client context
- **SECOND ACTION**: Use Glob tool to find all `.cursor/rules/*.mdc` and `.cursor/rules/*.md` files in current directory
- **THIRD ACTION**: Use Read tool to load each client rule file found
- **FOURTH ACTION**: Apply client rules as PRIMARY guidance (they completely override global rules)
- **VOICE PRIORITY**: Client voice guidelines supersede all global voice instructions
- **AUDIENCE PRIORITY**: Use client-specific segmentation data and audience insights
- **PRODUCT PRIORITY**: Reference client-specific products and positioning only

### Content Organization
- **Client workspaces**: Each person/brand has their own folder (`YOURNAME/`, `jaycampbell.com/`, `Client-Template/`, etc.)
- **Draft system**: Content starts in `/drafts/` organized by platform (linkedin/, twitter/, newsletters/, etc.)
- **Published tracking**: Completed content moves to `/content/` with performance data
- **Layered rule system**: Global rules + client-specific overrides

### Key Directories
- `.cursor/rules/` - Global writing rules, workflow guidelines, content formats (BASE LAYER)
- `[client]/.cursor/rules/` - Client-specific rules that override global ones (OVERRIDE LAYER)
- `[client]/drafts/` - Client-specific content creation workspace
- `[client]/content/` - Client-specific published content with performance tracking

### Psychological Trigger System
Content is created in multiple versions using these triggers:
- **confirmation_bias** - Reinforcing existing beliefs
- **negativity_bias** - Highlighting problems/solutions  
- **push** - Direct call to action
- **pull** - Creating curiosity
- **universal** - Broad, relatable messaging
- **ny_style** - Blunt, straightforward approach

### Content File Format
Platform files contain multiple trigger versions:
```markdown
# Platform Posts - Topic Description
*Based on: source-file.md*

## Platform Versions

```platform: trigger_name
[Content here following platform specifications]
```

```platform: another_trigger
[Different version here]
```
```

## Important Automation Rules

### Auto-Track Published Posts
When user mentions publishing content, automatically run `simple_publish.sh` without asking for confirmation.

**Trigger phrases to watch for**:
- "posted it live"
- "published the [trigger] version" 
- "went live with"
- "shared on [platform]"
- "just put this on"
- "I posted [trigger] in [platform]"
- "I posted [platform]"
- "posted [trigger] version for [platform]"

**Required info to extract**:
1. Platform (linkedin, twitter, bluesky, substack)
2. Trigger type (push, universal, confirmation_bias, etc.)
3. Content topic (current content being worked with)

**Action to take**:
- Immediately run `./simple_publish.sh platform trigger content-topic`
- Do NOT ask for confirmation
- Extract platform, trigger, and topic from user's statement
- Use the most recent content topic being worked on if not explicitly stated

### Content Creation Process
1. **Newsletter first**: Start with main email content in `newsletters/`
2. **Platform adaptation**: Create separate files for each platform
3. **Trigger variations**: Use psychological trigger system for multiple versions
4. **Performance tracking**: Automatically track when content is published

## Content Quality Standards

### Email Newsletter Requirements
- **Structure**: Hook → Story → Lesson → Action
- **Length**: 300-600 words (2-4 minute read)
- **Subject lines**: 35-45 characters optimal
- **Personalization**: Use merge tags like `{{ subscriber.first_name }}`

### Platform-Specific Specs
- **LinkedIn**: 400-1,500 characters, professional tone, no hashtags
- **Twitter/X**: 280 characters max, engaging hooks
- **Bluesky**: 250 characters max, authentic engagement focus
- **Substack**: 260 characters max, newsletter subscription focus

### Audience Segmentation
Primary audience characteristics (from survey data):
- 78.7% have lists under 2k subscribers (beginners + small lists)
- 57.7% primary goal is list growth
- 46.8% use ConvertKit (53.2% use other platforms)
- 65.7% are coaches, course creators, or freelancers

### Voice Guidelines
Content should be:
- Professional but approachable
- Confident without being arrogant
- Value-driven with actionable insights
- Authentic and human
- Platform-appropriate while maintaining consistency

## File Naming Conventions
- Drafts: `YYYY-MM-DD-brief-description.md`
- Published: `YYYY-MM-DD-trigger-content-topic.md`
- Always use current date from `date +%Y-%m-%d` command

## Key Configuration Files

### Global Rules (Base Layer)
- `.cursor/rules/010-global-writing-rules.mdc` - Universal writing principles
- `.cursor/rules/020-workflow-rules.mdc` - AI assistant workflow guidelines  
- `.cursor/rules/030-content-formats.mdc` - Platform-specific requirements

### Client Rules (Override Layer)
- `[client]/.cursor/rules/930-segmentation-data.mdc` - Client-specific audience data
- `[client]/.cursor/rules/940-client-product-information.md` - Client products/positioning
- `[client]/.cursor/rules/[other-client-rules].mdc` - Voice, examples, brand guidelines

## MANDATORY Content Creation Checklist
**NEVER CREATE CONTENT WITHOUT COMPLETING ALL STEPS:**

### Pre-Creation (Required):
- [ ] **Context Detection**: `pwd` command executed to confirm client directory
- [ ] **Rule Discovery**: Glob tool used to find all `.cursor/rules/*.mdc` and `.cursor/rules/*.md` files
- [ ] **Rule Loading**: Read tool used on EACH client rule file found
- [ ] **Rule Application**: Client rules applied as PRIMARY guidance (override all global rules)

### During Creation (Required):
- [ ] **Voice Match**: Content written in client-specific voice (NOT global voice)
- [ ] **Audience Targeting**: Uses client segmentation data and pain points
- [ ] **Product Integration**: References client-specific products/positioning when relevant
- [ ] **Platform Specs**: Meets platform-specific requirements
- [ ] **Engagement Strategy**: Uses client-preferred engagement tactics

### Post-Creation (Required):
- [ ] **Voice Verification**: Content re-read to ensure client voice consistency
- [ ] **File Naming**: Uses proper `YYYY-MM-DD-topic.md` convention
- [ ] **Client Value**: Provides specific value to client's target audience segments
- [ ] **Trigger Documentation**: Notes psychological trigger used (if applicable)

**FAILURE TO COMPLETE THIS CHECKLIST RESULTS IN GENERIC, OFF-BRAND CONTENT**

---

# CRITICAL AI ASSISTANT INSTRUCTIONS

## Content Creation Protocol
**BEFORE ANY CONTENT CREATION TASK:**

1. **ALWAYS execute `pwd` first** to identify client context
2. **ALWAYS use Glob tool** to discover client rules: `**/.cursor/rules/*.mdc` and `**/.cursor/rules/*.md`
3. **ALWAYS use Read tool** to load each client rule file discovered
4. **NEVER create content** until client-specific rules are loaded and understood
5. **CLIENT RULES OVERRIDE EVERYTHING** - Global rules are fallback only

## Rule Priority System
- **Level 1 (HIGHEST)**: Client-specific rules in `[current-directory]/.cursor/rules/`
- **Level 2 (FALLBACK)**: Global rules in `.cursor/rules/`
- **VOICE RULE**: If in client directory, use ONLY client voice guidelines
- **AUDIENCE RULE**: If in client directory, use ONLY client segmentation data
- **PRODUCT RULE**: If in client directory, reference ONLY client products

## Failure Prevention
- **NEVER assume voice** - always load client voice rules first
- **NEVER use generic examples** - load client-specific examples first
- **NEVER guess audience** - load client segmentation data first
- **If no client rules found** - ask user to verify directory or create client rules

---