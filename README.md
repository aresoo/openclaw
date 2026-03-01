# OpenClaw-Trae Integration

AI-powered skill development for OpenClaw using trae.

## Features

- 🤖 **Trae Code Generation**: Control trae to generate OpenClaw skills
- 🚀 **Automated GitHub Workflow**: Generate → Test → Commit → Push → Deploy
- 🔁 **Iterative Optimization**: Continuous improvement loop
- 📁 **Flexible Structure**: Custom project names and paths
- 🔐 **SSH Security**: Uses your existing SSH keys for GitHub authentication

## Quick Start

### Generate a new skill
```bash
openclaw-trae generate --skill-name "my-skill" --prompt "Create a skill that does X"
```

### Test and submit
```bash
openclaw-trae test --skill-name "my-skill"
openclaw-trae submit --skill-name "my-skill" --message "feat: initial implementation"
```

## Configuration

- **GitHub**: Uses SSH (`git@github.com:aresoo/openclaw.git`)
- **Trae**: Requires trae CLI installed
- **Workspace**: `/Users/th/.openclaw/skills/`

## Documentation

- [Trae Reference](references/TRADE_REFERENCE.md)
- [Workflows](references/WORKFLOW.md)

## Status
✅ Ready for use - all files generated and configured for your GitHub repository