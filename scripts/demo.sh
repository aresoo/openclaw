#!/bin/bash
# Demo script for github-skill-dev

echo "🚀 GitHub Skill Development Demo"
echo "================================"

# Step 1: Initialize a new skill
echo ""
echo "1. Initializing skill..."
mkdir -p /tmp/github-skill-demo
cd /tmp/github-skill-demo

# Create demo skill
cat > SKILL.md << EOF
---
name: demo-skill
description: Demo skill for github-skill-dev testing
---

# Demo Skill

This is a demo skill to test the github-skill-dev integration.
EOF

echo "✓ Skill initialized"

# Step 2: Show basic structure
echo ""
echo "2. Skill structure:"
ls -la

# Step 3: Simulate code generation
echo ""
echo "3. Generating code..."
mkdir -p scripts references assets

cat > scripts/generate.py << 'EOF'
#!/usr/bin/env python3
def main():
    print("Generated code for demo-skill")
    return {"status": "success", "skill": "demo-skill"}

if __name__ == "__main__":
    result = main()
    print(f"Result: {result}")
EOF

chmod +x scripts/generate.py
echo "✓ Code generation simulated"

# Step 4: Test the skill
echo ""
echo "4. Testing skill..."
python scripts/generate.py

# Step 5: Show usage
echo ""
echo "5. Usage examples:"
echo "   github-skill-dev init --name \"my-skill\""
echo "   github-skill-dev generate --skill-name \"my-skill\" --prompt \"Create X\""
echo "   github-skill-dev test --skill-name \"my-skill\""
echo "   github-skill-dev commit --skill-name \"my-skill\" --message \"Initial implementation\""

echo ""
echo "✅ Demo completed! Check the github-skill-dev skill for full functionality."
echo "📁 Skill location: ~/.nvm/versions/node/v24.13.1/lib/node_modules/openclaw/skills/github-skill-dev/"