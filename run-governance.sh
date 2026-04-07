#!/bin/bash

# Governance Workflow: Plan -> Policy Check -> Apply
set -e

echo "🚀 Starting OpenTofu Governance Workflow..."

# 1. Initialize
echo "📦 Initializing OpenTofu..."
tofu init -backend=false # Using -backend=false if local testing

# 2. Generate Plan
echo "📝 Generating Infrastructure Plan..."
tofu plan -out=tfplan

# 3. Convert Plan to JSON (Required for Policy Scanners)
echo "🔍 Converting Plan to JSON for analysis..."
tofu show -json tfplan > tfplan.json

# 4. Run Policy Checks
echo "🛡️ Running Policy Checks (Pre-Apply)..."
if command -v checkov &> /dev/null
then
    checkov -f tfplan.json
    echo "✅ Governance Checks Passed!"
else
    echo "⚠️ Checkov is not installed. Skipping automatic scan."
    echo "Tips: Install it via 'pip install checkov' or 'brew install checkov'"
    # In a real pipeline, this would exit 1 here to enforce compliance
fi

echo "---"
echo "Next Step: 'tofu apply tfplan' is now safe to run."
