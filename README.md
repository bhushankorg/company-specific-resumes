# Company-Specific Resumes

This repository contains LaTeX source code for customized resumes tailored to different companies and positions.

## Structure

```
├── base-template/          # Base resume template with common content
├── companies/              # Company-specific resume variations
│   ├── company-name/
│   │   ├── resume.tex
│   │   ├── resume.pdf
│   │   └── notes.md
├── shared/                 # Shared LaTeX components and styles
│   ├── styles/
│   ├── sections/
│   └── assets/
└── scripts/                # Build and utility scripts
```

## Usage

1. Copy the base template to create a new company-specific resume
2. Customize the content for the specific role and company
3. Build the PDF using the provided scripts

## Building

To compile a resume:
```bash
cd companies/[company-name]
pdflatex resume.tex
```

Or use the build script:
```bash
./scripts/build.sh [company-name]
```

## Adding a New Company

1. Create a new folder in `companies/`
2. Copy the base template
3. Customize for the specific company and role
4. Add any company-specific notes in `notes.md`

## Tips

- Keep the base template updated with your latest experiences
- Use meaningful commit messages when updating resumes
- Tag important versions (e.g., `v1.0-google-swe`)