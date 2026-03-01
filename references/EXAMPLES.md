# Real-World Examples

## Example 1: Creating a Weather Skill

### Scenario
Create a weather forecasting skill that integrates with wttr.in API.

### Step-by-Step Implementation

#### 1. Initialize the skill project
```bash
github-skill-dev init --name "weather-forecast" --root-path "/Users/th/.openclaw/skills/" --description "Weather forecasting skill with location-based forecasts"
```

#### 2. Generate code using trae
```bash
github-skill-dev generate --skill-name "weather-forecast" --prompt "Create a weather forecast skill that:
- Uses wttr.in API for current weather and forecasts
- Supports location queries (city, coordinates)
- Handles temperature units (Celsius/Fahrenheit)
- Provides 3-day forecast
- Includes error handling for API failures
- Follows OpenClaw skill conventions"

# Alternative: Use specific model
github-skill-dev generate --skill-name "weather-forecast" --model "qwen-portal/coder-model" --prompt "..."
```

#### 3. Review generated files
```bash
ls -la /Users/th/.openclaw/skills/weather-forecast/
cat /Users/th/.openclaw/skills/weather-forecast/SKILL.md
```

#### 4. Add custom scripts
Create `scripts/fetch_weather.py`:
```python
#!/usr/bin/env python3
import requests
import sys
import json

def get_weather(location, unit='c'):
    url = f"https://wttr.in/{location}?format=j1"
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
        data = response.json()
        
        # Extract relevant weather data
        current = data['current_condition'][0]
        forecast = data['weather'][0]['hourly']
        
        result = {
            'location': location,
            'temperature': current[f'temp_{unit}'],
            'feels_like': current[f'FeelsLike{unit.upper()}'],
            'condition': current['weatherDesc'][0]['value'],
            'humidity': current['humidity'],
            'wind_speed': current['windspeedKmph']
        }
        
        return json.dumps(result, indent=2)
    except Exception as e:
        return json.dumps({'error': str(e)}, indent=2)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: fetch_weather.py <location> [unit]")
        sys.exit(1)
    
    location = sys.argv[1]
    unit = sys.argv[2] if len(sys.argv) > 2 else 'c'
    print(get_weather(location, unit))
```

#### 5. Test the skill
```bash
github-skill-dev test --skill-name "weather-forecast" --test-type unit
# Test specific functionality
python /Users/th/.openclaw/skills/weather-forecast/scripts/fetch_weather.py "London"
```

#### 6. Commit to GitHub
```bash
github-skill-dev commit --skill-name "weather-forecast" --message "feat: initial weather forecast implementation"
github-skill-dev push --skill-name "weather-forecast" --branch "main"
```

## Example 2: Iterative Optimization

### Scenario
Improve an existing "github-issues" skill with better error handling and performance.

#### 1. Review current version
```bash
github-skill-dev status --skill-name "github-issues"
github-skill-dev logs --skill-name "github-issues" --last 3
```

#### 2. Identify improvement areas
Based on testing results, identify:
- Missing error handling for rate limits
- Inefficient API calls
- Poor documentation

#### 3. Generate improvements
```bash
github-skill-dev generate --skill-name "github-issues" --prompt "Improve the github-issues skill by:
- Adding comprehensive error handling for GitHub API rate limits
- Implementing caching for frequent queries
- Improving documentation with examples
- Adding performance metrics collection
- Following OpenClaw best practices for skill development"
```

#### 4. Test improvements
```bash
github-skill-dev test --skill-name "github-issues" --verbose --test-type integration
```

#### 5. Version and deploy
```bash
github-skill-dev version --skill-name "github-issues" --version "2.1.0" --tag
github-skill-dev commit --skill-name "github-issues" --message "feat: v2.1.0 - Enhanced error handling and performance"
github-skill-dev deploy --skill-name "github-issues" --target-env prod
```

## Example 3: Multi-Skill Management

### Scenario
Manage multiple skills in a single repository.

