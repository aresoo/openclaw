# OpenClaw-Trae Usage Guide

## Prerequisites

1. **Trae CLI**: Install trae for AI code generation
2. **SSH Keys**: Ensure SSH keys are configured for GitHub
3. **OpenClaw Workspace**: `/Users/th/.openclaw/skills/` must exist

## Basic Commands

### Generate Code
```bash
# Simple generation
openclaw-trae generate --skill-name "hello-world" --prompt "Create a simple hello world skill"

# With custom parameters
openclaw-trae generate \
  --skill-name "weather-api" \
  --prompt "Create weather API skill with wttr.in integration" \
  --model "qwen-portal/coder-model" \
  --temperature 0.5 \
  --max-tokens 2048
```

### File Path Management
```bash
# Default: skills/hello-world/
openclaw-trae generate --skill-name "hello-world" --prompt "..."

# Custom path: skills/apis/weather-api/
openclaw-trae generate \
  --skill-name "weather-api" \
  --file-path "apis" \
  --prompt "..."

# Nested path: skills/integrations/github/github-issues/
openclaw-trae generate \
  --skill-name "github-issues" \
  --file-path "integrations/github" \
  --prompt "Create GitHub issues integration skill"
```

### Complete Workflow
```bash
# 1. Generate
openclaw-trae generate --skill-name "my-skill" --prompt "Your prompt here"

# 2. Test
openclaw-trae test --skill-name "my-skill"

# 3. Submit to GitHub (auto-configured for aresoo/openclaw)
openclaw-trae submit --skill-name "my-skill" --message "feat: initial implementation"

# 4. Deploy
openclaw-trae deploy --skill-name "my-skill"
```

## Advanced Features

### Iterative Improvement
```bash
# Review current code
openclaw-trae review --skill-name "existing-skill"

# Improve with feedback
openclaw-trae improve \
  --skill-name "existing-skill" \
  --feedback "Add error handling, better documentation, and performance optimizations"

# Version control
openclaw-trae version --skill-name "existing-skill" --version "1.1.0" --tag
```

### Batch Processing
```bash
# Generate multiple skills
for skill in weather github slack; do
  openclaw-trae generate \
    --skill-name "${skill}-integration" \
    --file-path "integrations" \
    --prompt "Create $skill integration for OpenClaw"
done
```

## Troubleshooting

### Common Issues
- **Trae not found**: Install trae CLI
- **SSH authentication**: Run `ssh -T git@github.com` to verify
- **File not found**: Check `--root-path` and `--file-path` parameters
- **Permission denied**: Ensure workspace directory permissions

### Debugging
```bash
# Show configuration
cat ~/.nvm/versions/node/v24.13.1/lib/node_modules/openclaw/skills/openclaw-trae/references/TRADE_REFERENCE.md

# Test SSH connection
ssh -T git@github.com
```

## Next Steps

1. Run `openclaw-trae generate --skill-name "test-skill" --prompt "Create a test skill"` to try it out
2. Explore the reference documentation
3. Customize the templates for your specific needs
4. Set up GitHub Actions for automated CI/CD