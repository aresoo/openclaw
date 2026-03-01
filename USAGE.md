# Usage Guide for github-skill-dev

## Prerequisites

1. **GitHub CLI**: `gh auth login` must be configured
2. **OpenClaw Workspace**: `/Users/th/.openclaw/skills/` should exist
3. **Python 3.8+**: Required for the Python scripts

## Basic Commands

### Initialize a New Skill
```bash
# Simple initialization
github-skill-dev init --name "my-skill"

# With custom path and description
github-skill-dev init --name "weather-api" --file-path "apis" --description "Weather API integration skill"
```

### Generate Code
```bash
# Generate code using AI
github-skill-dev generate --skill-name "my-skill" --prompt "Create a skill that does X"

# With specific model
github-skill-dev generate --skill-name "my-skill" --model "qwen-portal/coder-model" --prompt "..."
```

### Test Skills
```bash
# Basic testing
github-skill-dev test --skill-name "my-skill"

# Verbose testing
github-skill-dev test --skill-name "my-skill" --test-type unit --verbose
```

### GitHub Operations
```bash
# Commit changes
github-skill-dev commit --skill-name "my-skill" --message "feat: initial implementation"

# Push to GitHub
github-skill-dev push --skill-name "my-skill" --branch "main"

# Create pull request (requires additional setup)
github-skill-dev create-pr --skill-name "my-skill" --title "New feature" --body "Description"
```

### Deployment
```bash
# Deploy to development environment
github-skill-dev deploy --skill-name "my-skill" --target-env dev

# Version management
github-skill-dev version --skill-name "my-skill" --version "1.0.0" --tag
```

## File Path Management

### Default Behavior
- Skill files go to: `/Users/th/.openclaw/skills/<skill-name>/`
- `--file-path` parameter creates nested structure:
  - `--file-path "category/subcategory"` → `/Users/th/.openclaw/skills/category/subcategory/<skill-name>/`

### Examples
```bash
# Flat structure
github-skill-dev init --name "database-tool"

# Nested structure
github-skill-dev init --name "postgres-helper" --file-path "databases/postgres"

# Both skills will be in different directories but managed by the same system
```

## Iterative Development Workflow

1. **Create**: `init` → `generate`
2. **Test**: `test` → fix issues
3. **Commit**: `commit` → `push`
4. **Deploy**: `deploy` → verify
5. **Optimize**: `review` → `generate` (improved) → repeat

## Troubleshooting

### Common Issues
- **GitHub authentication**: Run `gh auth status` to verify
- **File not found**: Check `--root-path` and `--file-path` parameters
- **Permission denied**: Ensure workspace directory permissions
- **Command not found**: Verify Python scripts are executable (`chmod +x`)

### Debugging
```bash
# Show detailed status
github-skill-dev status --skill-name "my-skill"

# Check configuration
cat ~/.config/openclaw/github-skill-dev/config.json
```

## Next Steps

1. Run `github-skill-dev init --name "hello-world"` to create your first skill
2. Explore the reference documentation in `references/`
3. Customize the templates for your specific needs
4. Set up GitHub Actions for automated CI/CD