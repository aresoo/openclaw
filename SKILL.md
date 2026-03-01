---
name: github-skill-dev
description: GitHub integration for OpenClaw skill development. Automates skill creation, testing, deployment, and iteration. Use when you need to manage OpenClaw skills with GitHub workflows including code generation, testing, CI/CD, and version control.
---

# GitHub Skill Development Integration

This skill provides comprehensive GitHub integration for developing, testing, and deploying OpenClaw skills.

## Core Capabilities

### 1. Skill Project Management
- Initialize new skill projects with proper structure
- Configure GitHub repositories for skill development
- Manage project metadata (name, path, description)

### 2. Code Generation & Testing
- Generate skill code using `trae` or other code generation tools
- Run automated tests for skills
- Validate skill structure and requirements

### 3. GitHub Operations
- Create/commit/push to GitHub repositories
- Manage branches and pull requests
- Trigger CI/CD pipelines

### 4. Iterative Optimization
- Track skill versions and improvements
- Implement feedback loops for continuous improvement
- Deploy updated skills automatically

## Usage Patterns

### Basic Skill Creation
```bash
# Create new skill with specified project name and root path
github-skill-dev create --name "my-skill" --root-path "/Users/th/.openclaw/skills/" [--file-path "optional/subpath"]
```

### Skill Development Workflow
```bash
# 1. Generate code
github-skill-dev generate --skill-name "my-skill" --prompt "Create a skill that does X"

# 2. Test the skill
github-skill-dev test --skill-name "my-skill"

# 3. Commit to GitHub
github-skill-dev commit --skill-name "my-skill" --message "Initial implementation"

# 4. Deploy/update
github-skill-dev deploy --skill-name "my-skill"
```

### Iterative Optimization
```bash
# Review current version
github-skill-dev review --skill-name "my-skill"

# Apply improvements based on feedback
github-skill-dev optimize --skill-name "my-skill" --improvements "list of improvements"

# Version control
github-skill-dev version --skill-name "my-skill" --version "1.1.0"
```

## Required Configuration

Before using this skill, ensure the following are configured:

1. **GitHub Authentication**: `gh auth login` must be configured
2. **OpenClaw Workspace**: Ensure `/Users/th/.openclaw/skills/` exists
3. **Trae CLI**: Install and configure trae for code generation

## File Structure Convention

```
skills/
└── skill-name/
    ├── SKILL.md (required)
    ├── scripts/          # Executable scripts for automation
    ├── references/       # Documentation and reference materials
    └── assets/           # Templates and supporting files
```

## Progressive Disclosure

For detailed usage, see specific reference files:
- [REFERENCES.md](references/REFERENCES.md) - Complete API reference
- [WORKFLOWS.md](references/WORKFLOWS.md) - Common development workflows
- [CONFIGURATION.md](references/CONFIGURATION.md) - Setup and configuration guide
- [EXAMPLES.md](references/EXAMPLES.md) - Real-world examples

## Security Considerations

- All GitHub operations use your existing `gh` CLI authentication
- Code generation uses local `trae` tool without external API calls
- No sensitive data is stored in GitHub unless explicitly configured
- Always review generated code before committing

## Troubleshooting

If operations fail:
1. Check `gh auth status`
2. Verify workspace permissions
3. Ensure required directories exist
4. Review error messages and logs