#!/bin/bash

# Script to create a new company-specific resume
# Usage: ./new-company.sh [company-name] [position-title]

if [ $# -eq 0 ]; then
    echo "Usage: $0 <company-name> [position-title]"
    echo "Example: $0 google 'Senior Software Engineer'"
    exit 1
fi

COMPANY_NAME=$1
POSITION_TITLE=${2:-"Software Engineer"}
COMPANY_DIR="companies/$COMPANY_NAME"

if [ -d "$COMPANY_DIR" ]; then
    echo "Warning: Directory $COMPANY_DIR already exists"
    read -p "Do you want to overwrite it? (y/N): " confirm
    if [[ $confirm != [yY] ]]; then
        echo "Aborted."
        exit 1
    fi
    rm -rf "$COMPANY_DIR"
fi

echo "Creating new resume for $COMPANY_NAME ($POSITION_TITLE)..."

# Create company directory
mkdir -p "$COMPANY_DIR"

# Copy base template
cp base-template/resume.tex "$COMPANY_DIR/"

# Create company-specific notes file
cat > "$COMPANY_DIR/notes.md" << EOF
# $COMPANY_NAME - $POSITION_TITLE

## Job Description Analysis
- [ ] Key requirements identified
- [ ] Matching skills highlighted
- [ ] Relevant experience emphasized

## Customizations Made
- [ ] Updated job title/objective
- [ ] Tailored experience descriptions
- [ ] Adjusted technical skills section
- [ ] Selected relevant projects

## Application Details
- **Position:** $POSITION_TITLE
- **Application Date:** $(date +%Y-%m-%d)
- **Job Posting URL:** 
- **Recruiter Contact:** 
- **Status:** Draft

## Notes
- 

## Interview Preparation
- [ ] Research company values and culture
- [ ] Prepare STAR method examples
- [ ] Review technical concepts relevant to the role
- [ ] Prepare questions to ask the interviewer
EOF

echo "✅ Created company directory: $COMPANY_DIR"
echo "📝 Next steps:"
echo "   1. Edit $COMPANY_DIR/resume.tex to customize for $COMPANY_NAME"
echo "   2. Update $COMPANY_DIR/notes.md with job details"
echo "   3. Build the resume: ./scripts/build.sh $COMPANY_NAME"