#### 1. Create repository structure
```bash
# Initialize main repository
mkdir -p ~/dev/openclaw-skills
cd ~/dev/openclaw-skills

# Create skill directories
mkdir -p skills/{weather-forecast,github-issues,slack-integration}

# Link to OpenClaw workspace
ln -s $(pwd)/skills /Users/th/.openclaw/skills-dev
```

#### 2. Initialize all skills
```bash
for skill in weather-forecast github-issues slack-integration; do
  github-skill-dev init --name "$skill" --root-path "/Users/th/.openclaw/skills-dev/" --description "Development skill for $skill"
done
```

#### 3. Batch testing
```bash
#!/bin/bash
# test-all-skills.sh
SKILLS=("weather-forecast" "github-issues" "slack-integration")

for skill in "${SKILLS[@]}"; do
  echo "=== Testing $skill ==="
  github-skill-dev test --skill-name "$skill" --test-type unit
  RESULT=$?
  if [ $RESULT -ne 0 ]; then
    echo "❌ $skill failed tests"
  else
    echo "✅ $skill passed tests"
  fi
done
```

#### 4. Bulk deployment
```bash
# Deploy all skills to staging
for skill in "${SKILLS[@]}"; do
  echo "Deploying $skill..."
  github-skill-dev deploy --skill-name "$skill" --target-env staging
done
```

## Example 4: CI/CD Integration

### GitHub Actions Workflow

Create `.github/workflows/skill-ci.yml`:
```yaml
name: Skill CI/CD
on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          
      - name: Install OpenClaw
        run: |
          npm install -g openclaw
          which openclaw
          
      - name: Test all skills
        run: |
          for skill in skills/*; do
            skill_name=$(basename "$skill")
            echo "Testing: $skill_name"
            openclaw github-skill-dev test --skill-name "$skill_name" --test-type unit || echo "Test failed for $skill_name"
          done

  deploy:
    needs: test
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          
      - name: Install OpenClaw
        run: npm install -g openclaw
        
      - name: Deploy skills
        run: |
          for skill in skills/*; do
            skill_name=$(basename "$skill")
            echo "Deploying: $skill_name"
            openclaw github-skill-dev deploy --skill-name "$skill_name" --target-env prod
          done
```

## Example 5: Advanced File Path Usage

### Using Non-Default File Paths

#### Scenario: Organize skills in subdirectories

```bash
# Create skills in organized structure
github-skill-dev init --name "data-analysis" --root-path "/Users/th/.openclaw/skills/" --file-path "analytics/data-analysis" --description "Data analysis skill for CSV processing"

# The skill will be created at:
# /Users/th/.openclaw/skills/analytics/data-analysis/

# Generate code for this structured path
github-skill-dev generate --skill-name "data-analysis" --file-path "analytics/data-analysis" --prompt "Create a CSV analysis skill that supports filtering, aggregation, and visualization"

# Test the skill with its file path
github-skill-dev test --skill-name "data-analysis" --file-path "analytics/data-analysis"
```

#### Multiple skills in same directory
```bash
# Create multiple skills in the same subdirectory
github-skill-dev init --name "csv-reader" --root-path "/Users/th/.openclaw/skills/" --file-path "utils/csv-tools" --description "CSV reading utilities"
github-skill-dev init --name "csv-writer" --root-path "/Users/th/.openclaw/skills/" --file-path "utils/csv-tools" --description "CSV writing utilities"

# Both skills will be in: /Users/th/.openclaw/skills/utils/csv-tools/{csv-reader,csv-writer}
```

## Best Practices from Examples

### 1. Start Simple
- Begin with minimal viable skill
- Add complexity incrementally
- Test after each change

### 2. Leverage Templates
- Use existing skills as templates
- Copy successful patterns
- Adapt to your specific needs

### 3. Automate Repetitive Tasks
- Create shell scripts for common workflows
- Use GitHub Actions for CI/CD
- Implement automated testing

### 4. Document Everything
- Keep detailed CHANGELOG.md
- Document API endpoints and parameters
- Include usage examples in SKILL.md

### 5. Security First
- Never hardcode secrets
- Use environment variables
- Review generated code for security issues