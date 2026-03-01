---
name: openclaw-trae
description: OpenClaw integration with trae for AI-powered code generation, GitHub submission, testing, and deployment. Use when you need OpenClaw to control trae for writing code, then automatically submit to GitHub and iterate on improvements.
---

# OpenClaw-Trae Integration

This skill enables OpenClaw to control the trae AI coding tool for end-to-end skill development.

## Core Capabilities

### 1. Trae Code Generation
- Control trae to generate code based on prompts
- Configure trae parameters (model, temperature, max tokens)
- Handle trae output formatting and validation

### 2. Automated GitHub Workflow
- Generate code → Test → Commit → Push → Deploy
- Auto-submit generated skills to GitHub repository
- Version control and release management

### 3. Iterative Optimization
- Review generated code quality
- Apply improvements based on feedback
- Continuous refinement loop

## Usage Patterns

### Basic Code Generation
```bash
# Generate code with trae
openclaw-trae generate --prompt "Create a weather skill that uses wttr.in API" --skill-name "weather-skill"

# With custom parameters
openclaw-trae generate --prompt "Implement GitHub issue tracker" --skill-name "github-issues" --model "qwen-portal/coder-model" --temperature 0.5
```

### Complete Development Workflow
```bash
# 1. Generate code
openclaw-trae generate --skill-name "my-skill" --prompt "Create X functionality"

# 2. Test the generated code
openclaw-trae test --skill-name "my-skill"

# 3. Submit to GitHub (auto-configured for aresoo/openclaw)
openclaw-trae submit --skill-name "my-skill" --message "feat: initial implementation"

# 4. Deploy to OpenClaw
openclaw-trae deploy --skill-name "my-skill"
```

### Iterative Improvement
```bash
# Review current version
openclaw-trae review --skill-name "existing-skill"

# Improve based on feedback
openclaw-trae improve --skill-name "existing-skill" --feedback "Add error handling and better documentation"

# Version and release
openclaw-trae version --skill-name "existing-skill" --version "1.1.0" --tag
```

## Required Configuration

1. **Trae CLI**: Install and configure trae for code generation
2. **GitHub SSH**: Ensure SSH keys are configured for `git@github.com`
3. **OpenClaw Workspace**: `/Users/th/.openclaw/skills/` must exist

## File Structure Convention

```
skills/
└── openclaw-trae/
    ├── SKILL.md (required)
    ├── scripts/          # Trae control scripts
    ├── references/       # Trae documentation and examples
    └── assets/           # Templates and supporting files
```

## Security Considerations

- All GitHub operations use your existing SSH authentication
- Code generation uses local trae tool without external API calls
- No sensitive data is stored in GitHub unless explicitly configured
- Always review generated code before committing