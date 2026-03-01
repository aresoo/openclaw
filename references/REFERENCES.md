# GitHub Skill Development API Reference

## Command Syntax

### Project Initialization
```
github-skill-dev init --name <skill-name> [--root-path <path>] [--file-path <optional-subpath>] [--description <description>]
```

### Code Generation
```
github-skill-dev generate --skill-name <name> [--prompt <generation-prompt>] [--model <model-name>] [--target-dir <directory>]
```

### Testing
```
github-skill-dev test --skill-name <name> [--test-type <unit/integration/e2e>] [--verbose]
```

### GitHub Operations
```
github-skill-dev commit --skill-name <name> --message <commit-message> [--branch <branch-name>] [--force]
github-skill-dev push --skill-name <name> [--remote <remote-name>] [--branch <branch-name>]
github-skill-dev create-pr --skill-name <name> --title <pr-title> --body <pr-body> [--base-branch <branch>]
```

### Deployment
```
github-skill-dev deploy --skill-name <name> [--target-env <env>] [--dry-run]
github-skill-dev install --skill-name <name> [--local-only] [--force]
```

### Version Management
```
github-skill-dev version --skill-name <name> --version <version-string> [--tag]
github-skill-dev release --skill-name <name> --version <version-string> [--notes <release-notes>]
```

### Status & Monitoring
```
github-skill-dev status --skill-name <name>
github-skill-dev logs --skill-name <name> [--last <number>]
```

## Parameter Details

### Required Parameters
- `--name` or `-n`: Skill name (required for most operations)
- `--root-path`: Base path for skill projects (defaults to `/Users/th/.openclaw/skills/`)
- `--message`: Commit message (required for commit operations)

### Optional Parameters
- `--file-path`: Subdirectory path within root (non-required, defaults to skill name)
- `--description`: Skill description for metadata
- `--prompt`: Generation prompt for AI code generation
- `--model`: AI model to use for code generation
- `--test-type`: Type of tests to run (unit, integration, e2e)
- `--branch`: Git branch name (defaults to main/master)
- `--remote`: Git remote name (defaults to origin)
- `--target-env`: Deployment environment (dev, staging, prod)
- `--verbose`: Enable detailed output
- `--dry-run`: Show what would happen without executing

## Exit Codes

- `0`: Success
- `1`: General error
- `2`: Configuration error
- `3`: GitHub authentication error
- `4`: File system error
- `5`: Code generation error
- `6`: Test failure
- `7`: Deployment error