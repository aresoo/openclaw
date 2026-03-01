# Common Development Workflows

## 1. New Skill Creation Workflow

### Step 1: Initialize Project
```bash
github-skill-dev init --name "weather-forecast" --root-path "/Users/th/.openclaw/skills/" --description "Weather forecasting skill with location-based forecasts"
```

### Step 2: Generate Code Structure
```bash
github-skill-dev generate --skill-name "weather-forecast" --prompt "Create a weather forecast skill that uses wttr.in API and supports location queries, temperature units, and forecast periods"
```

### Step 3: Review and Refine
```bash
# Review generated files
ls -la /Users/th/.openclaw/skills/weather-forecast/

# Edit SKILL.md as needed
nano /Users/th/.openclaw/skills/weather-forecast/SKILL.md
```

### Step 4: Test Locally
```bash
github-skill-dev test --skill-name "weather-forecast" --test-type unit
```

### Step 5: Commit to GitHub
```bash
github-skill-dev commit --skill-name "weather-forecast" --message "Initial implementation of weather forecast skill"
github-skill-dev push --skill-name "weather-forecast" --branch "main"
```

### Step 6: Create Pull Request (if needed)
```bash
github-skill-dev create-pr --skill-name "weather-forecast" --title "feat: weather forecast skill" --body "Initial implementation of weather forecasting functionality"
```

## 2. Iterative Optimization Workflow

### Step 1: Review Current State
```bash
github-skill-dev status --skill-name "existing-skill"
github-skill-dev logs --skill-name "existing-skill" --last 5
```

### Step 2: Identify Improvements
```bash
# Based on feedback or testing results
github-skill-dev review --skill-name "existing-skill"
```

### Step 3: Implement Improvements
```bash
# Generate improved code
github-skill-dev generate --skill-name "existing-skill" --prompt "Improve the existing skill by adding error handling, better documentation, and performance optimizations"

# Or manually edit files
nano /Users/th/.openclaw/skills/existing-skill/SKILL.md
```

### Step 4: Test Changes
```bash
github-skill-dev test --skill-name "existing-skill" --verbose
```

### Step 5: Version and Deploy
```bash
github-skill-dev version --skill-name "existing-skill" --version "1.1.0" --tag
github-skill-dev commit --skill-name "existing-skill" --message "feat: v1.1.0 - Improved error handling and documentation"
github-skill-dev deploy --skill-name "existing-skill" --target-env prod
```

## 3. CI/CD Integration Workflow

### Step 1: Configure GitHub Actions
Create `.github/workflows/ci.yml` in your skill repository:
```yaml
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      - name: Install dependencies
        run: npm install -g openclaw
      - name: Test skill
        run: openclaw github-skill-dev test --skill-name ${{ github.event.repository.name }}
```

### Step 2: Enable Auto-deployment
```yaml
name: Deploy
on:
  push:
    branches: [main]
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Deploy skill
        run: |
          npm install -g openclaw
          openclaw github-skill-dev deploy --skill-name ${{ github.event.repository.name }} --target-env staging
```

## 4. Multi-skill Management Workflow

### Batch Operations
```bash
# List all skills
ls -la /Users/th/.openclaw/skills/

# Test all skills
for skill in /Users/th/.openclaw/skills/*; do
  skill_name=$(basename "$skill")
  echo "Testing: $skill_name"
  github-skill-dev test --skill-name "$skill_name" --test-type unit
done

# Update all skills
for skill in /Users/th/.openclaw/skills/*; do
  skill_name=$(basename "$skill")
  github-skill-dev version --skill-name "$skill_name" --version "2.0.0" --tag
done
```

## Best Practices

### File Path Management
- Use `--file-path` parameter for nested structures: `--file-path "subfolder/my-skill"`
- Default behavior: skill files go directly under root path
- Keep file paths simple and avoid deep nesting

### Version Control Strategy
- Use semantic versioning (MAJOR.MINOR.PATCH)
- Tag releases with `--tag` flag
- Maintain changelog in `CHANGELOG.md`

### Testing Strategy
- Unit tests: Validate individual components
- Integration tests: Test skill integration with OpenClaw
- E2E tests: Full end-to-end workflow testing

### Security Considerations
- Never store secrets in skill code
- Use environment variables for sensitive data
- Review generated code before committing
- Use `--dry-run` for dangerous operations first