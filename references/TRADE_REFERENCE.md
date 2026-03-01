# Trae Integration Reference

## Trae Command Syntax

### Basic Code Generation
```
trae generate --prompt "<your prompt>" [--model <model-name>] [--temperature <0.0-1.0>] [--max-tokens <number>]
```

### Trae Configuration
```
trae config set api-key YOUR_API_KEY
trae config set model gpt-4
trae config set temperature 0.7
```

## OpenClaw-Trae CLI Commands

### Generate Code
```
openclaw-trae generate --skill-name <name> [--prompt <prompt>] [--model <model>] [--temperature <temp>] [--max-tokens <tokens>] [--root-path <path>] [--file-path <subpath>]
```

### Test Generated Code
```
openclaw-trae test --skill-name <name> [--test-type <unit/integration>] [--verbose]
```

### GitHub Submission
```
openclaw-trae submit --skill-name <name> [--message <commit-message>] [--branch <branch>] [--remote <remote>]
```

### Deployment
```
openclaw-trae deploy --skill-name <name> [--target-env <env>] [--dry-run]
```

### Version Management
```
openclaw-trae version --skill-name <name> --version <version> [--tag]
```

## Parameter Details

### Required Parameters
- `--skill-name`: Skill name (required)
- `--prompt`: Generation prompt (required for generate command)

### Optional Parameters
- `--root-path`: Base path for skills (default: `/Users/th/.openclaw/skills/`)
- `--file-path`: Subdirectory path (non-required, defaults to skill name)
- `--model`: AI model for trae (default: `qwen-portal/coder-model`)
- `--temperature`: Creativity level (0.0-1.0, default: 0.7)
- `--max-tokens`: Maximum output tokens (default: 4096)
- `--message`: Commit message for GitHub submission
- `--branch`: Git branch (default: `main`)
- `--remote`: Git remote (default: `origin`, but configured for `git@github.com:aresoo/openclaw.git`)

## Exit Codes

- `0`: Success
- `1`: General error
- `2`: Configuration error
- `3`: Trae execution error
- `4`: GitHub authentication error
- `5`: File system error
- `6`: Test failure
- `7`: Deployment error