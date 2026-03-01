# Configuration Guide

## Prerequisites

### 1. GitHub CLI Setup
```bash
# Install GitHub CLI if not already installed
brew install gh

# Authenticate with GitHub
gh auth login
# Follow the prompts to authenticate

# Verify authentication
gh auth status
```

### 2. OpenClaw Workspace Setup
```bash
# Ensure workspace exists
mkdir -p /Users/th/.openclaw/skills/

# Set up git configuration
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Initialize global git ignore
echo "*.log" >> ~/.gitignore_global
echo "node_modules/" >> ~/.gitignore_global
git config --global core.excludesfile ~/.gitignore_global
```

### 3. Trae CLI Setup (for code generation)
```bash
# Install trae (assuming it's available in your system)
# If using npm: npm install -g trae
# Or download from official source

# Configure trae (if needed)
trae config set api-key YOUR_API_KEY
trae config set model gpt-4
```

## Environment Variables

### Required Environment Variables
- `GITHUB_TOKEN`: GitHub personal access token (for API operations)
- `OPENCLAW_WORKSPACE`: Path to OpenClaw workspace (defaults to `/Users/th/.openclaw/`)
- `SKILL_ROOT_PATH`: Default root path for skills (defaults to `/Users/th/.openclaw/skills/`)

### Optional Environment Variables
- `TRADE_MODEL`: Default AI model for code generation
- `DEFAULT_GIT_REMOTE`: Default git remote name (defaults to 'origin')
- `CI_ENVIRONMENT`: CI/CD environment (dev, staging, prod)

## Configuration File

Create `~/.config/openclaw/github-skill-dev/config.json`:
```json
{
  "github": {
    "default_remote": "origin",
    "default_branch": "main",
    "token_env_var": "GITHUB_TOKEN"
  },
  "workspace": {
    "root_path": "/Users/th/.openclaw/skills/",
    "temp_dir": "/tmp/openclaw-skill-dev/"
  },
  "code_generation": {
    "default_model": "qwen-portal/coder-model",
    "max_tokens": 4096,
    "temperature": 0.7
  },
  "testing": {
    "default_timeout": 300,
    "retry_attempts": 3
  },
  "deployment": {
    "default_environments": ["dev", "staging", "prod"],
    "auto_install": true
  }
}
```

## Skill Repository Structure

### Recommended GitHub Repository Structure
```
your-github-repo/
├── skills/
│   └── skill-name/
│       ├── SKILL.md
│       ├── scripts/
│       │   └── deploy.sh
│       ├── references/
│       │   └── API.md
│       └── assets/
│           └── logo.png
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── deploy.yml
├── README.md
├── CHANGELOG.md
└── package.json (optional)
```

## Local Development Setup

### Initialize Local Development Environment
```bash
# Create development directory
mkdir -p ~/dev/openclaw-skills

# Clone your GitHub repository
gh repo clone your-username/your-repo
cd your-repo

# Link to OpenClaw workspace
ln -s $(pwd)/skills /Users/th/.openclaw/skills-dev
```

### Development Workflow Configuration
```bash
# Set up symbolic link for development
export OPENCLAW_SKILL_DEV_PATH="/Users/th/.openclaw/skills-dev"

# Add to shell profile for persistence
echo 'export OPENCLAW_SKILL_DEV_PATH="/Users/th/.openclaw/skills-dev"' >> ~/.zshrc
source ~/.zshrc
```

## Troubleshooting Configuration

### Common Issues and Solutions

#### Issue: GitHub Authentication Failed
- **Solution**: Run `gh auth logout` then `gh auth login`
- **Check**: `gh auth status` should show authenticated user

#### Issue: Permission Denied on Workspace
- **Solution**: `chmod -R 755 /Users/th/.openclaw/skills/`
- **Check**: `ls -la /Users/th/.openclaw/skills/`

#### Issue: Trae Not Found
- **Solution**: Install trae or configure alternative code generator
- **Check**: `which trae` should return path

#### Issue: File Path Resolution Errors
- **Solution**: Use absolute paths or verify environment variables
- **Check**: `echo $SKILL_ROOT_PATH` should show correct path

## Security Best Practices

### Authentication
- Use GitHub App tokens instead of personal access tokens when possible
- Limit token permissions to required scopes only
- Rotate tokens regularly

### Data Handling
- Never commit sensitive data to GitHub
- Use `.gitignore` to exclude configuration files with secrets
- Use environment variables for runtime configuration

### Code Review
- Always review generated code before committing
- Use automated security scanning tools
- Implement code quality checks in CI

## Advanced Configuration

### Custom Code Generation Templates
Create `~/.config/openclaw/github-skill-dev/templates/`:
```
templates/
├── skill-template.md
├── script-template.sh
├── reference-template.md
└── asset-template.json
```

### Plugin System
Configure additional plugins in `config.json`:
```json
{
  "plugins": {
    "testing": ["jest", "pytest", "mocha"],
    "deployment": ["docker", "kubernetes", "serverless"],
    "code_generation": ["trae", "copilot", "cursor"]
  }
}
```

### Logging Configuration
```json
{
  "logging": {
    "level": "info",
    "format": "json",
    "output": "file",
    "file_path": "/Users/th/.openclaw/logs/github-skill-dev.log",
    "rotate_days": 30
  }
}
```